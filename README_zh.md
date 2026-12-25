> [!WARNING]
> **本仓库已归档，已被主仓库 [smkzw/Mac-Unzip](https://github.com/smkzw/Mac-Unzip) 全面取代。**
> Mac 解霸（MacUnzip）现已基于 MIT 协议全面免费开源（v2.0+ 包含完整浏览、预览、解压、创建、AES-256 加密及 Finder/QuickLook 扩展，无任何付费墙）。请前往 **[smkzw/Mac-Unzip](https://github.com/smkzw/Mac-Unzip)** 获取最新版本。

---

<p align="center">
  <img src="Assets/logo-v2.png" width="128" height="128" alt="MacUnzip Logo">
</p>

<h1 align="center">MacUnzip Lite</h1>

<p align="center">
  <strong>免费开源的 macOS 解压工具 · 原生 Swift · 隐私第一</strong><br>
  <em>ZIP / TAR / GZ — 极速、安全、零追踪</em>
</p>

<p align="center">
  <a href="https://github.com/smkzw/MacUnzip-Lite/releases/latest"><img src="https://img.shields.io/badge/下载-最新版本-blue?style=for-the-badge" alt="下载"></a>
  &nbsp;
  <a href="https://gerymk.qd.je/"><img src="https://img.shields.io/badge/升级_Pro-¥9.99-8B5CF6?style=for-the-badge" alt="升级 Pro"></a>
</p>

<p align="center">
  <img src="https://img.shields.io/github/stars/smkzw/MacUnzip-Lite?style=social" alt="Stars">
  <img src="https://img.shields.io/badge/协议-MIT-green" alt="MIT 协议">
  <img src="https://img.shields.io/badge/平台-macOS_26+-lightgray" alt="平台">
  <img src="https://img.shields.io/badge/芯片-Apple_Silicon-orange" alt="Apple Silicon">
  <img src="https://img.shields.io/badge/Swift-6.2-red" alt="Swift 6.2">
</p>

<p align="center">
  <a href="README.md">English</a> | <a href="README_zh.md">中文</a> | <a href="README_ja.md">日本語</a> | <a href="README_ko.md">한국어</a>
</p>

---

## 为什么选择 MacUnzip Lite？

macOS 上的大多数解压工具都存在以下问题：
- Electron 封装应用占用 400MB+ 内存
- 陈旧 GUI 包裹未审查的命令行二进制文件
- 订阅制服务每月收费基础解压功能

**MacUnzip Lite 完全不同。** 纯原生 Swift 6.2，专为 Apple Silicon 打造：

- **秒速解压** — 零等待、零臃肿、内存占用约 30MB
- **安全加固** — 路径穿越防护、符号链接拒绝、资源预算限制
- **真正免费** — 解压功能永久免费，无试用、无弹窗骚扰
- **零遥测** — 无分析、无网络请求、无崩溃上报。没有就是没有。

---

## 支持的格式（Lite 版）

| 格式 | 解压 | 创建 | 加密 |
|------|------|------|------|
| ZIP | 支持 | — | — |
| TAR | 支持 | — | — |
| GZ | 支持 | — | — |

> 需要 **40+ 种格式**（含 RAR、7z、DMG、ISO）？[升级 Pro](https://gerymk.qd.je/)，一次性 ¥9.99。

---

## Pro 版界面预览

MacUnzip **Pro** 是功能完整的商业版本。以下是升级后你将获得的体验：

### 压缩包浏览器（深色模式）

<p align="center">
  <img src="Assets/screenshots/pro-browser-dark.svg" width="700" alt="MacUnzip Pro 压缩包浏览器 - 深色模式">
</p>

### 压缩包浏览器（浅色模式）

<p align="center">
  <img src="Assets/screenshots/pro-browser-light.svg" width="700" alt="MacUnzip Pro 压缩包浏览器 - 浅色模式">
</p>

---

## Lite 与 Pro 对比

| 功能 | Lite（免费） | Pro（¥9.99） |
|------|:----------:|:----------:|
| 解压 ZIP/TAR/GZ | 支持 | 支持 |
| 40+ 格式（RAR、7z、DMG、ISO...） | — | 支持 |
| 创建压缩包 | — | 支持（6 种格式） |
| AES-256 加密 | — | 支持 |
| 应用内媒体预览 | — | 支持（视频/PDF/代码） |
| 嵌套压缩包浏览 | — | 支持 |
| Finder 右键菜单集成 | — | 支持 |
| QuickLook 插件 | — | 支持 |
| 崩溃恢复（日志式） | — | 支持 |
| CJK 文件名自动检测 | — | 支持 |
| 安全加固（8 层防护） | 支持 | 支持 |
| 离线许可证（Ed25519） | 不适用 | 支持 |
| 遥测/数据收集 | 零 | 零 |
| 价格 | **免费** | **¥9.99 买断** |

<p align="center">
  <a href="https://gerymk.qd.je/">
    <img src="https://img.shields.io/badge/立即获取_Pro-¥9.99（限时特惠）-8B5CF6?style=for-the-badge&logo=apple" alt="获取 MacUnzip Pro">
  </a>
</p>

> **¥9.99** 一次性买断（促销价，原价 ¥79）。终身许可。一台 Mac。无订阅。无追加销售。Ed25519 离线验证 — 绝不联网。

---

## 安全架构

每个压缩包都被视为潜在恶意文件。Lite 版与 Pro 版共享相同的安全核心：

| 防护层 | 机制 |
|--------|------|
| 路径穿越防护 | 拒绝 `..`、绝对路径、控制字符 |
| 符号链接攻击 | 全量预扫描；发现符号链接立即中止 |
| 资源炸弹防护 | 四维预算：压缩比、展开体积、条目数、目录深度 |
| 原子写入 | 临时文件 → fsync → 重命名；失败自动清理 |
| 进程隔离 | 外部工具通过显式 argv 数组调用（杜绝 Shell 注入） |

---

## 安装

### 从源码构建

```bash
git clone https://github.com/smkzw/MacUnzip-Lite.git
cd MacUnzip-Lite
open MacUnzipLite.xcodeproj
```

**系统要求：** macOS 26+、Apple Silicon（M1 或更新）、Xcode 26+

在 Xcode 中：选择 scheme `MacUnzipLite` → 选择你的 Mac → 按 **Cmd+R** 运行。

### 下载预编译版本（即将推出）

签名二进制包正在准备中。请关注 [Releases](https://github.com/smkzw/MacUnzip-Lite/releases) 页面。

---

## 参与贡献

欢迎社区贡献！

- **Bug 报告** → [GitHub Issues](https://github.com/smkzw/MacUnzip-Lite/issues)（请附复现步骤、macOS 版本）
- **功能建议** → [GitHub Discussions](https://github.com/smkzw/MacUnzip-Lite/discussions)
- **代码贡献** → 详见 [CONTRIBUTING.md](CONTRIBUTING.md)

---

## 授权协议

本项目根据 **[MIT 授权协议](LICENSE)** 发布。

您可自由使用、修改、重新分发 — 无论商业还是个人用途。

---

## 支持本项目

MacUnzip Lite 永久免费。Pro 版本资助开发。如果 Lite 帮助了你：

1. **Star 此仓库** — 增加可见度，帮助巨大
2. **分享给朋友** — 口碑传播最有价值
3. **升级 Pro** — 解锁 40+ 格式、创建、加密、预览

<p align="center">
  <a href="https://gerymk.qd.je/"><strong>升级 MacUnzip Pro — ¥9.99 买断</strong></a>
</p>

---

<p align="center">
  <sub>为 macOS 社区用心打造。原生性能。安全优先。开源免费。</sub><br>
  <sub>© 2026 MacUnzip · <a href="https://gerymk.qd.je/">官方网站</a> · <a href="https://github.com/smkzw/MacUnzip-Lite">GitHub</a></sub>
</p>
