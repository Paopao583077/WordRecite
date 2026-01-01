package com.wordrecite.dto;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

/**
 * 学习记录更新请求DTO
 */
@Data
@ApiModel(description = "学习记录更新请求参数（JSON格式），用于记录用户单词学习结果")
public class StudyRecordUpdateDTO {

    @ApiModelProperty(value = "用户ID", example = "1", required = true)
    private Integer userId;

    @ApiModelProperty(value = "单词ID", example = "101", required = true)
    private Integer wordId;

    @ApiModelProperty(value = "学习状态", example = "1", required = true)
    private Integer status;
}
