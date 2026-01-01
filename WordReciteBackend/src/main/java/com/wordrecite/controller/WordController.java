package com.wordrecite.controller;

import com.wordrecite.service.WordService;
import com.wordrecite.utils.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiParam;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 单词Controller - 提供单词获取接口
 */
@RestController
@RequestMapping("/api/word")
@Api(tags = "单词管理模块", description = "提供单词查询与获取接口，支持获取用户待学习的下一个单词")
public class WordController {

    @Autowired
    private WordService wordService;

    /**
     * 获取待学习单词
     */
    @GetMapping("/get")
    @ApiOperation(value = "获取待学习单词", notes = "根据用户ID返回该用户尚未掌握（status=0）的单词，若已完成全部单词学习则返回提示信息")
    public Result<?> getNextWord(
            @ApiParam(value = "用户ID", required = true, example = "1")
            @RequestParam Integer userId
    ) {
        return wordService.getNextWord(userId);
    }
}
