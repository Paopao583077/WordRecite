@Component
export struct CommonButton {
  text: ResourceStr = '';
  private onClickAction: () => void = () => {};

  build() {
    Button(this.text)
      .width('100%')
      .height(48)
      .borderRadius(8)
      .backgroundColor($r('app.color.primary_color'))
      .fontColor($r('app.color.white'))
      .onClick(() => {
        this.onClickAction();
      })
  }
}
