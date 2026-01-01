package com.wordrecite.dto;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

/**
 * 用户注册请求DTO
 */
@Data
@ApiModel(description = "用户注册请求参数（JSON格式），密码需前端MD5加密后传输")
public class UserRegisterDTO {

    @ApiModelProperty(value = "用户登录账号", example = "test123", required = true)
    private String username;

    @ApiModelProperty(value = "MD5加密后的用户密码", example = "e10adc3949ba59abbe56e057f20f883e", required = true)
    private String password;
}
