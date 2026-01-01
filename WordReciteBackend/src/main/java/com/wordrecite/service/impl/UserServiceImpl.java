package com.wordrecite.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wordrecite.entity.User;
import com.wordrecite.mapper.UserMapper;
import com.wordrecite.service.UserService;
import com.wordrecite.utils.Result;
import org.springframework.stereotype.Service;

/**
 * 用户Service实现类
 */
@Service
public class UserServiceImpl extends ServiceImpl<UserMapper, User> implements UserService {

    @Override
    public Result<?> register(String username, String password) {
        // 校验入参
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            return Result.error(400, "账号/密码不能为空");
        }

        // 账号唯一性校验
        LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(User::getUsername, username);
        if (this.count(wrapper) > 0) {
            return Result.error(400, "账号已存在，请更换账号");
        }

        // 创建用户
        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setStatus(1);

        if (this.save(user)) {
            return Result.success("注册成功");
        }
        return Result.error(500, "注册失败，请稍后重试");
    }

    @Override
    public Result<?> login(String username, String password) {
        // 校验入参
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            return Result.error(400, "账号/密码不能为空");
        }

        // 查询用户
        LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(User::getUsername, username);
        User user = this.getOne(wrapper);

        if (user == null) {
            return Result.error(400, "账号不存在，请先注册");
        }

        // 账号状态校验
        if (user.getStatus() == 0) {
            return Result.error(401, "该账号已被禁用，无法登录");
        }

        // 密码校验
        if (!user.getPassword().equals(password)) {
            return Result.error(400, "密码错误，请重新输入");
        }

        // 返回用户信息
        java.util.HashMap<String, Object> data = new java.util.HashMap<>();
        data.put("userId", user.getUserId());
        data.put("username", user.getUsername());
        return Result.success("登录成功", data);
    }

    @Override
    public Result<?> modifyPwd(Integer userId, String oldPwd, String newPwd) {
        // 校验入参
        if (userId == null || oldPwd == null || newPwd == null ||
            oldPwd.trim().isEmpty() || newPwd.trim().isEmpty()) {
            return Result.error(400, "参数不能为空，请检查后重试");
        }

        // 查询用户
        User user = this.getById(userId);
        if (user == null || user.getStatus() == 0) {
            return Result.error(401, "用户无效，无法修改密码");
        }

        // 原密码校验
        if (!user.getPassword().equals(oldPwd)) {
            return Result.error(400, "原密码错误，请重新输入");
        }

        // 更新密码
        user.setPassword(newPwd);
        if (this.updateById(user)) {
            return Result.success("密码修改成功");
        }
        return Result.error(500, "密码修改失败，请稍后重试");
    }
}
