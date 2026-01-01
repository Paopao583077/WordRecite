-- =====================================================
-- 鸿蒙单词背诵助手 - 初始化数据脚本
-- 数据库: word_recite
-- =====================================================

-- =====================================================
-- 1. 插入测试用户
-- 账号: test
-- 密码: 123456 (MD5加密后: e10adc3949ba59abbe56e057f20f883e)
-- =====================================================
INSERT INTO t_user (username, password, status) VALUES
('test', 'e10adc3949ba59abbe56e057f20f883e', 1);

-- =====================================================
-- 2. 插入CET4单词库数据（50个单词）
-- =====================================================
INSERT INTO t_word (word, phonetic, paraphrase, category) VALUES
('apple', '/ˈæpl/', 'n. 苹果；苹果树', 'CET4'),
('banana', '/bəˈnɑːnə/', 'n. 香蕉', 'CET4'),
('cat', '/kæt/', 'n. 猫；猫科动物', 'CET4'),
('dog', '/dɒɡ/', 'n. 狗；犬科动物', 'CET4'),
('elephant', '/ˈelɪfənt/', 'n. 大象', 'CET4'),
('flower', '/ˈflaʊə/', 'n. 花；花朵', 'CET4'),
('garden', '/ˈɡɑːdn/', 'n. 花园；菜园', 'CET4'),
('horse', '/hɔːs/', 'n. 马；骏马', 'CET4'),
('island', '/ˈaɪlənd/', 'n. 岛屿；岛', 'CET4'),
('jungle', '/ˈdʒʌŋɡl/', 'n. 丛林；密林', 'CET4'),
('kite', '/kaɪt/', 'n. 风筝', 'CET4'),
('lion', '/ˈlaɪən/', 'n. 狮子', 'CET4'),
('mountain', '/ˈmaʊntən/', 'n. 山；山脉', 'CET4'),
('notebook', '/ˈnəʊtbʊk/', 'n. 笔记本；笔记本电脑', 'CET4'),
('orange', '/ˈɒrɪndʒ/', 'n. 橙子；橙色', 'CET4'),
('pencil', '/ˈpensl/', 'n. 铅笔', 'CET4'),
('queen', '/kwiːn/', 'n. 女王；王后', 'CET4'),
('river', '/ˈrɪvə/', 'n. 河流；江', 'CET4'),
('school', '/skuːl/', 'n. 学校；学院', 'CET4'),
('tree', '/triː/', 'n. 树；树木', 'CET4'),
('umbrella', '/ʌmˈbrelə/', 'n. 伞；雨伞', 'CET4'),
('village', '/ˈvɪlɪdʒ/', 'n. 村庄；乡村', 'CET4'),
('water', '/ˈwɔːtə/', 'n. 水；海水', 'CET4'),
('xylophone', '/ˈzaɪləfəʊn/', 'n. 木琴', 'CET4'),
('yellow', '/ˈjeləʊ/', 'n. 黄色 adj. 黄色的', 'CET4'),
('zebra', '/ˈziːbrə/', 'n. 斑马', 'CET4'),
('ability', '/əˈbɪləti/', 'n. 能力；才能', 'CET4'),
('bridge', '/brɪdʒ/', 'n. 桥；桥梁', 'CET4'),
('culture', '/ˈkʌltʃə/', 'n. 文化；文明', 'CET4'),
('danger', '/ˈdeɪndʒə/', 'n. 危险；风险', 'CET4'),
('education', '/ˌedʒuˈkeɪʃn/', 'n. 教育；培养', 'CET4'),
('family', '/ˈfæməli/', 'n. 家庭；家人', 'CET4'),
('government', '/ˈɡʌvənmənt/', 'n. 政府；治理', 'CET4'),
('history', '/ˈhɪstri/', 'n. 历史；过去', 'CET4'),
('industry', '/ˈɪndəstri/', 'n. 工业；产业', 'CET4'),
('journalist', '/ˈdʒɜːnəlɪst/', 'n. 记者；新闻工作者', 'CET4'),
('knowledge', '/ˈnɒlɪdʒ/', 'n. 知识；学问', 'CET4'),
('language', '/ˈlæŋɡwɪdʒ/', 'n. 语言；文字', 'CET4'),
('memory', '/ˈmeməri/', 'n. 记忆；记忆力', 'CET4'),
('nature', '/ˈneɪtʃə/', 'n. 自然；自然界', 'CET4'),
('operation', '/ˌɒpəˈreɪʃn/', 'n. 操作；手术', 'CET4'),
('position', '/pəˈzɪʃn/', 'n. 位置；职位', 'CET4'),
('quality', '/ˈkwɒləti/', 'n. 质量；品质', 'CET4'),
('reason', '/ˈriːzn/', 'n. 原因；理由', 'CET4'),
('society', '/səˈsaɪəti/', 'n. 社会；社团', 'CET4'),
('technology', '/tekˈnɒlədʒi/', 'n. 技术；科技', 'CET4'),
('university', '/ˌjuːnɪˈvɜːsəti/', 'n. 大学；综合性大学', 'CET4'),
('victory', '/ˈvɪktəri/', 'n. 胜利；成功', 'CET4'),
('wealth', '/welθ/', 'n. 财富；富裕', 'CET4'),
('youth', '/juːθ/', 'n. 青年；青春', 'CET4');
