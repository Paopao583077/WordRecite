import dataPreferences from '@ohos.data.preferences';
import { Logger } from './Logger';

export class PreferencesUtil {
  private static pref: dataPreferences.Preferences | null = null;
  private static readonly PREF_NAME = 'WordMemoPref';

  static async load(context: Context) {
    try {
      PreferencesUtil.pref = await dataPreferences.getPreferences(context, PreferencesUtil.PREF_NAME);
    } catch (e) {
      Logger.error('PreferencesUtil', `Failed to load preferences: ${e}`);
    }
  }

  static async putString(key: string, val: string) {
    if (!PreferencesUtil.pref) return;
    try {
      await PreferencesUtil.pref.put(key, val);
      await PreferencesUtil.pref.flush();
    } catch (e) {
      Logger.error('PreferencesUtil', `Failed to put string: ${e}`);
    }
  }

  static async getString(key: string): Promise<string> {
    if (!PreferencesUtil.pref) return '';
    try {
      return await PreferencesUtil.pref.get(key, '') as string;
    } catch (e) {
      Logger.error('PreferencesUtil', `Failed to get string: ${e}`);
      return '';
    }
  }

  static async clear() {
    if (!PreferencesUtil.pref) return;
    try {
      await PreferencesUtil.pref.clear();
      await PreferencesUtil.pref.flush();
    } catch (e) {
      Logger.error('PreferencesUtil', `Failed to clear: ${e}`);
    }
  }
}
