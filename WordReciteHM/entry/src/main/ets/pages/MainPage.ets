import { RememberPage } from './study/RememberPage';
import { SpellPage } from './study/SpellPage';
import { StatHomePage } from './stat/StatHomePage';
import { ProfilePage } from './account/ProfilePage';

@Entry
@Component
struct MainPage {
  @State currentIndex: number = 0;
  private statHomePageRef: StatHomePage | null = null;

  build() {
    Tabs({ barPosition: BarPosition.End, index: this.currentIndex }) {
      TabContent() {
        RememberPage()
      }
      .tabBar(this.TabBuilder($r('app.string.tab_study'), 0, '📚'))

      TabContent() {
        SpellPage()
      }
      .tabBar(this.TabBuilder($r('app.string.tab_spell'), 1, '✏️'))

      TabContent() {
        StatHomePage()
          .onAppear(() => {
            // 当统计页面出现时刷新数据
            console.log('MainPage: 统计页面出现，触发数据刷新');
          })
      }
      .tabBar(this.TabBuilder($r('app.string.tab_stats'), 2, '📊'))

      TabContent() {
        ProfilePage()
      }
      .tabBar(this.TabBuilder($r('app.string.tab_profile'), 3, '👤'))
    }
    .width('100%')
    .height('100%')
    .barMode(BarMode.Fixed)
    .barBackgroundColor($r('app.color.white'))
    .onChange((index: number) => {
      console.log('MainPage: Tab切换到索引', index);
      this.currentIndex = index;
      // 当切换到统计页面时，触发数据刷新
      if (index === 2) {
        console.log('MainPage: 切换到统计页面，准备刷新数据');
      }
    })
  }

  @Builder
  TabBuilder(title: ResourceStr, targetIndex: number, icon: string) {
    Column() {
      Text(icon)
        .fontSize(24)
        .margin({ bottom: 4 })
      
      Text(title)
        .fontSize(12)
        .fontColor(this.currentIndex === targetIndex ? $r('app.color.primary_color') : $r('app.color.text_secondary'))
    }
    .width('100%')
    .height(56)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }
}