package com.wordrecite.dto;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

/**
 * 密码修改请求DTO
 */
@Data
@ApiModel(description = "密码修改请求参数（JSON格式），所有密码均需前端MD5加密后传输")
public class UserModifyPwdDTO {

    @ApiModelProperty(value = "用户ID", example = "1", required = true)
    private Integer userId;

    @ApiModelProperty(value = "原密码（MD5加密）", example = "e10adc3949ba59abbe56e057f20f883e", required = true)
    private String oldPwd;

    @ApiModelProperty(value = "新密码（MD5加密）", example = "d8578edf8458ce06fbc5bb76a58c5ca4", required = true)
    private String newPwd;
}
