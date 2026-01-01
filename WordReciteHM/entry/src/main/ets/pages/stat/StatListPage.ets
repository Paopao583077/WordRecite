import { HttpUtil } from '../../utils/HttpUtil';
import { Word } from '../../model/Word';
import { RouterUtil } from '../../utils/RouterUtil';
import { PreferencesUtil } from '../../utils/PreferencesUtil';
import { PREF_USER_ID } from '../../utils/Constants';
import { StatData, WordWithStatus } from '../../model/StatData';
import promptAction from '@ohos.promptAction';

@Entry
@Component
struct StatListPage {
  @State allWords: WordWithStatus[] = [];
  @State knownWords: WordWithStatus[] = [];
  @State vagueWords: WordWithStatus[] = [];
  @State unknownWords: WordWithStatus[] = [];
  @State refreshKey: number = 0; // 添加刷新键

  aboutToAppear() {
    this.loadStatData();
  }

  onPageShow() {
    this.loadStatData();
  }

  async loadStatData() {
      const userId = await PreferencesUtil.getString(PREF_USER_ID);
      if (!userId) {
        promptAction.showToast({ message: '用户未登录' });
        return;
      }
      
      console.log('StatListPage: 开始获取统计数据，用户ID:', userId);
      const res = await HttpUtil.get<StatData>(`/stat/get?userId=${userId}`);
      console.log('StatListPage: 后端返回数据:', JSON.stringify(res));
      
      if (res && res.wordList) {
          // 处理字段映射：后端返回paraphrase，前端使用meaning
          const wordList = res.wordList;
          console.log('StatListPage: 原始单词列表长度:', wordList.length);
          
          wordList.forEach((word: WordWithStatus) => {
            if (word.paraphrase && !word.meaning) {
              word.meaning = word.paraphrase;
            }
            console.log('StatListPage: 单词', word.word, '状态:', word.status);
          });
          
          // 强制重新赋值，触发UI更新
          this.allWords = [...wordList];
          this.knownWords = [...wordList.filter((w: WordWithStatus) => w.status === 1)];
          this.vagueWords = [...wordList.filter((w: WordWithStatus) => w.status === 2)];
          this.unknownWords = [...wordList.filter((w: WordWithStatus) => w.status === 3)];
          
          // 强制刷新组件
          this.refreshKey++;

          
          // 打印认识的单词详情
          this.knownWords.forEach((word, index) => {
            console.log(`StatListPage: 认识单词${index}: ${word.word} (ID: ${word.wordId})`);
          });
      } else {
          // 清空所有数组
          this.allWords = [];
          this.knownWords = [];
          this.vagueWords = [];
          this.unknownWords = [];
          this.refreshKey++;
          console.log('StatListPage: 无数据，清空所有数组');
      }
  }

  @Builder WordList(words: WordWithStatus[]) {
      if (words.length === 0) {
          Text($r('app.string.no_list_data'))
            .fontColor($r('app.color.text_secondary'))
            .width('100%')
            .textAlign(TextAlign.Center)
            .margin({ top: 50 })
      } else {
          List() {
              ForEach(words, (item: WordWithStatus, index: number) => {
                  ListItem() {
                      Row() {
                          Text(item.word).fontWeight(FontWeight.Bold).fontSize(18).layoutWeight(1)
                          Text(item.phonetic || '').fontSize(14).fontColor($r('app.color.text_secondary')).margin({ right: 10 })
                          Text(item.meaning || item.paraphrase || '').fontSize(14).layoutWeight(2)
                      }
                      .padding(15)
                      .backgroundColor($r('app.color.white'))
                      .borderRadius(8)
                      .margin({ bottom: 10 })
                  }
                  .key(`word_${item.wordId}_${index}`) // 添加唯一key
              }, (item: WordWithStatus, index: number) => `${item.wordId}_${item.status}_${index}`)
          }
          .width('100%')
          .height('100%')
          .padding(10)
      }
  }

  build() {
    Column() {
        Row() {
            Button('<').onClick(() => RouterUtil.back()).backgroundColor(Color.Transparent).fontColor($r('app.color.text_primary'))
            Text('单词列表').fontSize(20).fontWeight(FontWeight.Bold).layoutWeight(1)
            Button('刷新')
              .onClick(() => {
                console.log('StatListPage: 手动刷新按钮被点击');
                this.loadStatData();
              })
              .backgroundColor(Color.Transparent)
              .fontColor($r('app.color.primary_color'))
              .fontSize(14)
        }.width('100%').padding(10)

      Tabs() {
        TabContent() {
            Column() {
              Text(`认识的单词 (${this.knownWords.length}个)`)
                .fontSize(16)
                .margin({ top: 10, bottom: 10 })
                .fontColor($r('app.color.text_primary'))
              
              // 直接在这里渲染认识的单词列表，不使用Builder
              if (this.knownWords.length === 0) {
                Text($r('app.string.no_list_data'))
                  .fontColor($r('app.color.text_secondary'))
                  .width('100%')
                  .textAlign(TextAlign.Center)
                  .margin({ top: 50 })
              } else {
                List() {
                  ForEach(this.knownWords, (item: WordWithStatus, index: number) => {
                    ListItem() {
                      Row() {
                        Text(item.word).fontWeight(FontWeight.Bold).fontSize(18).layoutWeight(1)
                        Text(item.phonetic || '').fontSize(14).fontColor($r('app.color.text_secondary')).margin({ right: 10 })
                        Text(item.meaning || item.paraphrase || '').fontSize(14).layoutWeight(2)
                      }
                      .padding(15)
                      .backgroundColor($r('app.color.white'))
                      .borderRadius(8)
                      .margin({ bottom: 10 })
                    }
                  }, (item: WordWithStatus, index: number) => `known_${item.wordId}_${index}_${this.refreshKey}`)
                }
                .width('100%')
                .height('100%')
                .padding(10)
              }
            }
        }.tabBar($r('app.string.remember'))
        
        TabContent() {
            Column() {
              Text(`模糊的单词 (${this.vagueWords.length}个)`)
                .fontSize(16)
                .margin({ top: 10, bottom: 10 })
                .fontColor($r('app.color.text_primary'))
              this.WordList(this.vagueWords)
            }
        }.tabBar($r('app.string.vague'))
        
        TabContent() {
            Column() {
              Text(`不认识的单词 (${this.unknownWords.length}个)`)
                .fontSize(16)
                .margin({ top: 10, bottom: 10 })
                .fontColor($r('app.color.text_primary'))
              this.WordList(this.unknownWords)
            }
        }.tabBar($r('app.string.unknown'))
      }
      .barMode(BarMode.Fixed)
      .key(`tabs_${this.refreshKey}`) // 添加动态key强制刷新
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.bg_color'))
  }
}
