import { RouterUtil } from '../../utils/RouterUtil';

@Entry
@Component
struct SplashPage {

  aboutToAppear() {
    // 直接跳转到登录页面，不等待
    this.jumpToLogin();
  }

  jumpToLogin() {
    RouterUtil.push('pages/base/LoginPage');
  }

  build() {
    Stack({ alignContent: Alignment.Center }) {
      Image($r('app.media.background'))
        .width('100%')
        .height('100%')
        .objectFit(ImageFit.Cover)
      
      // 可以显示一个简单的logo或应用名称
      Text($r('app.string.app_name'))
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.white'))
    }
    .width('100%')
    .height('100%')
  }
}
