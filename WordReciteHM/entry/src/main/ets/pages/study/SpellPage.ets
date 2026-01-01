import { HttpUtil } from '../../utils/HttpUtil';
import { RouterUtil } from '../../utils/RouterUtil';
import { TipDialog } from '../../components/TipDialog';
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
export struct SpellPage {
  @State currentWord: Word | null = null;
  @State inputWord: string = '';
  @State isCorrect: boolean = false;
  @State hintCount: number = 0;
  @State hintText: string = '';
  
  dialogController: CustomDialogController = new CustomDialogController({
    builder: TipDialog({
      title: '确认',
      message: '确定不会拼写吗？将标记为不认识。',
      onConfirm: () => {
        this.markUnknown();
      }
    }),
    autoCancel: true
  });

  aboutToAppear() {
    this.loadWord();
  }

  async loadWord() {
    this.isCorrect = false;
    this.inputWord = '';
    this.hintCount = 0;
    this.hintText = '';
    
    const userId = await PreferencesUtil.getString(PREF_USER_ID);
    if (!userId) {
      promptAction.showToast({ message: '用户未登录' });
      return;
    }
    
    const res = await HttpUtil.get<Word>(`/word/get?userId=${userId}`);
    if (res) {
      // 处理字段映射：后端返回paraphrase，前端使用meaning
      if (res.paraphrase && !res.meaning) {
        res.meaning = res.paraphrase;
      }
      this.currentWord = res;
    } else {
        promptAction.showToast({ message: '练习完成' });
    }
  }

  checkAnswer(val: string) {
    this.inputWord = val;
    if (!this.currentWord) return;
    
    const input = val.trim().toLowerCase();
    const target = this.currentWord.word.trim().toLowerCase();
    
    if (input === target) {
      this.isCorrect = true;
      setTimeout(() => {
        this.loadWord();
      }, 1000);
    }
  }

  showHint() {
    if (!this.currentWord) return;
    this.hintCount++;
    if (this.hintCount === 1) {
      this.hintText = this.currentWord.word.substring(0, 1) + '...';
    } else {
      this.hintText = this.currentWord.word;
    }
  }

  async markUnknown(): Promise<void> {
    if (!this.currentWord || !this.currentWord.wordId) return;
    
    const userId = await PreferencesUtil.getString(PREF_USER_ID);
    if (!userId) {
      promptAction.showToast({ message: '用户未登录' });
      return;
    }
    
    const updateRequest: UpdateStatusRequest = { 
      userId: parseInt(userId), 
      wordId: this.currentWord.wordId, 
      status: 3 
    };
    await HttpUtil.post<object>('/record/update', updateRequest);
    this.loadWord();
  }

  build() {
    Column() {
        Row() {
            Text('写单词').fontSize(20).fontWeight(FontWeight.Bold)
        }.width('100%').padding(20)

      if (this.currentWord) {
        Text(this.currentWord.meaning)
          .fontSize(24)
          .margin({ top: 50, bottom: 30 })
        
        TextInput({ placeholder: '请输入单词', text: this.inputWord })
          .onChange((val: string) => this.checkAnswer(val))
          .width('80%')
          .height(48)
          .margin({ bottom: 10 })
        
        if (this.isCorrect) {
          Text('回答正确！')
            .fontSize(20)
            .fontColor($r('app.color.success'))
            .margin({ bottom: 20 })
        }

        if (this.hintText) {
             Text(this.hintText)
                .fontSize(18)
                .fontColor($r('app.color.text_secondary'))
                .margin({ bottom: 20 })
        }

        Row() {
            Button($r('app.string.hint'))
                .onClick(() => this.showHint())
                .backgroundColor($r('app.color.primary_color'))
                .margin({ right: 20 })
            Button($r('app.string.i_dont_know'))
                .onClick(() => {
                    this.dialogController.open();
                })
                .backgroundColor($r('app.color.error'))
        }
      }
    }
    .width('100%')
    .height('100%')
  }
}