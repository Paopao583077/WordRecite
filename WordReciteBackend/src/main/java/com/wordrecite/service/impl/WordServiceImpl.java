package com.wordrecite.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wordrecite.entity.StudyRecord;
import com.wordrecite.entity.Word;
import com.wordrecite.mapper.StudyRecordMapper;
import com.wordrecite.mapper.WordMapper;
import com.wordrecite.service.WordService;
import com.wordrecite.utils.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 单词Service实现类
 */
@Service
public class WordServiceImpl extends ServiceImpl<WordMapper, Word> implements WordService {

    @Autowired
    private StudyRecordMapper studyRecordMapper;

    @Autowired
    private WordMapper wordMapper;

    @Override
    public Result<?> getNextWord(Integer userId) {
        // 校验入参
        if (userId == null || userId <= 0) {
            return Result.error(400, "用户ID无效");
        }

        // 第一步：查询未完成学习的单词
        LambdaQueryWrapper<StudyRecord> recordWrapper = new LambdaQueryWrapper<>();
        recordWrapper.eq(StudyRecord::getUserId, userId)
                     .eq(StudyRecord::getIsCompleted, 0)
                     .orderByAsc(StudyRecord::getStudyTime)
                     .last("LIMIT 1");
        StudyRecord uncompletedRecord = studyRecordMapper.selectOne(recordWrapper);

        Word word = null;
        if (uncompletedRecord != null) {
            word = wordMapper.selectById(uncompletedRecord.getWordId());
        } else {
            // 第二步：若无未完成单词，查询用户未学习过的单词
            // 查询用户已学习过的单词ID列表
            LambdaQueryWrapper<StudyRecord> learnedWrapper = new LambdaQueryWrapper<>();
            learnedWrapper.eq(StudyRecord::getUserId, userId)
                         .select(StudyRecord::getWordId);
            java.util.List<StudyRecord> learnedRecords = studyRecordMapper.selectList(learnedWrapper);
            java.util.List<Integer> learnedWordIds = learnedRecords.stream()
                    .map(StudyRecord::getWordId)
                    .collect(Collectors.toList());

            // 查询未学习过的单词
            LambdaQueryWrapper<Word> wordWrapper = new LambdaQueryWrapper<>();
            if (!learnedWordIds.isEmpty()) {
                wordWrapper.notIn(Word::getWordId, learnedWordIds);
            }
            wordWrapper.orderByAsc(Word::getWordId).last("LIMIT 1");
            word = wordMapper.selectOne(wordWrapper);
        }

        // 无更多单词
        if (word == null) {
            return Result.success("无更多单词", null);
        }

        // 统计已学习单词数
        LambdaQueryWrapper<StudyRecord> countWrapper = new LambdaQueryWrapper<>();
        countWrapper.eq(StudyRecord::getUserId, userId);
        int currentIndex = studyRecordMapper.selectCount(countWrapper).intValue();

        // 总单词数
        int totalCount = wordMapper.selectCount(null).intValue();

        // 组装数据
        Map<String, Object> data = new HashMap<>();
        data.put("wordId", word.getWordId());
        data.put("word", word.getWord());
        data.put("phonetic", word.getPhonetic());
        data.put("paraphrase", word.getParaphrase());
        data.put("currentIndex", currentIndex + 1);
        data.put("totalCount", totalCount);

        return Result.success("获取成功", data);
    }
}
