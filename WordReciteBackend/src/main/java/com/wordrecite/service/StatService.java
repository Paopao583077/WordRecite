package com.wordrecite.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.wordrecite.entity.StudyRecord;
import com.wordrecite.utils.Result;

import java.util.List;
import java.util.Map;

/**
 * 统计Service接口
 */
public interface StatService extends IService<StudyRecord> {

    /**
     * 获取学习统计数据
     */
    Result<?> getStatistics(Integer userId);
}
