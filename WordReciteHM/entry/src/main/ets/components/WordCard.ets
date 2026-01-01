@Component
export struct WordCard {
  @Prop word: string = '';
  @Prop phonetic: string = '';
  @Prop meaning: string = '';

  build() {
    Column() {
      Text(this.word)
        .fontSize(40)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.text_primary'))
        .margin({ bottom: 10 })
      Text(this.phonetic)
        .fontSize(20)
        .fontColor($r('app.color.text_secondary'))
        .margin({ bottom: 20 })
      Text(this.meaning)
        .fontSize(24)
        .fontColor($r('app.color.text_primary'))
    }
    .width('100%')
    .padding(20)
    .backgroundColor($r('app.color.white'))
    .borderRadius(16)
    .shadow({ radius: 10, color: '#1A000000', offsetX: 0, offsetY: 2 })
    .alignItems(HorizontalAlign.Center)
  }
}
