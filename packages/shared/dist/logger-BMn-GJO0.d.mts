//#region src/logger.d.ts
declare const LOG_LEVELS: readonly ["debug", "info", "warn", "error"];
type LogLevel = (typeof LOG_LEVELS)[number];
/**
 * Function that writes a log.
 */
type LogOutputFn = (level: LogLevel, prefix: string, args: unknown[]) => void;
interface ILogger {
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
declare class Logger implements ILogger {
  /**
   * Index in LOG_LEVELS of the minimum level to log.
   */
  private static minLevelIndex;
  private static enabled;
  private static output;
  private readonly prefix;
  /**
   * Logger from which this one was created via `extend()`.
   */
  private parent;
  /**
   * If set, it overrides the enabled state inherited from the parent Logger
   * (or the global one).
   */
  private enabled;
  /**
   * Set log level for all Loggers.
   *
   * @example
   * ```ts
   * Logger.setLevel("warn");
   * ```
   */
  static setLevel(level: LogLevel): void;
  /**
   * Enable or disable all Loggers.
   *
   * @example
   * ```ts
   * Logger.setEnabled(true);
   * ```
   */
  static setEnabled(enabled: boolean): void;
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
  static setOutput(output: LogOutputFn): void;
  constructor(prefix: string);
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
  setEnabled(enabled: boolean | undefined): void;
  debug(...args: unknown[]): void;
  info(...args: unknown[]): void;
  warn(...args: unknown[]): void;
  error(...args: unknown[]): void;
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
  extend(subprefix: string): ILogger;
  private shouldLog;
  private isEnabled;
}
//#endregion
export { Logger as a, LogOutputFn as i, LOG_LEVELS as n, LogLevel as r, ILogger as t };
//# sourceMappingURL=logger-BMn-GJO0.d.mts.map