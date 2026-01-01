# 鸿蒙单词背诵助手 - 后端服务

## 项目简介

本项目为「鸿蒙单词背诵助手」提供后端RESTful API接口支持，采用Spring Boot 2.7.x + MyBatis-Plus + MySQL 8.0技术栈开发。

## 技术栈

- **核心框架**: Spring Boot 2.7.18
- **ORM框架**: MyBatis-Plus 3.5.3.1
- **数据库**: MySQL 8.0
- **构建工具**: Maven

## 工程结构

```
WordReciteBackend/
├── pom.xml                           # Maven配置文件
├── README.md                         # 项目说明文档
├── src/main/
│   ├── java/com/wordrecite/
│   │   ├── WordReciteApplication.java    # 主启动类
│   │   ├── config/
│   │   │   ├── CorsConfig.java           # 跨域配置
│   │   │   ├── MybatisPlusConfig.java    # MyBatis-Plus配置
│   │   │   └── GlobalExceptionHandler.java # 全局异常处理
│   │   ├── controller/
│   │   │   ├── UserController.java       # 用户相关接口
│   │   │   ├── WordController.java       # 单词相关接口
│   │   │   ├── RecordController.java     # 学习记录接口
│   │   │   └── StatController.java       # 统计接口
│   │   ├── service/
│   │   │   ├── UserService.java          # 用户服务接口
│   │   │   ├── WordService.java          # 单词服务接口
│   │   │   ├── RecordService.java        # 学习记录服务接口
│   │   │   ├── StatService.java          # 统计服务接口
│   │   │   └── impl/
│   │   │       ├── UserServiceImpl.java
│   │   │       ├── WordServiceImpl.java
│   │   │       ├── RecordServiceImpl.java
│   │   │       └── StatServiceImpl.java
│   │   ├── mapper/
│   │   │   ├── UserMapper.java
│   │   │   ├── WordMapper.java
│   │   │   └── StudyRecordMapper.java
│   │   ├── entity/
│   │   │   ├── User.java
│   │   │   ├── Word.java
│   │   │   └── StudyRecord.java
│   │   └── utils/
│   │       ├── Result.java               # 统一响应封装
│   │       └── Md5Util.java              # MD5加密工具
│   └── resources/
│       └── application.yml               # 应用配置
└── src/main/sql/
    ├── create_table.sql                  # 建表脚本
    └── init_data.sql                     # 初始化数据脚本
```

## 数据库配置

### 1. 创建数据库

```sql
CREATE DATABASE word_recite DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 2. 执行建表脚本

```bash
# 在MySQL命令行中执行
mysql -u root -p word_recite < src/main/sql/create_table.sql
```

或登录MySQL后：
```sql
source /your/path/to/WordReciteBackend/src/main/sql/create_table.sql;
```

### 3. 初始化数据

```bash
mysql -u root -p word_recite < src/main/sql/init_data.sql
```

### 4. 修改数据库连接配置

编辑 `src/main/resources/application.yml`，修改数据库连接信息：

```yaml
spring:
  datasource:
    driver-class-name: com.mysql.cj.jdbc.Driver
    url: jdbc:mysql://localhost:3306/word_recite?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true
    username: root          # 修改为你的MySQL用户名
    password: root          # 修改为你的MySQL密码
```

## 启动方式

### 方式一：IDEA/Eclipse运行

1. 导入项目为Maven项目
2. 等待依赖下载完成
3. 运行 `WordReciteApplication.main()`
4. 控制台显示 "鸿蒙单词背诵助手后端服务启动成功！" 表示启动成功

### 方式二：命令行运行

```bash
mvn clean package -DskipTests
java -jar target/WordReciteBackend-1.0.0.jar
```

## 接口说明

### 统一响应格式

```json
{
  "code": 200,      // 200=成功, 400=参数错误, 401=未授权, 500=服务器错误
  "msg": "操作成功", // 提示信息
  "data": {}        // 业务数据
}
```

### 接口列表

| 模块 | 接口 | 方法 | 说明 |
|------|------|------|------|
| 用户 | `/api/user/register` | POST | 用户注册 |
| 用户 | `/api/user/login` | POST | 用户登录 |
| 用户 | `/api/user/modifyPwd` | POST | 修改密码 |
| 用户 | `/api/user/delete` | POST | 注销账号 |
| 单词 | `/api/word/get` | GET | 获取待学习单词 |
| 记录 | `/api/record/update` | POST | 更新学习记录 |
| 统计 | `/api/stat/get` | GET | 获取学习统计 |

### 接口详情

#### 1. 用户注册
- **URL**: `/api/user/register`
- **Method**: POST
- **Content-Type**: application/json
- **请求参数**:
```json
{
  "username": "test123",
  "password": "e10adc3949ba59abbe56e057f20f883e"
}
```
- **响应示例**:
```json
{
  "code": 200,
  "msg": "注册成功",
  "data": null
}
```

#### 2. 用户登录
- **URL**: `/api/user/login`
- **Method**: POST
- **Content-Type**: application/json
- **请求参数**:
```json
{
  "username": "test",
  "password": "e10adc3949ba59abbe56e057f20f883e"
}
```
- **响应示例**:
```json
{
  "code": 200,
  "msg": "登录成功",
  "data": {
    "userId": 1,
    "username": "test"
  }
}
```

#### 3. 获取待学习单词
- **URL**: `/api/word/get?userId=1`
- **Method**: GET
- **响应示例**:
```json
{
  "code": 200,
  "msg": "获取成功",
  "data": {
    "wordId": 1,
    "",
    "phonword": "appleetic": "/ˈæpl/",
    "paraphrase": "n. 苹果；苹果树",
    "currentIndex": 1,
    "totalCount": 50
  }
}
```

#### 4. 更新学习记录
- **URL**: `/api/record/update`
- **Method**: POST
- **Content-Type**: application/json
- **请求参数**:
```json
{
  "userId": 1,
  "wordId": 1,
  "status": 1  // 1=认识, 2=模糊, 3=不认识
}
```

#### 5. 获取学习统计
- **URL**: `/api/stat/get?userId=1`
- **Method**: GET
- **响应示例**:
```json
{
  "code": 200,
  "msg": "获取成功",
  "data": {
    "count_1": 10,
    "count_2": 5,
    "count_3": 3,
    "totalCount": 18,
    "wordList": [
      {
        "wordId": 1,
        "word": "apple",
        "phonetic": "/ˈæpl/",
        "paraphrase": "n. 苹果；苹果树",
        "status": 1
      }
    ]
  }
}
```

## 测试账号

- **账号**: test
- **密码**: 123456
- **MD5密码**: e10adc3949ba59abbe56e057f20f883e

## 接口文档（Knife4j）

本项目集成了Knife4j接口文档框架，提供可视化、可调试的API文档。

### 访问地址

启动项目后，访问：**http://localhost:8080/doc.html**

### 文档功能

- **接口列表**：按模块分类展示所有API接口
- **在线调试**：点击接口旁的「调试」按钮，可直接在页面填写参数并发送请求
- **文档导出**：支持导出Markdown/HTML格式文档，方便提交作业

### 使用步骤

1. 启动后端服务
2. 浏览器访问 `http://localhost:8080/doc.html`
3. 选择对应的接口模块，展开接口详情
4. 点击「调试」按钮，填写请求参数
5. 点击「发送」按钮，查看响应结果

### 文档导出

1. 在 Knife4j 文档页面顶部，找到「文档导出」按钮
2. 选择导出格式（Markdown 或 HTML）
3. 下载文档用于作业提交

## 注意事项

1. 前端需要对密码进行MD5加密后再传输
2. 本项目无任何音频相关功能
3. 支持跨域请求，可直接与前端联调
4. 默认端口为8080，可在application.yml中修改
5. 接口文档访问正常情况下无需额外配置
