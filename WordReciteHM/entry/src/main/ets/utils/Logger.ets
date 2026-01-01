import hilog from '@ohos.hilog';

export class Logger {
  private static DOMAIN = 0xFF00;
  private static PREFIX = 'WordMemoHM';
  private static FORMAT = '%{public}s';

  static info(tag: string, msg: string) {
    hilog.info(Logger.DOMAIN, tag, Logger.FORMAT, msg);
  }

  static error(tag: string, msg: string) {
    hilog.error(Logger.DOMAIN, tag, Logger.FORMAT, msg);
  }
}
