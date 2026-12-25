> [!WARNING]
> **This repository is archived and superseded by [smkzw/Mac-Unzip](https://github.com/smkzw/Mac-Unzip).**
> MacUnzip (Mac 解霸) is now 100% free and open-source under the MIT license (v2.0+ with full archive browsing, preview, extraction, creation, AES-256 encryption, Finder & QuickLook extensions). Please use **[smkzw/Mac-Unzip](https://github.com/smkzw/Mac-Unzip)** instead.

---

<p align="center">
  <img src="Assets/logo-v2.png" width="128" height="128" alt="MacUnzip Logo">
</p>

<h1 align="center">MacUnzip Lite</h1>

<p align="center">
  <strong>Free & open-source macOS archive extractor. Native Swift. Privacy-first.</strong><br>
  <em>ZIP / TAR / GZ — fast, safe, zero telemetry.</em>
</p>

<p align="center">
  <a href="https://github.com/smkzw/MacUnzip-Lite/releases/latest"><img src="https://img.shields.io/badge/Download-Latest_Release-blue?style=for-the-badge" alt="Download"></a>
  &nbsp;
  <a href="https://gerymk.qd.je/en.html"><img src="https://img.shields.io/badge/Upgrade_to_Pro-$1.99-8B5CF6?style=for-the-badge" alt="Upgrade to Pro"></a>
</p>

<p align="center">
  <img src="https://img.shields.io/github/stars/smkzw/MacUnzip-Lite?style=social" alt="Stars">
  <img src="https://img.shields.io/badge/license-MIT-green" alt="MIT License">
  <img src="https://img.shields.io/badge/platform-macOS_26+-lightgray" alt="Platform">
  <img src="https://img.shields.io/badge/chip-Apple_Silicon-orange" alt="Apple Silicon">
  <img src="https://img.shields.io/badge/Swift-6.2-red" alt="Swift 6.2">
</p>

<p align="center">
  <a href="README.md">English</a> | <a href="README_zh.md">中文</a> | <a href="README_ja.md">日本語</a> | <a href="README_ko.md">한국어</a>
</p>

---

## Why MacUnzip Lite?

Most macOS archive tools are either bloated Electron wrappers (400 MB+ RAM), outdated GUIs around unverified CLI binaries, or subscription traps charging monthly for basic extraction.

**MacUnzip Lite is different.** Pure native Swift 6.2, built for Apple Silicon:

- **Instant extraction** — zero wait, zero bloat, ~30 MB memory
- **Security-hardened** — path traversal protection, symlink rejection, resource budgets
- **Truly free** — extraction is free forever, no trial, no nag screens
- **Zero telemetry** — no analytics, no network calls, no crash reporting. Period.

---

## Supported Formats (Lite)

| Format | Extract | Create | Encrypt |
|--------|---------|--------|---------|
| ZIP | Yes | — | — |
| TAR | Yes | — | — |
| GZ | Yes | — | — |

> Need **40+ formats** including RAR, 7z, DMG, ISO? [Upgrade to Pro](https://gerymk.qd.je/en.html) for $1.99 one-time.

---

## Pro Interface Preview

MacUnzip **Pro** is the full-featured commercial version. Here's what you get when you upgrade:

### Archive Browser (Dark Mode)

<p align="center">
  <img src="Assets/screenshots/pro-browser-dark.svg" width="700" alt="MacUnzip Pro Archive Browser - Dark Mode">
</p>

### Archive Browser (Light Mode)

<p align="center">
  <img src="Assets/screenshots/pro-browser-light.svg" width="700" alt="MacUnzip Pro Archive Browser - Light Mode">
</p>

---

## Lite vs Pro

| Feature | Lite (Free) | Pro ($1.99) |
|---------|:-----------:|:-----------:|
| Extract ZIP/TAR/GZ | Yes | Yes |
| 40+ formats (RAR, 7z, DMG, ISO...) | — | Yes |
| Create archives | — | Yes (6 formats) |
| AES-256 encryption | — | Yes |
| In-app media preview | — | Yes (video/PDF/code) |
| Nested archive browsing | — | Yes |
| Finder right-click integration | — | Yes |
| QuickLook plugin | — | Yes |
| Crash recovery (journal) | — | Yes |
| CJK filename auto-detect | — | Yes |
| Security hardening (8 layers) | Yes | Yes |
| Offline license (Ed25519) | N/A | Yes |
| Telemetry | Zero | Zero |
| Price | **Free** | **$1.99 once** |

<p align="center">
  <a href="https://gerymk.qd.je/en.html">
    <img src="https://img.shields.io/badge/Get_Pro_Now-$1.99_(80%25_off)-8B5CF6?style=for-the-badge&logo=apple" alt="Get MacUnzip Pro">
  </a>
</p>

> **$1.99** one-time (launch promo, normally $9.99). Lifetime license. One Mac. No subscription. No upsell. Offline Ed25519 verification — zero phone-home.

---

## Security Architecture

Every archive is treated as potentially hostile. Lite shares the same security core as Pro:

| Defense Layer | Mechanism |
|---------------|-----------|
| Path traversal | Rejects `..`, absolute paths, control characters |
| Symlink attacks | Full pre-scan; any symlink aborts extraction |
| Resource bombs | Budgets: compression ratio, expanded size, entry count, depth |
| Atomic writes | Temp file → fsync → rename; auto-cleanup on failure |
| Process isolation | External tools via explicit argv arrays (no shell injection) |

---

## Installation

### Build from Source

```bash
git clone https://github.com/smkzw/MacUnzip-Lite.git
cd MacUnzip-Lite
open MacUnzipLite.xcodeproj
```

**Requirements:** macOS 26+, Apple Silicon (M1 or later), Xcode 26+

In Xcode: select scheme `MacUnzipLite` → target your Mac → press **Cmd+R**.

### Download Pre-built (Coming Soon)

Signed binary releases are being prepared. Watch [Releases](https://github.com/smkzw/MacUnzip-Lite/releases) for updates.

---

## Contributing

We welcome community contributions!

- **Bug reports** → [GitHub Issues](https://github.com/smkzw/MacUnzip-Lite/issues) (include repro steps, macOS version)
- **Feature ideas** → [GitHub Discussions](https://github.com/smkzw/MacUnzip-Lite/discussions)
- **Code** → See [CONTRIBUTING.md](CONTRIBUTING.md) for dev setup

---

## License

This project is licensed under the **[MIT License](LICENSE)**.

You are free to use, modify, and redistribute — commercially or personally.

---

## Support This Project

MacUnzip Lite is free forever. Pro funds development. If Lite helps you:

1. **Star this repo** — visibility helps enormously
2. **Share with friends** — word of mouth matters
3. **Upgrade to Pro** — unlock 40+ formats, creation, encryption, preview

<p align="center">
  <a href="https://gerymk.qd.je/en.html"><strong>Upgrade to MacUnzip Pro — $1.99</strong></a>
</p>

---

<p align="center">
  <sub>Built with care for the macOS community. Native performance. Security-first. Open source.</sub><br>
  <sub>© 2026 MacUnzip · <a href="https://gerymk.qd.je/">Official Website</a> · <a href="https://github.com/smkzw/MacUnzip-Lite">GitHub</a></sub>
</p>
