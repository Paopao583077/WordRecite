package com.wordrecite.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.wordrecite.entity.StudyRecord;
import com.wordrecite.utils.Result;

/**
 * 学习记录Service接口
 */
public interface RecordService extends IService<StudyRecord> {

    Result<?> updateRecord(Integer userId, Integer wordId, Integer status);
}
