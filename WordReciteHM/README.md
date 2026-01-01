# WordMemoHM

鸿蒙单词背诵助手（无音频版），基于 HarmonyOS 5.1（API 12）+ Stage 模型 + ArkTS 开发。

## 目录结构

- `entry/src/main/ets/pages/base`: 基础页面（启动、登录、注册）
- `entry/src/main/ets/pages/study`: 学习页面（背诵、默写）
- `entry/src/main/ets/pages/stat`: 统计页面（首页、列表）
- `entry/src/main/ets/pages/account`: 账户页面（个人中心、改密）
- `entry/src/main/ets/components`: 公共组件
- `entry/src/main/ets/utils`: 工具类
- `entry/src/main/ets/model`: 数据模型

## 运行步骤

1. 使用 DevEco Studio 5.0 Beta2 或更高版本打开项目。
2. 确保已安装 HarmonyOS 5.1 (API 12) SDK。
3. 执行 `hvigor sync` 确保依赖同步（包括 `@ohos/charts`）。
4. 连接模拟器或真机运行。

## 核心组件与工具

- **CommonButton**: 统一风格按钮
- **WordCard**: 单词展示卡片
- **ChartPie**: 饼状图组件（基于 @ohos/charts）
- **HttpUtil**: 网络请求封装（支持 Mock）
- **PreferencesUtil**: 本地存储工具
- **Md5Util**: 密码加密工具
