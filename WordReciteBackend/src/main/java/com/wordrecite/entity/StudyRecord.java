package com.wordrecite.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 学习记录实体类
 */
@Data
@TableName("t_study_record")
public class StudyRecord implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Integer recordId;

    private Integer userId;

    private Integer wordId;

    private Integer status;

    private LocalDateTime studyTime;

    private Integer isCompleted;
}
