package com.wordrecite.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.wordrecite.entity.StudyRecord;
import org.apache.ibatis.annotations.Mapper;

/**
 * 学习记录Mapper接口
 */
@Mapper
public interface StudyRecordMapper extends BaseMapper<StudyRecord> {
}
