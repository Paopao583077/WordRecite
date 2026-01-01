import { RouterUtil } from '../../utils/RouterUtil';
import { CommonButton } from '../../components/CommonButton';
import { HttpUtil } from '../../utils/HttpUtil';
import { Md5Util } from '../../utils/Md5Util';
import { PreferencesUtil } from '../../utils/PreferencesUtil';
import { PREF_USER_ID } from '../../utils/Constants';
import promptAction from '@ohos.promptAction';

interface ModifyPwdRequest {
  userId: number;
  oldPwd: string;
  newPwd: string;
}

@Entry
@Component
struct ChangePwdPage {
  @State oldPwd: string = '';
  @State newPwd: string = '';
  @State confirmPwd: string = '';
  @State isLoading: boolean = false;

  async changePwd(): Promise<void> {
      // 输入验证
      if (!this.oldPwd) {
          promptAction.showToast({ message: '请输入旧密码' });
          return;
      }
      if (this.newPwd.length < 6) {
          promptAction.showToast({ message: '新密码长度需大于等于6位' });
          return;
      }
      if (this.newPwd !== this.confirmPwd) {
          promptAction.showToast({ message: '两次密码不一致' });
          return;
      }
      if (this.oldPwd === this.newPwd) {
          promptAction.showToast({ message: '新密码不能与旧密码相同' });
          return;
      }

      // 获取用户ID
      const userId = await PreferencesUtil.getString(PREF_USER_ID);
      if (!userId) {
          promptAction.showToast({ message: '用户未登录，请重新登录' });
          RouterUtil.replace('pages/base/LoginPage');
          return;
      }

      this.isLoading = true;

      try {
          const modifyPwdRequest: ModifyPwdRequest = {
              userId: parseInt(userId),
              oldPwd: Md5Util.encode(this.oldPwd),
              newPwd: Md5Util.encode(this.newPwd)
          };

          const res = await HttpUtil.post<string>('/user/modifyPwd', modifyPwdRequest);
          
          promptAction.showToast({ message: '密码修改成功' });
          RouterUtil.back();
          
      } catch (error) {
          console.error('ChangePwdPage: 修改密码失败:', error);
          promptAction.showToast({ message: '修改失败，请检查旧密码是否正确' });
      } finally {
          this.isLoading = false;
      }
  }

  build() {
    Column() {
       Row() {
          Button('<').onClick(() => RouterUtil.back()).backgroundColor(Color.Transparent).fontColor($r('app.color.text_primary'))
          Text($r('app.string.change_pwd')).fontSize(20).fontWeight(FontWeight.Bold)
      }.width('100%').padding(10)
      
      TextInput({ placeholder: '旧密码', text: this.oldPwd })
        .type(InputType.Password)
        .onChange((val: string) => this.oldPwd = val)
        .margin({ top: 50, bottom: 10 })
        .width('80%')
        
      TextInput({ placeholder: '新密码', text: this.newPwd })
        .type(InputType.Password)
        .onChange((val: string) => this.newPwd = val)
        .margin({ bottom: 10 })
        .width('80%')
        
      TextInput({ placeholder: '确认新密码', text: this.confirmPwd })
        .type(InputType.Password)
        .onChange((val: string) => this.confirmPwd = val)
        .margin({ bottom: 30 })
        .width('80%')
      
      CommonButton({ 
        text: this.isLoading ? '修改中...' : '确认修改', 
        onClickAction: () => this.changePwd() 
      })
      .width('80%')
      .enabled(!this.isLoading)
    }
    .width('100%')
    .height('100%')
  }
}