import { HttpUtil } from '../../utils/HttpUtil';
import { Md5Util } from '../../utils/Md5Util';
import { RouterUtil } from '../../utils/RouterUtil';
import { CommonButton } from '../../components/CommonButton';
import promptAction from '@ohos.promptAction';

interface RegisterRequest {
  username: string;
  password: string;
}

@Entry
@Component
struct RegisterPage {
  @State account: string = '';
  @State password: string = '';
  @State confirmPwd: string = '';
  @State pwdError: string = '';
  @State confirmError: string = '';

  async register(): Promise<void> {
    if (!this.account) {
      promptAction.showToast({ message: '账号不能为空' });
      return;
    }
    if (this.password.length < 6) {
      this.pwdError = '密码长度需大于等于6位';
      return;
    }
    if (this.password !== this.confirmPwd) {
      this.confirmError = '两次密码不一致';
      return;
    }

    const registerRequest: RegisterRequest = {
      username: this.account,
      password: Md5Util.encode(this.password)
    };
    
    try {
      const res = await HttpUtil.post<string>('/user/register', registerRequest);
      
      // 显示注册成功提示
      promptAction.showToast({ 
        message: '注册成功！即将返回登录界面',
        duration: 2000
      });
      
      // 延迟2秒后自动返回登录界面
      setTimeout(() => {
        RouterUtil.back();
      }, 2000);
      
    } catch (error) {
      console.error('RegisterPage: 注册异常:', error);
      promptAction.showToast({ message: '注册失败，请检查网络连接' });
    }
  }

  build() {
    Column() {
      Text($r('app.string.register'))
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 100, bottom: 50 })

      TextInput({ placeholder: $r('app.string.account'), text: this.account })
        .onChange((val: string) => this.account = val)
        .width('80%')
        .height(48)
        .margin({ bottom: 20 })
      
      TextInput({ placeholder: $r('app.string.password'), text: this.password })
        .type(InputType.Password)
        .onChange((val: string) => {
          this.password = val;
          if (val.length < 6) {
            this.pwdError = '密码长度需大于等于6位';
          } else {
            this.pwdError = '';
          }
        })
        .width('80%')
        .height(48)
        .margin({ bottom: 5 })
      
      Text(this.pwdError)
        .fontSize(12)
        .fontColor($r('app.color.error'))
        .visibility(this.pwdError ? Visibility.Visible : Visibility.Hidden)
        .width('80%')
        .margin({ bottom: 15 })

      TextInput({ placeholder: $r('app.string.confirm_password'), text: this.confirmPwd })
        .type(InputType.Password)
        .onChange((val: string) => {
          this.confirmPwd = val;
          if (val !== this.password) {
            this.confirmError = '两次密码不一致';
          } else {
            this.confirmError = '';
          }
        })
        .width('80%')
        .height(48)
        .margin({ bottom: 5 })
        
      Text(this.confirmError)
        .fontSize(12)
        .fontColor($r('app.color.error'))
        .visibility(this.confirmError ? Visibility.Visible : Visibility.Hidden)
        .width('80%')
        .margin({ bottom: 30 })

      Column() {
        CommonButton({ text: $r('app.string.register'), onClickAction: () => this.register() })
      }.width('80%')
      
      Text($r('app.string.login'))
        .fontSize(16)
        .fontColor($r('app.color.primary_color'))
        .margin({ top: 20 })
        .onClick(() => {
          RouterUtil.back();
        })
    }
    .width('100%')
    .height('100%')
  }
}