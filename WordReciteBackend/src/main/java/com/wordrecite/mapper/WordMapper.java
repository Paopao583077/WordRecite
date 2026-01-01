package com.wordrecite.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.wordrecite.entity.Word;
import org.apache.ibatis.annotations.Mapper;

/**
 * 单词Mapper接口
 */
@Mapper
public interface WordMapper extends BaseMapper<Word> {
}
