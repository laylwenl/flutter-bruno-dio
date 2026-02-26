# Cloud Coding Archiving

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.42.0-blue.svg" alt="Flutter">
  <img src="https://img.shields.io/badge/GetX-4.7.3-purple.svg" alt="GetX">
  <img src="https://img.shields.io/badge/Dio-5.9.1-orange.svg" alt="Dio">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
</p>

<p align="center">
  一个开箱即用的 Flutter 项目模板<br>
  集成 GetX + Dio + Bruno UI，采用 MVVM 架构
</p>

---

## ✨ 特性

- 🎯 **GetX 状态管理** - 轻量级、高性能的状态管理方案
- 🌐 **Dio 网络封装** - 自动解析 API 响应，直接获取 data
- 🎨 **Bruno UI 组件** - 企业级 UI 组件库，开箱即用
- 📱 **屏幕适配** - ScreenUtil 适配各种屏幕尺寸
- 🔐 **Token 管理** - 自动添加 Token 到请求头
- 🎭 **主题切换** - 支持亮色/暗色主题
- 🏗️ **MVVM 架构** - 清晰的分层设计
- 📦 **完整示例** - 登录页面和首页展示

## 📸 预览

<table>
  <tr>
    <td><img src="screenshots/login.png" alt="登录页面" width="300"/></td>
    <td><img src="screenshots/home.png" alt="首页" width="300"/></td>
  </tr>
  <tr>
    <td align="center">登录页面</td>
    <td align="center">首页</td>
  </tr>
</table>

## 🚀 快速开始

```bash
# 安装依赖
flutter pub get

# 运行项目
flutter run

# 指定设备运行
flutter run -d chrome        # Chrome 浏览器
flutter run -d macos         # macOS 桌面
```

## 项目结构

```
lib/
├── app/
│   ├── core/                    # 核心功能层
│   │   ├── config/              # 环境配置
│   │   ├── constants/           # 常量定义
│   │   ├── network/             # 网络层（Dio + 拦截器）
│   │   ├── theme/               # 主题配置
│   │   └── utils/               # 工具类
│   ├── data/                    # 数据层
│   │   ├── models/              # 数据模型
│   │   ├── providers/           # API 提供者
│   │   └── repositories/        # 数据仓库
│   ├── modules/                 # 功能模块
│   │   ├── home/                # 首页模块
│   │   └── login/               # 登录模块
│   └── routes/                  # 路由配置
└── main.dart                    # 应用入口
```

## API 使用说明

### API 返回格式

```json
{
  "code": 0,
  "msg": "",
  "data": {
    "total": 100,
    "list": [...]
  }
}
```

### Token 配置

```dart
// Token 格式: authorization: Bearer xxx
final prefs = await SharedPreferences.getInstance();
await prefs.setString('access_token', 'your_token_here');
```

Token 会自动添加到所有请求的 Header 中。

### 使用示例

#### 1. 获取分页列表

```dart
import 'package:cloud_coding_archiving/app/data/repositories/cylinder_repository.dart';

final repository = CylinderRepository();

// 直接获取 PageData，无需手动解析
final pageData = await repository.getCylinderList(
  page: 1,
  pageSize: 20,
);

print('总数: ${pageData.total}');
print('列表: ${pageData.list}');
```

#### 2. 获取单个对象

```dart
final cylinder = await repository.getCylinderDetail(id);
print('名称: ${cylinder.regulationName}');
```

#### 3. 创建数据

```dart
final data = {
  'barcode': '123456',
  'regulationName': '测试气瓶',
};

final newCylinder = await repository.createCylinder(data);
```

#### 4. 错误处理

```dart
try {
  final data = await repository.getData();
} on ApiException catch (e) {
  // API 业务错误（code != 0）
  Get.snackbar('错误', e.message);
} catch (e) {
  // 其他错误
  Get.snackbar('错误', '请求失败: $e');
}
```

## GetX 常用命令

```bash
# 创建新页面
get create page:profile

# 创建控制器
get create controller:settings on home

# 创建视图
get create view:detail on home
```

## 常用代码片段

### 状态管理

```dart
// 定义响应式变量
final count = 0.obs;
final isLoading = false.obs;

// 更新状态
count.value++;

// 视图中使用
Obx(() => Text('${controller.count.value}'))
```

### 路由导航

```dart
// 跳转到新页面
Get.toNamed('/home');

// 替换当前页面
Get.offNamed('/login');

// 清空路由栈
Get.offAllNamed('/home');

// 返回上一页
Get.back();
```

### Bruno UI 组件

```dart
// 大按钮
BrnBigMainButton(
  title: '确定',
  onTap: () {},
)

// 输入框
BrnTextInputFormItem(
  title: '用户名',
  hint: '请输入用户名',
  controller: controller,
)

// 导航栏
BrnAppBar(
  title: '标题',
)
```

## 环境配置

在 `lib/app/core/config/env_config.dart` 中配置不同环境的 API 地址：

```dart
static String get baseUrl {
  switch (ENV) {
    case 'prod':
      return 'https://api.production.com';
    case 'staging':
      return 'https://api.staging.com';
    default:
      return 'http://127.0.0.1:48080/admin-api';
  }
}
```

运行时指定环境：

```bash
flutter run --dart-define=ENV=prod
```

## 开发规范

- **命名规范**
  - 文件：`snake_case.dart`
  - 类：`PascalCase`
  - 变量：`camelCase`
  - 常量：`UPPER_CASE`
  - 控制器：`XxxController`
  - 视图：`XxxView`
  - 模型：`XxxModel`

- **架构模式**
  - MVVM (Model-View-ViewModel)
  - View → Controller → Repository → Provider → DioClient

- **代码质量**
  ```bash
  flutter analyze      # 代码分析
  flutter format .     # 代码格式化
  flutter test         # 运行测试
  ```

## 核心特性

✅ GetX 状态管理  
✅ Dio 网络请求封装（自动解析到 data 层级）  
✅ 请求/响应拦截器  
✅ Token 自动管理  
✅ 统一错误处理  
✅ Bruno UI 组件集成  
✅ 屏幕适配  
✅ 主题切换支持  
✅ 路由管理  
✅ 依赖注入  

## 常见问题

### 1. 依赖冲突

```bash
flutter clean
flutter pub get
```

### 2. GetX 找不到控制器

确保已在 Binding 中注入：

```dart
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
  }
}
```

### 3. 热重载失败

```bash
r  # 热重载
R  # 热重启
```

## 学习资源

- [Flutter 官方文档](https://flutter.dev)
- [GetX 官方文档](https://pub.dev/packages/get)
- [Dio 官方文档](https://pub.dev/packages/dio)
- [Bruno UI 文档](https://bruno.ke.com)

## 🤝 贡献

欢迎贡献！请查看 [贡献指南](CONTRIBUTING.md)。

### 贡献者

感谢所有为这个项目做出贡献的人！

## 📄 许可证

本项目采用 [MIT](LICENSE) 许可证。

## 🌟 Star History

如果这个项目对你有帮助，请给它一个 ⭐️！

## 📮 联系方式

- 提交 Issue: [GitHub Issues](https://github.com/yourusername/cloud_coding_archiving/issues)
- 邮箱: your.email@example.com

## 🙏 致谢

- [Flutter](https://flutter.dev) - 优秀的跨平台框架
- [GetX](https://pub.dev/packages/get) - 强大的状态管理
- [Dio](https://pub.dev/packages/dio) - 好用的网络库
- [Bruno](https://bruno.ke.com) - 精美的 UI 组件库

---

<p align="center">
  Made with ❤️ by Cloud Coding Archiving Team
</p>
