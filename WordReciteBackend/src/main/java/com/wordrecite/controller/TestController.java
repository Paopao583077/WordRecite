package com.wordrecite.controller;

import com.wordrecite.entity.StudyRecord;
import com.wordrecite.mapper.StudyRecordMapper;
import com.wordrecite.utils.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 测试Controller - 用于网络连接测试
 */
@RestController
@RequestMapping("/api/test")
public class TestController {

    @Autowired
    private StudyRecordMapper studyRecordMapper;

    /**
     * 简单的GET测试接口
     */
    @GetMapping("/hello")
    public Result<?> hello() {
        return Result.success("后端连接成功！当前时间: " + java.time.LocalDateTime.now(), null);
    }

    /**
     * 查询用户学习记录（调试用）
     */
    @GetMapping("/records/{userId}")
    public Result<?> getUserRecords(@PathVariable Integer userId) {
        List<StudyRecord> records = studyRecordMapper.selectList(
            new com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper<StudyRecord>()
                .eq(StudyRecord::getUserId, userId)
                .orderByDesc(StudyRecord::getStudyTime)
        );
        
        // 添加统计信息
        java.util.Map<String, Object> result = new java.util.HashMap<>();
        result.put("records", records);
        result.put("totalCount", records.size());
        result.put("completedCount", records.stream().filter(r -> r.getIsCompleted() == 1).count());
        result.put("status1Count", records.stream().filter(r -> r.getStatus() == 1 && r.getIsCompleted() == 1).count());
        result.put("status2Count", records.stream().filter(r -> r.getStatus() == 2 && r.getIsCompleted() == 1).count());
        result.put("status3Count", records.stream().filter(r -> r.getStatus() == 3 && r.getIsCompleted() == 1).count());
        
        return Result.success("查询成功", result);
    }

    /**
     * 网络连接测试页面
     */
    @GetMapping("/page")
    public String testPage() {
        return "<!DOCTYPE html>" +
            "<html>" +
            "<head>" +
                "<title>网络连接测试</title>" +
                "<meta charset=\"UTF-8\">" +
                "<style>" +
                    "body { font-family: Arial, sans-serif; margin: 40px; }" +
                    ".success { color: green; }" +
                    ".error { color: red; }" +
                    "button { padding: 10px 20px; margin: 10px; }" +
                    "#result { margin-top: 20px; padding: 10px; border: 1px solid #ccc; }" +
                "</style>" +
            "</head>" +
            "<body>" +
                "<h1>鸿蒙模拟器网络连接测试</h1>" +
                "<p>如果你能看到这个页面，说明基本网络连接正常！</p>" +
                "<button onclick=\"testAPI()\">测试API接口</button>" +
                "<button onclick=\"testRegister()\">测试注册接口</button>" +
                "<button onclick=\"testLogin()\">测试登录接口</button>" +
                "<div id=\"result\"></div>" +
                "<script>" +
                    "function showResult(message, isSuccess) {" +
                        "var result = document.getElementById('result');" +
                        "result.innerHTML = message;" +
                        "result.className = isSuccess ? 'success' : 'error';" +
                    "}" +
                    "function testAPI() {" +
                        "fetch('/api/test/hello')" +
                        ".then(function(response) { return response.json(); })" +
                        ".then(function(data) { showResult('API测试成功: ' + JSON.stringify(data, null, 2), true); })" +
                        ".catch(function(error) { showResult('API测试失败: ' + error.message, false); });" +
                    "}" +
                    "function testRegister() {" +
                        "fetch('/api/user/register', {" +
                            "method: 'POST'," +
                            "headers: { 'Content-Type': 'application/json' }," +
                            "body: JSON.stringify({" +
                                "username: 'browser_test_' + Date.now()," +
                                "password: 'e10adc3949ba59abbe56e057f20f883e'" +
                            "})" +
                        "})" +
                        ".then(function(response) { return response.json(); })" +
                        ".then(function(data) { showResult('注册测试结果: ' + JSON.stringify(data, null, 2), true); })" +
                        ".catch(function(error) { showResult('注册测试失败: ' + error.message, false); });" +
                    "}" +
                    "function testLogin() {" +
                        "fetch('/api/user/login', {" +
                            "method: 'POST'," +
                            "headers: { 'Content-Type': 'application/json' }," +
                            "body: JSON.stringify({" +
                                "username: 'testuser'," +
                                "password: 'e10adc3949ba59abbe56e057f20f883e'" +
                            "})" +
                        "})" +
                        ".then(function(response) { return response.json(); })" +
                        ".then(function(data) { showResult('登录测试结果: ' + JSON.stringify(data, null, 2), true); })" +
                        ".catch(function(error) { showResult('登录测试失败: ' + error.message, false); });" +
                    "}" +
                "</script>" +
            "</body>" +
            "</html>";
    }
}