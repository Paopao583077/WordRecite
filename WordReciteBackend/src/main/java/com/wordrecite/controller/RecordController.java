package com.wordrecite.controller;

import com.wordrecite.dto.StudyRecordUpdateDTO;
import com.wordrecite.service.RecordService;
import com.wordrecite.utils.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiParam;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 学习记录Controller - 提供学习记录更新接口
 */
@RestController
@RequestMapping("/api/record")
@Api(tags = "学习记录模块", description = "提供学习记录更新接口，用于记录用户的单词学习状态")
public class RecordController {

    @Autowired
    private RecordService recordService;

    /**
     * 更新学习记录
     */
    @PostMapping("/update")
    @ApiOperation(value = "更新学习记录", notes = "记录用户对单词的学习状态：1=认识，2=模糊，3=不认识")
    public Result<?> updateRecord(
            @ApiParam(value = "学习记录更新请求参数", required = true)
            @RequestBody StudyRecordUpdateDTO studyRecordUpdateDTO
    ) {
        return recordService.updateRecord(
                studyRecordUpdateDTO.getUserId(),
                studyRecordUpdateDTO.getWordId(),
                studyRecordUpdateDTO.getStatus()
        );
    }
}