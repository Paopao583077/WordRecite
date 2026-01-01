@CustomDialog
export struct TipDialog {
  controller: CustomDialogController;
  title: string = '';
  message: string = '';
  confirmText: string = '确定';
  cancelText: string = '取消';
  onConfirm: () => void = () => {};

  build() {
    Column() {
      Text(this.title)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 20, bottom: 10 })
      Text(this.message)
        .fontSize(16)
        .margin({ bottom: 20 })
        .textAlign(TextAlign.Center)
      Row() {
        Button(this.cancelText)
          .onClick(() => {
            this.controller.close();
          })
          .backgroundColor(Color.Transparent)
          .fontColor($r('app.color.text_secondary'))
          .layoutWeight(1)
        Button(this.confirmText)
          .onClick(() => {
            this.controller.close();
            this.onConfirm();
          })
          .backgroundColor(Color.Transparent)
          .fontColor($r('app.color.primary_color'))
          .layoutWeight(1)
      }
      .width('100%')
    }
    .width('80%')
    .backgroundColor($r('app.color.white'))
    .borderRadius(16)
    .padding(10)
  }
}
