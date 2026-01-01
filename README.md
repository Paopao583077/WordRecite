# 设计文档



## 1 开发实现

鸿蒙端使用HarmonyOS（5.0.0） ArkTS + ArkUI开发，后端采用SpirngBoot框架（2.7.8），数据库使用MySQL（8）。主要开发方式为先弄清项目框架和功能，再分别写出前后端两份提示词，交由Claude Code完成初始代码。再分别在idea和deveco中配置环境和调试改错。。

## 2 程序功能

### 2.1 整体定位

本项目是一款面向HarmonyOS平台的单词记忆学习移动应用，支持用户注册登录、单词背诵练习、拼写测试及学习进度统计。

### 2.2 前端功能清单

- 用户注册与登录，支持记住账号
- 启动页与登录页引导
- 记单词模式：认识/模糊/不认识三档反馈
- 拼写模式：输入验证与提示功能
- 统计数据展示：柱状图与饼图可视化
- 单词列表：按状态分类浏览

### 2.3 后端功能清单

- 用户注册、登录、密码修改接口
- 获取待学习单词接口
- 更新学习状态记录接口
- 学习统计数据查询接口
- 全局异常处理与统一响应封装
- Knife4j在线接口文档

### 2.4 数据库核心实体与关系

系统包含三个核心实体：用户（User）存储账号信息；单词（Word）存储词库数据；学习记录（StudyRecord）关联用户与单词，记录学习状态与完成进度。用户与学习记录为一对多关系，单词与学习记录亦为对多关系，通过user_id和word_id外键约束实现数据完整性。


## 3 设计思想

### 3.1 架构模式

本项目采用前后端分离架构模式。前端基于HarmonyOS ArkTS + ArkUI开发原生应用，后端基于Spring Boot 2.7构建RESTful API服务，数据库采用MySQL 8.0存储数据。前后端通过HTTP JSON进行数据交互，遵循统一响应格式规范。

### 3.2 模块划分理由

后端采用经典三层架构：Controller层负责接口路由与参数校验，Service层处理业务逻辑，Mapper层与数据库交互。该划分遵循高内聚低耦合原则，各层职责明确，便于维护与扩展。前端按功能划分为pages（页面）、components（组件）、utils（工具）三个目录，页面按模块归类到base、study、stat、account子目录，结构清晰。

### 3.3 安全设计

用户密码采用MD5加密后传输与存储，前端`Md5Util.ets`负责加密，后端数据库存储32位密文。登录成功后返回用户ID与Token，存储于Preferences持久化轻量级存储。接口层面通过`GlobalExceptionHandler`统一捕获异常并返回结构化错误信息。

### 3.4 可扩展与可维护考虑

后端配置文件`application.yml`集中管理数据库连接与应用参数。集成Knife4j提供可视化接口文档，便于测试与前后端联调。MyBatis-Plus配置了分页插件与自动填充处理器，减少样板代码。前端`Constants.ets`统一管理API地址与配置项，支持Mock模式切换。


## 4 关键技术点

### 4.1 前端亮点

- **ArkUI声明式UI**：使用`@Component`装饰器定义组件，通过`@State`实现响应式状态管理，`build()`方法描述界面结构，代码简洁易维护。详见[LoginPage.ets](WordReciteHM/entry/src/main/ets/pages/base/LoginPage.ets)。

- **Tabs导航与页面状态保持**：[MainPage.ets](WordReciteHM/entry/src/main/ets/pages/MainPage.ets)使用`Tabs`组件实现底部导航栏，四个TabContent分别对应记单词、拼写、统计、个人中心四个功能模块，Tab切换时保持各页面状态。

- **HttpUtil封装**：统一封装HTTP请求逻辑，支持GET/POST方法，自动处理响应解析与错误提示，支持Mock模式便于离线测试。详见[HttpUtil.ets](WordReciteHM/entry/src/main/ets/utils/HttpUtil.ets)。

### 4.2 后端亮点

- **MyBatis-Plus分页与自动填充**：[MybatisPlusConfig.java](WordReciteBackend/src/main/java/com/wordrecite/config/MybatisPlusConfig.java)配置`MybatisPlusInterceptor`实现分页查询，`MetaObjectHandler`自动填充`createTime`与`updateTime`字段，减少手动赋值代码。

- **LambdaQueryWrapper条件查询**：[WordServiceImpl.java](WordReciteBackend/src/main/java/com/wordrecite/service/impl/WordServiceImpl.java)使用LambdaQueryWrapper实现类型安全的条件拼接，避免硬编码字符串列名，提升代码可维护性。

- **全局异常处理**：[GlobalExceptionHandler.java](WordReciteBackend/src/main/java/com/wordrecite/config/GlobalExceptionHandler.java)捕获各类异常并统一返回`{code, msg, data}`格式响应，提升接口健壮性。

### 4.3 数据库亮点

- **联合索引优化**：`t_study_record`表建立`idx_user_word(user_id, word_id)`联合索引，加速用户单词关联查询；`idx_completed(user_id, is_completed)`索引优化待学习单词筛选。详见[create_table.sql](WordReciteBackend/src/main/sql/create_table.sql)。

- **外键约束与级联删除**：通过`FOREIGN KEY`约束保证数据完整性，用户注销时自动删除关联学习记录。

### 4.4 部署亮点

- **Knife4j接口文档集成**：启动后访问`http://localhost:8080/doc.html`即可查看可视化API文档，支持在线调试与文档导出，详见[Knife4jConfig.java](WordReciteBackend/src/main/java/com/wordrecite/config/Knife4jConfig.java)。

- **Maven一键构建**：`mvn clean package`生成可执行JAR包，`java -jar`即可启动服务，部署简单快捷。


## 5 总结与展望

本项目已完成鸿蒙单词背诵助手的核心功能开发，包括用户认证、单词学习、状态记录与统计分析四大模块。前端采用HarmonyOS原生技术栈实现流畅的移动端交互体验，后端基于Spring Boot + MyBatis-Plus构建稳定可靠的API服务。

项目遗留问题包括：未实现单词发音功能、未支持词书选择与学习计划定制、缺少学习数据云端同步能力。未来可考虑集成语音合成（TTS）实现单词发音、增加云端词库与用户数据多设备同步功能，以提升产品的完整性与用户体验。
