import { HttpUtil } from '../../utils/HttpUtil';
import { RouterUtil } from '../../utils/RouterUtil';
import { WordCard } from '../../components/WordCard';
import { Word } from '../../model/Word';
import promptAction from '@ohos.promptAction';
import { PreferencesUtil } from '../../utils/PreferencesUtil';
import { PREF_USER_ID } from '../../utils/Constants';

interface UpdateStatusRequest {
  userId: number;
  wordId: number;
  status: number;
}

@Component
export struct RememberPage {
  @State currentWord: Word | null = null;
  @State isLoading: boolean = false;

  aboutToAppear() {
    this.loadWord();
  }

  async loadWord() {
    this.isLoading = true;
    
    const userId = await PreferencesUtil.getString(PREF_USER_ID);
    if (!userId) {
      promptAction.showToast({ message: '用户未登录' });
      this.isLoading = false;
      return;
    }
    
    const res = await HttpUtil.get<Word>(`/word/get?userId=${userId}`);
    this.isLoading = false;
    if (res) {
      // 处理字段映射：后端返回paraphrase，前端使用meaning
      if (res.paraphrase && !res.meaning) {
        res.meaning = res.paraphrase;
      }
      this.currentWord = res;
      this.currentWord = res;
    } else {
      promptAction.showToast({ message: '本次学习完成' });
    }
  }

  async updateStatus(status: number): Promise<void> {
    if (!this.currentWord || !this.currentWord.wordId) return;
    
    const userId = await PreferencesUtil.getString(PREF_USER_ID);
    if (!userId) {
      promptAction.showToast({ message: '用户未登录' });
      return;
    }
    
    const updateRequest: UpdateStatusRequest = { 
      userId: parseInt(userId), 
      wordId: this.currentWord.wordId, 
      status: status 
    };
    await HttpUtil.post<object>('/record/update', updateRequest);
    this.loadWord();
  }

  build() {
    Column() {
      Row() {
        Text('记单词')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
      }
      .width('100%')
      .padding(20)
      if (this.currentWord) {
        WordCard({
          word: this.currentWord.word,
          phonetic: this.currentWord.phonetic,
          meaning: this.currentWord.meaning
        })
        .margin({ top: 50, bottom: 50 })
        .width('90%')
      } else {
         Text('加载中...').margin({ top: 100 })
      }

      Blank()

      Row() {
        Button($r('app.string.remember'))
          .onClick(() => this.updateStatus(1))
          .backgroundColor($r('app.color.success'))
          .fontColor($r('app.color.white'))
          .layoutWeight(1)
          .margin({ right: 10 })
        
        Button($r('app.string.vague'))
          .onClick(() => this.updateStatus(2))
          .backgroundColor('#FFA500')
          .fontColor($r('app.color.white'))
          .layoutWeight(1)
          .margin({ right: 10 })
          
        Button($r('app.string.unknown'))
          .onClick(() => this.updateStatus(3))
          .backgroundColor($r('app.color.error'))
          .fontColor($r('app.color.white'))
          .layoutWeight(1)
      }
      .width('90%')
      .margin({ bottom: 30 })
    }
    .width('100%')
    .height('100%')
  }
}