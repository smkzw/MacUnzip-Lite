# 贡献指南

感谢您对 MacUnzip-Lite 的兴趣！本文档提供贡献指南和说明。

## 🌟 如何贡献

- 🐛 **报告 Bug** — 帮助我们改进
- 💡 **提出建议** — 分享新功能想法
- 🧑‍💻 **提交代码** — 修复 Bug 或添加功能
- 📚 **改进文档** — 让项目更易懂

## 🐛 报告 Bug

在创建报告前：
1. **检查现有 issues** — 可能已有人报告
2. **复现问题** — 确保不是本地配置问题
3. **收集信息**:
   - macOS 版本
   - MacUnzip-Lite 版本
   - 导致问题的压缩包格式
   - 复现步骤

请在报告中包含所有相关信息。好的 Bug 报告能加快修复速度。

## 💡 功能建议

功能建议应该：
1. 清晰描述需求
2. 解释为什么这个功能有用
3. 提供示例
4. 考虑对现有工作流的影响

对于大型想法，先在 GitHub Discussions 中开放讨论收集反馈。

## 🧑‍💻 开发指南

### 前置条件

- macOS 26+ (Sonoma 或更高版本)
- Xcode 26+ (App Store 可获取)
- Swift 6.2+
- Git

### 开始上手

1. Fork 仓库
2. Clone fork:
   ```bash
   git clone https://github.com/YOUR_USERNAME/MacUnzip-Lite.git
   cd MacUnzip-Lite
   ```
3. 创建分支:
   ```bash
   git checkout -b feature/amazing-feature
   ```
4. 在 Xcode 中构建
5. 修改代码
6. 充分测试
7. Commit 推送:
   ```bash
   git commit -m "feat: add amazing feature"
   git push origin feature/amazing-feature
   ```
8. 打开 Pull Request

### 代码规范

- 遵循项目中已有的代码约定
- 注释非显而易见的逻辑
- 保持函数专注简洁
- 优先清晰度而非巧妙性

### Pull Request 流程

1. 必要时更新文档
2. 为新功能添加测试用例
3. 确保 CI 通过
4. 保持 PR 小而聚焦
5. 及时响应 review 反馈

## 🎯 急需帮助的方向

- 不同 macOS 版本的测试
- 边缘情况的测试用例补充
- 错误消息改进
- UI 字符串本地化
- 编写教程和指南

## 📞 联系方式

如有问题或讨论：

- **GitHub Discussions**: [Link to discussions]
- **Issue Tracker**: [Link to issues]

感谢您为 MacUnzip-Lite 贡献力量！
