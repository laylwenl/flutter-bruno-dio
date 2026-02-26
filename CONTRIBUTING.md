# 贡献指南

感谢你考虑为 Cloud Coding Archiving 做出贡献！

## 如何贡献

### 报告 Bug

如果你发现了 Bug，请创建一个 Issue 并包含以下信息：

- Bug 的详细描述
- 复现步骤
- 预期行为
- 实际行为
- 截图（如果适用）
- 环境信息（Flutter 版本、操作系统等）

### 提出新功能

如果你有新功能的想法：

1. 先创建一个 Issue 讨论这个功能
2. 等待维护者的反馈
3. 如果获得批准，可以开始实现

### 提交代码

1. Fork 本仓库
2. 创建你的特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交你的更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建一个 Pull Request

### 代码规范

- 遵循 Dart 官方代码风格
- 运行 `flutter analyze` 确保没有警告
- 运行 `flutter format .` 格式化代码
- 为新功能添加适当的注释
- 保持代码简洁和可读

### Commit 规范

使用语义化的 commit 信息：

- `feat:` 新功能
- `fix:` Bug 修复
- `docs:` 文档更新
- `style:` 代码格式调整
- `refactor:` 代码重构
- `test:` 测试相关
- `chore:` 构建/工具相关

示例：
```
feat: 添加用户个人中心页面
fix: 修复登录页面的输入验证问题
docs: 更新 README 中的安装说明
```

## 开发流程

1. 克隆仓库
   ```bash
   git clone https://github.com/yourusername/cloud_coding_archiving.git
   cd cloud_coding_archiving
   ```

2. 安装依赖
   ```bash
   flutter pub get
   ```

3. 运行项目
   ```bash
   flutter run
   ```

4. 进行开发

5. 测试你的更改
   ```bash
   flutter analyze
   flutter test
   ```

6. 提交 Pull Request

## 问题和讨论

如果你有任何问题或想法，欢迎：

- 创建 Issue
- 参与现有的讨论
- 联系维护者

感谢你的贡献！🎉
