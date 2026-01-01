package com.wordrecite.controller;

import com.wordrecite.dto.UserLoginDTO;
import com.wordrecite.dto.UserModifyPwdDTO;
import com.wordrecite.dto.UserRegisterDTO;
import com.wordrecite.service.UserService;
import com.wordrecite.utils.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiParam;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 用户Controller - 提供用户注册、登录、密码修改接口
 */
@RestController
@RequestMapping("/api/user")
@Api(tags = "用户管理模块", description = "提供用户注册、登录、密码修改三大核心接口，所有密码均为MD5加密后传输与存储")
public class UserController {

    @Autowired
    private UserService userService;

    /**
     * 用户注册
     */
    @PostMapping("/register")
    @ApiOperation(value = "用户注册", notes = "接收前端提交的加密账号与密码，校验账号唯一性后创建新用户，注册成功返回提示信息")
    public Result<?> register(
            @ApiParam(value = "用户注册请求参数", required = true)
            @RequestBody UserRegisterDTO userRegisterDTO
    ) {
        return userService.register(userRegisterDTO.getUsername(), userRegisterDTO.getPassword());
    }

    /**
     * 用户登录
     */
    @PostMapping("/login")
    @ApiOperation(value = "用户登录", notes = "接收前端提交的加密账号与密码，验证用户身份，登录成功返回用户基本信息")
    public Result<?> login(
            @ApiParam(value = "用户登录请求参数", required = true)
            @RequestBody UserLoginDTO userLoginDTO
    ) {
        return userService.login(userLoginDTO.getUsername(), userLoginDTO.getPassword());
    }

    /**
     * 修改密码
     */
    @PostMapping("/modifyPwd")
    @ApiOperation(value = "修改密码", notes = "验证原密码后修改为新密码，所有密码均需前端MD5加密后传输")
    public Result<?> modifyPwd(
            @ApiParam(value = "密码修改请求参数", required = true)
            @RequestBody UserModifyPwdDTO userModifyPwdDTO
    ) {
        return userService.modifyPwd(
                userModifyPwdDTO.getUserId(),
                userModifyPwdDTO.getOldPwd(),
                userModifyPwdDTO.getNewPwd()
        );
    }
}
