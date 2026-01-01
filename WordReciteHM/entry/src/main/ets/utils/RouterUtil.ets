import router from '@ohos.router';
import { Logger } from './Logger';

export class RouterUtil {
  static push(url: string): void {
    try {
      router.pushUrl({ url: url });
    } catch (e) {
      Logger.error('RouterUtil', `Failed to push url ${url}: ${e}`);
    }
  }

  static replace(url: string): void {
    try {
      router.replaceUrl({ url: url });
    } catch (e) {
      Logger.error('RouterUtil', `Failed to replace url ${url}: ${e}`);
    }
  }

  static back(): void {
    try {
      router.back();
    } catch (e) {
      Logger.error('RouterUtil', `Failed to back: ${e}`);
    }
  }

  static clear(): void {
    try {
      router.clear();
    } catch (e) {
      Logger.error('RouterUtil', `Failed to clear: ${e}`);
    }
  }

  static clearAndReplace(url: string): void {
    try {
      router.clear();
      router.replaceUrl({ url: url });
    } catch (e) {
      Logger.error('RouterUtil', `Failed to clear and replace url ${url}: ${e}`);
    }
  }
}