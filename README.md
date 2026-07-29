# 🗜️ MacUnzip-Lite <a name="readme-top"></a>

[![GitHub stars](https://img.shields.io/github/stars/smkzw/MacUnzip-Lite.svg)](https://github.com/smkzw/MacUnzip-Lite/stargazers)
[![GitHub license](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-macOS_26+-lightgray.svg)](#)
[![Swift](https://img.shields.io/badge/Swift-6.2-orange.svg)](#)

<p align="center">
  <strong>免费开源的 macOS 解压工具 · 原生 Swift · 隐私优先 · 社区驱动</strong><br>
  <em>支持 ZIP/7z/RAR/TAR/DMG/ISO 格式</em>
</p>

---

## 🌟 为什么选择 MacUnzip-Lite？

macOS 上的大多数解压工具都存在以下问题：
- ❌ **Electron 封装应用**占用 400MB+ RAM
- ❌ **陈旧 GUI**包裹命令行二进制文件且无安全审查
- ❌ **订阅制服务**每月收费基础功能

**MacUnzip-Lite 完全不同。** 完全用原生 Swift 6.2 构建，提供：
- ⚡ **秒速解压** — 零等待，零臃肿
- 🔒 **安全第一设计** — 路径穿越防护、符号链接拒绝、资源预算限制
- 💰 **真正免费** — 解压功能永久免费

---

## 🎯 包含的功能

### 支持的解压格式

| 格式 | 读取 | 写入 | 加密 |
|--------|------|-------|---------|
| ZIP | ✅ | ❌ | ❌ |
| 7z | ✅ | ❌ | ❌ |
| RAR | ✅ | ❌ | ❌ |
| TAR.GZ | ✅ | ❌ | ❌ |
| TAR.XZ | ✅ | ❌ | ❌ |
| DMG | ✅ | ❌ | ❌ |
| ISO | ✅ | ❌ | ❌ |

### 额外功能

- **密码保护压缩包** — 支持加密 ZIP 和 7z 文件
- **媒体预览** — 在应用内查看图片、视频、PDF 和代码
- **嵌套压缩包浏览** — 多层压缩直达
- **零追踪记录** — 我们不会收集任何数据，仅此而已

---

## 🆕 专业版有什么用？

需要**创建**压缩包、加密文件或获取 Finder 集成？

**MacUnzip Pro** 一次性付费 **$9.99** 解锁：

- 📦 创建 ZIP/7z/RAR/TAR 压缩包
- 🔐 AES-256 加密支持  
- 🖱️ Finder 右键扩展菜单
- ⚡ QuickLook 插件即时预览

👉 **立即升级**: [https://gerymk.qd.je/](https://gerymk.qd.je/)

---

## 🛠️ 安装

### 方案 A：从源码构建（推荐开发者）

```bash
git clone https://github.com/smkzw/MacUnzip-Lite.git
cd MacUnzip-Lite
open MacUnzipLite.xcodeproj
```

在 Xcode 26+:
1. 选择 scheme `MacUnzipLite`
2. 选择你的 Mac 为目标
3. 按下 ⌘R 构建运行

### 方案 B：下载预编译版本（即将推出）

我们正在准备签名的二进制包。请关注公告。

---

## 🔒 安全架构

与其他通用压缩包工具不同，MacUnzip-Lite 将每个压缩包视为潜在恶意威胁：

| 防护层 | 机制 |
|--------------|-----------|
| **路径穿越防护** | 拒绝 `..`、绝对路径、控制字符 |
| **符号链接攻击保护** | 全量预扫描；发现符号链接立即中止 |
| **资源预算限制** | 限制展开体积、条目数、目录深度 |
| **原子写入** | 写临时文件 → fsync → 重命名；失败自动清理 |
| **进程隔离** | 外部工具通过显式 argv 数组调用 |

这正是我们提供**免费解压**的原因——先建立信任，再推广高级功能。

---

## 🤝 贡献

欢迎社区贡献！以下是您可以参与的方式：

### 🐛 Bug 报告
使用 GitHub Issues 报告问题。请包含：
- 复现步骤
- 预期 vs 实际行为
- macOS 版本和 MacUnzip-Lite 版本

### 💡 功能建议
使用 GitHub Discussions 提交新功能想法。投票高的增加优先级。

### 🧑‍💻 代码贡献
详见 [CONTRIBUTING.md](CONTRIBUTING.md) 开发设置说明。

---

## 📸 界面预览

**立即构建本地版本以查看真实 UI！** 我们在积极收集首批用户的屏幕截图用于发布。

---

## 🙏 致谢与认可

- **基础架构**: 受 The Unarchiver 和 Keka 启发
- **压缩库**: minizip, libarchive, 7-zip
- **设计灵感**: Apple Human Interface Guidelines
- **贡献者**: 详见 [GitHub Contributors](https://github.com/smkzw/MacUnzip-Lite/graphs/contributors)

---

## 📄 授权协议

本项目根据 **[MIT 授权协议](LICENSE)** 发布。

您可自由：
- 个人或商业用途
- 修改并重新分发
- 销售修改版本（建议署名但不强制）

详见完整授权文本。

---

## 💝 支持本项目

MacUnzip-Lite **永久免费**,但 Pro 版本资助开发。如果您喜欢使用 Lite 版：

1. ⭐ **Star 此仓库** — 增加可见度
2. 🔄 **分享给朋友** — 口碑营销帮助大
3. 📦 **考虑 Pro 升级** — 解锁创建功能
4. 🎁 **捐赠** — (TBD — Crypto/Venmo 链接即将上线)

感谢您对开源软件的支持！

---

<div align="center">

**为 macOS 社区 ❤️ 打造**

⚡ 原生性能 · 🛡️ 安全优先 · 💯 开源免费

[下载最新版本](https://github.com/smkzw/MacUnzip-Lite/releases/latest) | [升级到 Pro](https://gerymk.qd.je/)

</div>
