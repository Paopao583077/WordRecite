package com.wordrecite.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wordrecite.entity.StudyRecord;
import com.wordrecite.mapper.StudyRecordMapper;
import com.wordrecite.service.RecordService;
import com.wordrecite.utils.Result;
import org.springframework.stereotype.Service;

/**
 * 学习记录Service实现类
 */
@Service
public class RecordServiceImpl extends ServiceImpl<StudyRecordMapper, StudyRecord> implements RecordService {

    @Override
    public Result<?> updateRecord(Integer userId, Integer wordId, Integer status) {
        // 校验入参
        if (userId == null || wordId == null || status == null) {
            return Result.error(400, "参数无效，请检查后重试");
        }
        if (status < 1 || status > 3) {
            return Result.error(400, "学习状态值无效，必须为1/2/3");
        }

        // 查询学习记录
        LambdaQueryWrapper<StudyRecord> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StudyRecord::getUserId, userId)
               .eq(StudyRecord::getWordId, wordId);
        StudyRecord record = this.getOne(wrapper);

        if (record != null) {
            // 存在记录，更新
            record.setStatus(status);
            record.setIsCompleted(1);
            record.setStudyTime(java.time.LocalDateTime.now());
            if (this.updateById(record)) {
                return Result.success("记录更新成功");
            }
        } else {
            // 不存在记录，创建新记录
            StudyRecord newRecord = new StudyRecord();
            newRecord.setUserId(userId);
            newRecord.setWordId(wordId);
            newRecord.setStatus(status);
            newRecord.setIsCompleted(1);
            newRecord.setStudyTime(java.time.LocalDateTime.now());
            if (this.save(newRecord)) {
                return Result.success("记录更新成功");
            }
        }
        return Result.error(500, "记录更新失败，请稍后重试");
    }
}
