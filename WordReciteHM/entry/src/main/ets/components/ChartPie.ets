@Component
export struct ChartPie {
  @Prop known: number = 0;
  @Prop vague: number = 0;
  @Prop unknown: number = 0;

  private total(): number {
    const t = this.known + this.vague + this.unknown;
    return t > 0 ? t : 1;
  }

  @Builder LegendItem(color: string, text: string) {
    Row() {
      Rect()
        .width(14)
        .height(14)
        .fill(color)
        .borderRadius(3)
        .margin({ right: 6 })
      Text(text).fontSize(14).fontColor('#666666')
    }
  }

  build() {
    Column() {
      Text('单词掌握情况')
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .margin({ bottom: 12 })

      Row() {
        // Stacked bar to simulate pie distribution
        if (this.known > 0) {
          Rect()
            .width(`${(this.known / this.total()) * 100}%`)
            .height(24)
            .fill('#4CAF50')
            .borderRadius(12)
        }
        if (this.vague > 0) {
          Rect()
            .width(`${(this.vague / this.total()) * 100}%`)
            .height(24)
            .fill('#FFA500')
            .borderRadius(12)
        }
        if (this.unknown > 0) {
          Rect()
            .width(`${(this.unknown / this.total()) * 100}%`)
            .height(24)
            .fill('#F44336')
            .borderRadius(12)
        }
      }
      .width('90%')
      .margin({ bottom: 16 })

      Row() {
        this.LegendItem('#4CAF50', '认识')
        this.LegendItem('#FFA500', '模糊')
        this.LegendItem('#F44336', '不认识')
      }
      .width('90%')
      .justifyContent(FlexAlign.SpaceBetween)

      Row() {
        Text(`认识 ${Math.round(this.known * 100 / this.total())}%`).fontSize(14).layoutWeight(1)
        Text(`模糊 ${Math.round(this.vague * 100 / this.total())}%`).fontSize(14).layoutWeight(1)
        Text(`不认识 ${Math.round(this.unknown * 100 / this.total())}%`).fontSize(14).layoutWeight(1)
      }
      .width('90%')
      .margin({ top: 8 })
    }
    .alignItems(HorizontalAlign.Center)
  }
}