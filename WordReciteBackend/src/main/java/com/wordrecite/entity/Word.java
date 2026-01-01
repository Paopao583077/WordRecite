package com.wordrecite.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.io.Serializable;

/**
 * 单词实体类
 */
@Data
@TableName("t_word")
public class Word implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Integer wordId;

    private String word;

    private String phonetic;

    private String paraphrase;

    private String category;
}
