export const LOG_LEVELS = ["debug", "info", "warn", "error"] as const;

export type LogLevel = (typeof LOG_LEVELS)[number];

/**
 * Function that writes a log.
 */
export type LogOutputFn = (
  level: LogLevel,
  prefix: string,
  args: unknown[],
) => void;

export interface ILogger {
  debug(...args: unknown[]): void;
  info(...args: unknown[]): void;
  warn(...args: unknown[]): void;
  error(...args: unknown[]): void;
  extend(subprefix: string): ILogger;
}

/**
 * Logger that prepends the log level and its prefix to every log.
 *
 * @remarks
 * - Log level and output are global, shared by every Logger.
 * - Enabled state is global, but it can be overridden in a Logger (and its
 *   extended Loggers) by calling `logger.setEnabled()`.
 *
 * @example
 * ```ts
 * const logger = new Logger("foo");
 *
 * logger.debug("hello", { a: 1 });
 * // => [DEBUG] [foo] hello { a: 1 }
 * ```
 */
export class Logger implements ILogger {
  /**
   * Index in LOG_LEVELS of the minimum level to log.
   */
  private static minLevelIndex: number = 0;
  private static enabled: boolean = true;
  private static output: LogOutputFn = consoleOutput;

  private readonly prefix: string;
  /**
   * Logger from which this one was created via `extend()`.
   */
  private parent: Logger | undefined;
  /**
   * If set, it overrides the enabled state inherited from the parent Logger
   * (or the global one).
   */
  private enabled: boolean | undefined;

  /**
   * Set log level for all Loggers.
   *
   * @example
   * ```ts
   * Logger.setLevel("warn");
   * ```
   */
  static setLevel(level: LogLevel): void {
    Logger.minLevelIndex = LOG_LEVELS.indexOf(level);
  }

  /**
   * Enable or disable all Loggers.
   *
   * @example
   * ```ts
   * Logger.setEnabled(true);
   * ```
   */
  static setEnabled(enabled: boolean): void {
    Logger.enabled = enabled;
  }

  /**
   * Send the logs of all Loggers somewhere else than the console.
   *
   * @example
   * ```ts
   * Logger.setOutput((level, prefix, args) => {
   *   myLogger[level](`[${prefix}]`, ...args);
   * });
   * ```
   */
  static setOutput(output: LogOutputFn): void {
    Logger.output = output;
  }

  constructor(prefix: string) {
    this.prefix = prefix;
  }

  /**
   * Enable or disable this Logger and its extended Loggers (unless they
   * override it). `undefined` removes the override, so the enabled state is
   * inherited again from the parent Logger (or the global one).
   *
   * @example
   * ```ts
   * Logger.setEnabled(false);
   * logger.setEnabled(true);
   * ```
   */
  setEnabled(enabled: boolean | undefined): void {
    this.enabled = enabled;
  }

  debug(...args: unknown[]): void {
    if (this.shouldLog(0)) {
      Logger.output("debug", this.prefix, args);
    }
  }

  info(...args: unknown[]): void {
    if (this.shouldLog(1)) {
      Logger.output("info", this.prefix, args);
    }
  }

  warn(...args: unknown[]): void {
    if (this.shouldLog(2)) {
      Logger.output("warn", this.prefix, args);
    }
  }

  error(...args: unknown[]): void {
    if (this.shouldLog(3)) {
      Logger.output("error", this.prefix, args);
    }
  }

  /**
   * Create a new Logger whose prefix is the prefix of this Logger followed by
   * `:${subprefix}`.
   *
   * @example
   * ```ts
   * const logger = new Logger("foo");
   * const sublogger = logger.extend("bar");
   *
   * sublogger.warn("hello");
   * // => [WARN] [foo:bar] hello
   * ```
   */
  extend(subprefix: string): ILogger {
    const logger = new Logger(`${this.prefix}:${subprefix}`);

    logger.parent = this;

    return logger;
  }

  private shouldLog(levelIndex: number): boolean {
    return levelIndex >= Logger.minLevelIndex && this.isEnabled();
  }

  private isEnabled(): boolean {
    let logger: Logger | undefined = this;

    while (logger) {
      if (logger.enabled !== undefined) {
        return logger.enabled;
      }

      logger = logger.parent;
    }

    return Logger.enabled;
  }
}

/**
 * Default LogOutputFn. It writes logs into the console.
 */
function consoleOutput(level: LogLevel, prefix: string, args: unknown[]): void {
  switch (level) {
    case "debug": {
      console.log(`[DEBUG] [${prefix}]`, ...args);

      break;
    }

    case "info": {
      console.info(`[INFO] [${prefix}]`, ...args);

      break;
    }

    case "warn": {
      console.warn(`[WARN] [${prefix}]`, ...args);

      break;
    }

    case "error": {
      console.error(`[ERROR] [${prefix}]`, ...args);

      break;
    }
  }
}
