export interface StatData {
  count_1: number;
  count_2: number;
  count_3: number;
  totalCount: number;
  wordList: WordWithStatus[];
}

export interface WordWithStatus {
  wordId: number;
  word: string;
  phonetic: string;
  paraphrase: string;
  meaning?: string;
  status: number;
}