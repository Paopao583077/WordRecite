import http from '@ohos.net.http';
import promptAction from '@ohos.promptAction';
import { MOCK, API_BASE } from './Constants';
import { Logger } from './Logger';

interface ApiResponse<T> {
  code: number;
  msg: string;
  data: T;
}

export interface LoginResponse {
  token: string;
  userId: string;
}

interface Word {
  wordId?: number;
  word: string;
  phonetic: string;
  paraphrase?: string;
  meaning: string;
  current?: number;
  total?: number;
  status?: number;
}

interface UserLoginRequest {
  username: string;
  password: string;
}

interface RecordUpdateRequest {
  word: string;
  status: number;
}

interface UserDeleteRequest {
  password: string;
}

interface MockLoginData {
  token: string;
  userId: string;
}

interface EmptyData {
}

export class HttpUtil {
  static async get<T>(url: string): Promise<T | null> {
    if (MOCK) {
      return HttpUtil.mockRequest<T>(url);
    }
    return HttpUtil.request<T>(url, http.RequestMethod.GET);
  }

  static async post<T>(url: string, body: object): Promise<T | null> {
    if (MOCK) {
      return HttpUtil.mockRequest<T>(url, body);
    }
    return HttpUtil.request<T>(url, http.RequestMethod.POST, body);
  }

  private static async request<T>(url: string, method: http.RequestMethod, body?: object): Promise<T | null> {
    const httpRequest = http.createHttp();
    const fullUrl = API_BASE + url;
    
    Logger.info('HttpUtil', `Making request to: ${fullUrl}`);
    Logger.info('HttpUtil', `Method: ${method}, Body: ${JSON.stringify(body)}`);
    
    try {
      const response = await httpRequest.request(fullUrl, {
        method: method,
        extraData: body,
        header: {
          'Content-Type': 'application/json'
        },
        readTimeout: 10000,
        connectTimeout: 10000
      });
      
      Logger.info('HttpUtil', `Response code: ${response.responseCode}`);
      Logger.info('HttpUtil', `Response result: ${response.result}`);
      
      if (response.responseCode === 200) {
        const result = JSON.parse(response.result as string) as ApiResponse<T>;
        if (result.code === 200) {
          return result.data;
        } else {
          promptAction.showToast({ message: result.msg || 'Error' });
          return null;
        }
      } else {
        promptAction.showToast({ message: 'Network Error: ' + response.responseCode });
        return null;
      }
    } catch (e) {
      promptAction.showToast({ message: 'Network Exception' });
      Logger.error('HttpUtil', `Request failed: URL=${API_BASE + url}, Error=${JSON.stringify(e)}`);
      return null;
    } finally {
      httpRequest.destroy();
    }
  }

  private static mockRequest<T>(url: string, body?: object): Promise<T | null> {
    return new Promise<T | null>((resolve) => {
      setTimeout(() => {
        const emptyData: EmptyData = {};
        let data: ApiResponse<T> = { code: 0, msg: '', data: emptyData as T };
        if (url === '/user/login') {
          const loginBody = body as UserLoginRequest;
          if (loginBody && loginBody.username && loginBody.password) {
            const loginData: MockLoginData = { token: 'mock_token', userId: '123' };
            data = { code: 200, msg: 'ok', data: loginData as T };
          } else {
            const emptyData: EmptyData = {};
            data = { code: 400, msg: 'Invalid credentials', data: emptyData as T };
          }
        } else if (url === '/user/register') {
          const emptyData: EmptyData = {};
          data = { code: 200, msg: 'ok', data: emptyData as T };
        } else if (url === '/word/get') {
          const apple: Word = { word: 'apple', phonetic: '/ˈæpl/', meaning: 'n. 苹果', current: 1, total: 10 };
          const banana: Word = { word: 'banana', phonetic: '/bəˈnɑːnə/', meaning: 'n. 香蕉', current: 2, total: 10 };
          const orange: Word = { word: 'orange', phonetic: '/ˈɒrɪndʒ/', meaning: 'n. 橙子', current: 3, total: 10 };
          const words: Word[] = [apple, banana, orange];
          const randomWord = words[Math.floor(Math.random() * words.length)];
          data = { code: 200, msg: 'ok', data: randomWord as T };
        } else if (url === '/record/update') {
          const updateBody = body as RecordUpdateRequest;
          const emptyData: EmptyData = {};
          data = { code: 200, msg: 'ok', data: emptyData as T };
        } else if (url === '/stat/get') {
          const apple: Word = { word: 'apple', phonetic: '/ˈæpl/', meaning: 'n. 苹果', status: 1 };
          const banana: Word = { word: 'banana', phonetic: '/bəˈnɑːnə/', meaning: 'n. 香蕉', status: 2 };
          const grape: Word = { word: 'grape', phonetic: '/ɡreɪp/', meaning: 'n. 葡萄', status: 3 };
          const pear: Word = { word: 'pear', phonetic: '/peə/', meaning: 'n. 梨', status: 1 };
          const peach: Word = { word: 'peach', phonetic: '/piːtʃ/', meaning: 'n. 桃子', status: 2 };
          const statData: Word[] = [apple, banana, grape, pear, peach];
          data = { code: 200, msg: 'ok', data: statData as T };
        } else if (url === '/user/delete') {
          const deleteBody = body as UserDeleteRequest;
          const emptyData: EmptyData = {};
          data = { code: 200, msg: 'ok', data: emptyData as T };
        }
        
        if (data.code === 200) {
          resolve(data.data as T);
        } else {
          promptAction.showToast({ message: data.msg });
          resolve(null);
        }
      }, 500);
    });
  }
}