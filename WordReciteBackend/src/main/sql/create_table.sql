-- =====================================================
-- 鸿蒙单词背诵助手 - 数据库表结构创建脚本
-- 数据库: word_recite
-- =====================================================

-- 删除已存在的表（如果需要重新初始化）
DROP TABLE IF EXISTS t_study_record;
DROP TABLE IF EXISTS t_word;
DROP TABLE IF EXISTS t_user;

-- =====================================================
-- 1. 用户表 (t_user)
-- =====================================================
CREATE TABLE t_user (
    user_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户唯一ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '登录账号',
    password VARCHAR(32) NOT NULL COMMENT 'MD5加密后的密码',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    status TINYINT DEFAULT 1 COMMENT '账号状态（1：正常，0：注销）',
    INDEX idx_username (username),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- =====================================================
-- 2. 单词库表 (t_word)
-- =====================================================
CREATE TABLE t_word (
    word_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '单词唯一ID',
    word VARCHAR(50) NOT NULL COMMENT '单词拼写（正确答案）',
    phonetic VARCHAR(100) NULL COMMENT '国际音标',
    paraphrase TEXT NOT NULL COMMENT '单词汉语释义',
    category VARCHAR(50) DEFAULT 'CET4' COMMENT '单词分类（CET4/CET6/考研）',
    INDEX idx_word (word),
    INDEX idx_category (category)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='单词库表';

-- =====================================================
-- 3. 学习记录表 (t_study_record)
-- =====================================================
CREATE TABLE t_study_record (
    record_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录唯一ID',
    user_id INT NOT NULL COMMENT '用户ID',
    word_id INT NOT NULL COMMENT '单词ID',
    status TINYINT NOT NULL COMMENT '学习状态（1：认识，2：模糊，3：不认识）',
    study_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '学习时间',
    is_completed TINYINT DEFAULT 0 COMMENT '是否完成学习（0：未完成，1：已完成）',
    INDEX idx_user_id (user_id),
    INDEX idx_word_id (word_id),
    INDEX idx_user_word (user_id, word_id),
    INDEX idx_status (status),
    INDEX idx_completed (user_id, is_completed),
    FOREIGN KEY (user_id) REFERENCES t_user(user_id) ON DELETE CASCADE,
    FOREIGN KEY (word_id) REFERENCES t_word(word_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学习记录表';
