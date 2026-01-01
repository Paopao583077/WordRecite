import { PreferencesUtil } from '../../utils/PreferencesUtil';
import { PREF_ACCOUNT } from '../../utils/Constants';
import { RouterUtil } from '../../utils/RouterUtil';
import { TipDialog } from '../../components/TipDialog';
import { CommonButton } from '../../components/CommonButton';

@Component
export struct ProfilePage {
  @State account: string = '';
  
  logoutDialog: CustomDialogController = new CustomDialogController({
    builder: TipDialog({
      title: '确认',
      message: '确定退出登录吗？',
      onConfirm: () => this.doLogout()
    }),
    autoCancel: true
  });

  async aboutToAppear(): Promise<void> {
    this.account = await PreferencesUtil.getString(PREF_ACCOUNT);
  }

  async doLogout(): Promise<void> {
    await PreferencesUtil.clear();
    RouterUtil.replace('pages/base/LoginPage');
  }

  build() {
    Column() {
      Text($r('app.string.profile')).fontSize(20).fontWeight(FontWeight.Bold).margin({ top: 20, bottom: 20 })

      Image($r('app.media.startIcon')).width(80).height(80).margin({ top: 50, bottom: 20 })
      Text(this.account).fontSize(24).margin({ bottom: 50 })

      CommonButton({ text: $r('app.string.change_pwd'), onClickAction: () => {
          RouterUtil.push('pages/account/ChangePwdPage');
      }}).width('80%').margin({ bottom: 20 })

      Button($r('app.string.logout'))
        .onClick(() => this.logoutDialog.open())
        .width('80%')
        .height(48)
        .backgroundColor('#FFA500')
        .fontColor(Color.White)
        .margin({ bottom: 20 })
        .borderRadius(8)
    }
    .width('100%')
    .height('100%')
  }
}