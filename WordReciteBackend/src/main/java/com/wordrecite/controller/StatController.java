package com.wordrecite.controller;

import com.wordrecite.service.StatService;
import com.wordrecite.utils.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiParam;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 统计Controller - 提供学习统计数据接口
 */
@RestController
@RequestMapping("/api/stat")
@Api(tags = "统计模块", description = "提供学习统计数据接口，支持查询用户的整体学习进度与掌握情况")
public class StatController {

    @Autowired
    private StatService statService;

    /**
     * 获取学习统计数据
     */
    @GetMapping("/get")
    @ApiOperation(value = "获取学习统计数据", notes = "返回用户的总单词数、已掌握单词数、学习进度百分比等统计信息")
    public Result<?> getStatistics(
            @ApiParam(value = "用户ID", required = true, example = "1")
            @RequestParam Integer userId
    ) {
        return statService.getStatistics(userId);
    }
}
