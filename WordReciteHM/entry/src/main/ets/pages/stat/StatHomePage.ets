import { RouterUtil } from '../../utils/RouterUtil';
import { ChartPie } from '../../components/ChartPie';
import { CommonButton } from '../../components/CommonButton';
import { HttpUtil } from '../../utils/HttpUtil';
import { PreferencesUtil } from '../../utils/PreferencesUtil';
import { PREF_USER_ID } from '../../utils/Constants';
import { StatData } from '../../model/StatData';
import promptAction from '@ohos.promptAction';

@Component
export struct StatHomePage {
  @State knownCount: number = 0;
  @State vagueCount: number = 0;
  @State unknownCount: number = 0;
  @State totalStudied: number = 0;
  @State hasData: boolean = false;

  aboutToAppear() {
    console.log('StatHomePage: aboutToAppear 被调用');
    this.loadStatData();
  }

  onPageShow() {
    console.log('StatHomePage: onPageShow 被调用');
    this.loadStatData();
  }

  // 添加一个公共的刷新方法
  refresh() {
    console.log('StatHomePage: refresh 被调用');
    this.loadStatData();
  }

  async loadStatData() {
      const userId = await PreferencesUtil.getString(PREF_USER_ID);
      if (!userId) {
        promptAction.showToast({ message: '用户未登录' });
        return;
      }
      
      console.log('StatHomePage: 开始获取统计数据，用户ID:', userId);
      const res = await HttpUtil.get<StatData>(`/stat/get?userId=${userId}`);
      console.log('StatHomePage: 后端返回数据:', JSON.stringify(res));
      
      if (res && res.totalCount > 0) {
          this.knownCount = res.count_1 || 0;
          this.vagueCount = res.count_2 || 0;
          this.unknownCount = res.count_3 || 0;
          this.totalStudied = res.totalCount || 0;
          this.hasData = true;
          console.log('StatHomePage: 统计数据 - 认识:', this.knownCount, '模糊:', this.vagueCount, '不认识:', this.unknownCount, '总计:', this.totalStudied);
      } else {
          this.hasData = false;
          this.totalStudied = 0;
          console.log('StatHomePage: 无学习记录');
      }
  }

  build() {
    Column() {
       Row() {
         Text($r('app.string.stat_home'))
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .layoutWeight(1)
         Button('刷新')
           .onClick(() => {
             console.log('StatHomePage: 手动刷新按钮被点击');
             this.loadStatData();
           })
           .backgroundColor(Color.Transparent)
           .fontColor($r('app.color.primary_color'))
           .fontSize(14)
       }
       .width('100%')
       .padding({ left: 20, right: 20, top: 20, bottom: 10 })
        
       if (this.hasData) {
           // 已完成单词数显示
           Row() {
             Column() {
               Text(`${this.totalStudied}`)
                 .fontSize(32)
                 .fontWeight(FontWeight.Bold)
                 .fontColor($r('app.color.primary_color'))
               Text('已完成单词')
                 .fontSize(14)
                 .fontColor($r('app.color.text_secondary'))
             }
             .layoutWeight(1)
             
             Column() {
               Text(`${this.knownCount}`)
                 .fontSize(24)
                 .fontWeight(FontWeight.Bold)
                 .fontColor($r('app.color.success'))
               Text('认识')
                 .fontSize(12)
                 .fontColor($r('app.color.text_secondary'))
             }
             .layoutWeight(1)
             
             Column() {
               Text(`${this.vagueCount}`)
                 .fontSize(24)
                 .fontWeight(FontWeight.Bold)
                 .fontColor('#FFA500')
               Text('模糊')
                 .fontSize(12)
                 .fontColor($r('app.color.text_secondary'))
             }
             .layoutWeight(1)
             
             Column() {
               Text(`${this.unknownCount}`)
                 .fontSize(24)
                 .fontWeight(FontWeight.Bold)
                 .fontColor($r('app.color.error'))
               Text('不认识')
                 .fontSize(12)
                 .fontColor($r('app.color.text_secondary'))
             }
             .layoutWeight(1)
           }
           .width('90%')
           .padding(20)
           .backgroundColor($r('app.color.white'))
           .borderRadius(12)
           .margin({ bottom: 20 })
           
           ChartPie({
               known: this.knownCount,
               vague: this.vagueCount,
               unknown: this.unknownCount
           })
           .width('90%')
           .height('40%')
           .margin({ bottom: 50 })
       } else {
           Text($r('app.string.no_data'))
            .fontColor($r('app.color.text_secondary'))
            .margin({ top: 100, bottom: 100 })
       }

       CommonButton({ text: $r('app.string.check_list'), onClickAction: () => {
           RouterUtil.push('pages/stat/StatListPage');
       }}).width('80%')
       
       Blank()
    }
    .width('100%')
    .height('100%')
  }
}
