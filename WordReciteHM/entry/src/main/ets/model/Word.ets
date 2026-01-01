export interface Word {
  wordId?: number;
  word: string;
  phonetic: string;
  paraphrase?: string;  // 后端返回的字段名
  meaning: string;      // 前端显示用的字段名，兼容旧代码
  current?: number;
  total?: number;
  status?: number; // 1: known, 2: vague, 3: unknown
}
