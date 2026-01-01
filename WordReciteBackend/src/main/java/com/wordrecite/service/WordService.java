package com.wordrecite.service;

import com.wordrecite.entity.Word;
import com.baomidou.mybatisplus.extension.service.IService;
import com.wordrecite.utils.Result;

import java.util.Map;

/**
 * 单词Service接口
 */
public interface WordService extends IService<Word> {

    /**
     * 获取待学习单词
     */
    Result<?> getNextWord(Integer userId);
}
