/** Split a CSS list on top-level commas (function arguments stay intact). */
export function splitCSSArguments(input: string): string[] {
  const parts: string[] = [];
  let depth = 0;
  let current = "";
  for (const ch of input) {
    if (ch === "(") {
      depth++;
    } else if (ch === ")") {
      depth--;
    }
    if (ch === "," && depth === 0) {
      parts.push(current.trim());
      current = "";
    } else {
      current += ch;
    }
  }
  if (current.trim()) {
    parts.push(current.trim());
  }
  return parts;
}

function isHexDigit(char: string): boolean {
  return (
    (char >= "0" && char <= "9") ||
    (char >= "a" && char <= "f") ||
    (char >= "A" && char <= "F")
  );
}

function isWhitespace(char: string | undefined): boolean {
  return (
    char === " " ||
    char === "\t" ||
    char === "\n" ||
    char === "\r" ||
    char === "\f"
  );
}

/**
 * Consume the escape following the backslash at `backslash`, returning the
 * decoded text and the index of the last consumed code unit.
 * https://www.w3.org/TR/css-syntax-3/#consume-escaped-code-point
 */
function consumeEscapedCodePoint(
  value: string,
  backslash: number,
): { text: string; end: number } {
  let hexEnd = backslash + 1;
  while (
    hexEnd < value.length &&
    hexEnd < backslash + 7 &&
    isHexDigit(value[hexEnd])
  ) {
    hexEnd++;
  }
  if (hexEnd > backslash + 1) {
    const codePoint = Number.parseInt(value.slice(backslash + 1, hexEnd), 16);
    let end = hexEnd - 1;
    // Consume one whitespace terminator; CSS whitespace only (TAB, LF, FF,
    // CR, SPACE — not JS \s), and CRLF counts as a single newline.
    const terminator = value[end + 1];
    if (terminator === "\r") {
      end += value[end + 2] === "\n" ? 2 : 1;
    } else if (
      terminator === "\t" ||
      terminator === "\n" ||
      terminator === "\f" ||
      terminator === " "
    ) {
      end++;
    }
    return {
      text:
        codePoint === 0 || codePoint > 0x10ffff
          ? "\uFFFD"
          : String.fromCodePoint(codePoint),
      end,
    };
  }

  const next = value[backslash + 1];
  if (next === undefined) {
    return { text: "\uFFFD", end: backslash };
  }
  return { text: next, end: backslash + 1 };
}

/**
 * Implements: https://www.w3.org/TR/css-syntax-3/#consume-string-token
 * Consume a string token opened by `quote`, with `start` pointing just past
 * the opening quote. Returns the decoded text and the index of the closing
 * quote, or undefined for bad or unterminated strings.
 */
function consumeStringToken(
  value: string,
  start: number,
  quote: string,
): { text: string; end: number } | undefined {
  let text = "";
  let i = start;
  while (i < value.length) {
    const char = value[i];
    if (char === quote) {
      return { text, end: i };
    }
    if (char === "\n" || char === "\r" || char === "\f") {
      return undefined;
    }
    if (char === "\\") {
      const next = value[i + 1];
      if (next === undefined) {
        i++;
        continue;
      }
      // Backslash-newline is a line continuation.
      if (next === "\n" || next === "\f") {
        i += 2;
        continue;
      }
      if (next === "\r") {
        i += value[i + 2] === "\n" ? 3 : 2;
        continue;
      }
      const escaped = consumeEscapedCodePoint(value, i);
      text += escaped.text;
      i = escaped.end + 1;
      continue;
    }
    text += char;
    i++;
  }
  return undefined;
}

// U+0000-0008, U+000B, U+000E-001F, U+007F.
function isNonPrintable(code: number): boolean {
  return (
    code <= 0x08 ||
    code === 0x0b ||
    (code >= 0x0e && code <= 0x1f) ||
    code === 0x7f
  );
}

/**
 * Implements: https://www.w3.org/TR/css-syntax-3/#consume-url-token
 * Consume the contents of a `url(` at `start` (just past the paren) through
 * its closing paren.
 */
function consumeUrl(value: string, start: number): string | undefined {
  let i = start;
  while (isWhitespace(value[i])) {
    i++;
  }

  const quote = value[i];
  if (quote === '"' || quote === "'") {
    const string = consumeStringToken(value, i + 1, quote);
    if (!string) {
      return undefined;
    }
    i = string.end + 1;
    while (isWhitespace(value[i])) {
      i++;
    }
    if (i < value.length && value[i] !== ")") {
      return undefined;
    }
    return string.text;
  }

  let text = "";
  while (i < value.length) {
    const char = value[i];
    if (char === ")") {
      return text;
    }
    if (isWhitespace(char)) {
      while (isWhitespace(value[i])) {
        i++;
      }
      if (i >= value.length || value[i] === ")") {
        return text;
      }
      return undefined;
    }
    if (
      char === '"' ||
      char === "'" ||
      char === "(" ||
      isNonPrintable(value.charCodeAt(i))
    ) {
      return undefined;
    }
    if (char === "\\") {
      const next = value[i + 1];
      // An escaped newline is not a valid escape here — bad url.
      if (next === "\n" || next === "\r" || next === "\f") {
        return undefined;
      }
      const escaped = consumeEscapedCodePoint(value, i);
      text += escaped.text;
      i = escaped.end + 1;
      continue;
    }
    text += char;
    i++;
  }
  return text;
}

/** First `url(...)` in a CSS value, decoded; undefined when absent, empty or bad. */
export function getFirstCSSURL(value: string): string | undefined {
  for (let i = 0; i < value.length; i++) {
    const char = value[i];
    // Skip whole string tokens so a literal "url(" inside one cannot match.
    if (char === '"' || char === "'") {
      const string = consumeStringToken(value, i + 1, char);
      if (!string) {
        return undefined;
      }
      i = string.end;
      continue;
    }
    if (char === "\\") {
      i++;
      continue;
    }
    if (
      (char === "u" || char === "U") &&
      value.slice(i + 1, i + 4).toLowerCase() === "rl(" &&
      !/[a-z0-9_-]/i.test(value[i - 1] ?? "")
    ) {
      return consumeUrl(value, i + 4) || undefined;
    }
  }
  return undefined;
}
