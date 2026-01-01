package com.wordrecite.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wordrecite.entity.StudyRecord;
import com.wordrecite.entity.Word;
import com.wordrecite.mapper.StudyRecordMapper;
import com.wordrecite.mapper.WordMapper;
import com.wordrecite.service.StatService;
import com.wordrecite.utils.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.*;

/**
 * 统计Service实现类
 */
@Service
public class StatServiceImpl extends ServiceImpl<StudyRecordMapper, StudyRecord> implements StatService {

    @Autowired
    private StudyRecordMapper studyRecordMapper;

    @Autowired
    private WordMapper wordMapper;

    @Override
    public Result<?> getStatistics(Integer userId) {
        // 校验入参
        if (userId == null || userId <= 0) {
            return Result.error(400, "用户ID无效");
        }

        // 统计各状态单词数量 - 只统计已完成的学习记录
        Map<String, Object> data = new HashMap<>();

        LambdaQueryWrapper<StudyRecord> count1Wrapper = new LambdaQueryWrapper<>();
        count1Wrapper.eq(StudyRecord::getUserId, userId)
                     .eq(StudyRecord::getStatus, 1)
                     .eq(StudyRecord::getIsCompleted, 1);
        long count1 = studyRecordMapper.selectCount(count1Wrapper);

        LambdaQueryWrapper<StudyRecord> count2Wrapper = new LambdaQueryWrapper<>();
        count2Wrapper.eq(StudyRecord::getUserId, userId)
                     .eq(StudyRecord::getStatus, 2)
                     .eq(StudyRecord::getIsCompleted, 1);
        long count2 = studyRecordMapper.selectCount(count2Wrapper);

        LambdaQueryWrapper<StudyRecord> count3Wrapper = new LambdaQueryWrapper<>();
        count3Wrapper.eq(StudyRecord::getUserId, userId)
                     .eq(StudyRecord::getStatus, 3)
                     .eq(StudyRecord::getIsCompleted, 1);
        long count3 = studyRecordMapper.selectCount(count3Wrapper);

        long totalCount = count1 + count2 + count3;

        data.put("count_1", (int) count1);
        data.put("count_2", (int) count2);
        data.put("count_3", (int) count3);
        data.put("totalCount", (int) totalCount);

        // 查询已完成的学习记录单词列表
        LambdaQueryWrapper<StudyRecord> recordWrapper = new LambdaQueryWrapper<>();
        recordWrapper.eq(StudyRecord::getUserId, userId)
                     .eq(StudyRecord::getIsCompleted, 1)
                     .orderByDesc(StudyRecord::getStudyTime);
        List<StudyRecord> records = studyRecordMapper.selectList(recordWrapper);

        List<Map<String, Object>> wordList = new ArrayList<>();
        if (!records.isEmpty()) {
            for (StudyRecord record : records) {
                Word word = wordMapper.selectById(record.getWordId());
                if (word != null) {
                    Map<String, Object> wordData = new HashMap<>();
                    wordData.put("wordId", word.getWordId());
                    wordData.put("word", word.getWord());
                    wordData.put("phonetic", word.getPhonetic());
                    wordData.put("paraphrase", word.getParaphrase());
                    wordData.put("status", record.getStatus());
                    wordList.add(wordData);
                }
            }
        }

        data.put("wordList", wordList);

        if (totalCount == 0) {
            return Result.success("暂无学习记录", data);
        }
        return Result.success("获取成功", data);
    }
}
