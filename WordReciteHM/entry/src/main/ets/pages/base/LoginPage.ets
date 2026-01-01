import { PreferencesUtil } from '../../utils/PreferencesUtil';
import { PREF_ACCOUNT, PREF_USER_ID, PREF_TOKEN } from '../../utils/Constants';
import { HttpUtil, LoginResponse } from '../../utils/HttpUtil';
import { Md5Util } from '../../utils/Md5Util';
import { RouterUtil } from '../../utils/RouterUtil';
import { CommonButton } from '../../components/CommonButton';

interface LoginRequest {
  username: string;
  password: string;
}

@Entry
@Component
struct LoginPage {
  @State account: string = '';
  @State password: string = '';
  @State isRemember: boolean = true;
  @State pwdError: string = '';

  async aboutToAppear(): Promise<void> {
    this.account = await PreferencesUtil.getString(PREF_ACCOUNT);
  }

  async login(): Promise<void> {
    if (this.password.length < 6) {
      this.pwdError = '密码长度需大于等于6位';
      return;
    }
    this.pwdError = '';

    const loginRequest: LoginRequest = {
      username: this.account,
      password: Md5Util.encode(this.password)
    };
    const res = await HttpUtil.post<LoginResponse>('/user/login', loginRequest);

    if (res) {
      if (this.isRemember) {
        await PreferencesUtil.putString(PREF_ACCOUNT, this.account);
      } else {
        await PreferencesUtil.putString(PREF_ACCOUNT, '');
      }
      await PreferencesUtil.putString(PREF_USER_ID, res.userId);
      await PreferencesUtil.putString(PREF_TOKEN, res.token);
      RouterUtil.push('pages/MainPage');
    }
  }

  build() {
    Column() {
      Text($r('app.string.login'))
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

      Row() {
        Checkbox({ name: 'remember', group: 'login' })
          .select(this.isRemember)
          .onChange((val: boolean) => this.isRemember = val)
        Text('记住账号')
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'))
      }
      .width('80%')
      .justifyContent(FlexAlign.Start)
      .margin({ bottom: 30 })

      Column() {
        CommonButton({ text: $r('app.string.login'), onClickAction: () => this.login() })
      }.width('80%')
      
      Text($r('app.string.register'))
        .fontSize(14)
        .fontColor($r('app.color.primary_color'))
        .margin({ top: 20 })
        .onClick(() => {
          RouterUtil.push('pages/base/RegisterPage');
        })
    }
    .width('100%')
    .height('100%')
  }
}