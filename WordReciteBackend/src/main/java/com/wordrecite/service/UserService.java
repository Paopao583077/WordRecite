package com.wordrecite.service;

import com.wordrecite.entity.User;
import com.baomidou.mybatisplus.extension.service.IService;
import com.wordrecite.utils.Result;

/**
 * 用户Service接口
 */
public interface UserService extends IService<User> {

    /**
     * 用户注册
     */
    Result<?> register(String username, String password);

    /**
     * 用户登录
     */
    Result<?> login(String username, String password);

    /**
     * 修改密码
     */
    Result<?> modifyPwd(Integer userId, String oldPwd, String newPwd);
}
