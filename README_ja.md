<p align="center">
  <img src="Assets/logo-v2.png" width="128" height="128" alt="MacUnzip Logo">
</p>

<h1 align="center">MacUnzip Lite</h1>

<p align="center">
  <strong>無料・オープンソースの macOS アーカイブ解凍ツール · ネイティブ Swift · プライバシー第一</strong><br>
  <em>ZIP / TAR / GZ — 高速・安全・テレメトリゼロ</em>
</p>

<p align="center">
  <a href="https://github.com/smkzw/MacUnzip-Lite/releases/latest"><img src="https://img.shields.io/badge/ダウンロード-最新版-blue?style=for-the-badge" alt="ダウンロード"></a>
  &nbsp;
  <a href="https://gerymk.qd.je/en.html"><img src="https://img.shields.io/badge/Proにアップグレード-$1.99-8B5CF6?style=for-the-badge" alt="Proにアップグレード"></a>
</p>

<p align="center">
  <img src="https://img.shields.io/github/stars/smkzw/MacUnzip-Lite?style=social" alt="Stars">
  <img src="https://img.shields.io/badge/license-MIT-green" alt="MIT License">
  <img src="https://img.shields.io/badge/platform-macOS_26+-lightgray" alt="Platform">
  <img src="https://img.shields.io/badge/chip-Apple_Silicon-orange" alt="Apple Silicon">
</p>

<p align="center">
  <a href="README.md">English</a> | <a href="README_zh.md">中文</a> | <a href="README_ja.md">日本語</a> | <a href="README_ko.md">한국어</a>
</p>

---

## なぜ MacUnzip Lite？

macOS のアーカイブツールのほとんどは、Electron ラッパー（400MB+ RAM）、未検証の CLI バイナリを包む古い GUI、または基本解凍に月額課金するサブスクリプション罠です。

**MacUnzip Lite は違います。** 純正ネイティブ Swift 6.2、Apple Silicon 専用：

- **瞬時解凍** — 待ち時間ゼロ、メモリ約 30MB
- **セキュリティ強化** — パストラバーサル防御、シンボリックリンク拒否、リソースバジェット
- **完全に無料** — 解凍は永久無料、トライアルなし、 nag 画面なし
- **テレメトリゼロ** — 分析なし、ネットワーク通信なし、クラッシュレポートなし

---

## 対応フォーマット（Lite）

| フォーマット | 解凍 | 作成 | 暗号化 |
|-------------|------|------|--------|
| ZIP | 対応 | — | — |
| TAR | 対応 | — | — |
| GZ | 対応 | — | — |

> **40+ フォーマット**（RAR、7z、DMG、ISO 含む）が必要？[Pro にアップグレード](https://gerymk.qd.je/en.html) $1.99 一括払い。

---

## Pro スクリーンショット

MacUnzip **Pro** はフル機能の商用版です。アップグレード後の体験：

### ウェルカム画面

<p align="center">
  <img src="Assets/screenshots/welcome.png" width="700" alt="MacUnzip Pro ウェルカム画面">
</p>

### アーカイブブラウザ + メディアプレビュー（ダークモード）

<p align="center">
  <img src="Assets/screenshots/media_dark.png" width="700" alt="MacUnzip Pro アーカイブブラウザ - ダークモード">
</p>

### アーカイブ作成（6 フォーマット + AES-256 暗号化）

<p align="center">
  <img src="Assets/screenshots/creation.png" width="700" alt="MacUnzip Pro アーカイブ作成">
</p>

---

## Lite vs Pro

| 機能 | Lite（無料） | Pro（$1.99） |
|------|:-----------:|:-----------:|
| ZIP/TAR/GZ 解凍 | 対応 | 対応 |
| 40+ フォーマット（RAR、7z、DMG、ISO...） | — | 対応 |
| アーカイブ作成 | — | 対応（6 形式） |
| AES-256 暗号化 | — | 対応 |
| アプリ内メディアプレビュー | — | 対応（動画/PDF/コード） |
| ネストされたアーカイブ閲覧 | — | 対応 |
| Finder 右クリック統合 | — | 対応 |
| QuickLook プラグイン | — | 対応 |
| クラッシュリカバリ | — | 対応 |
| CJK ファイル名自動検出 | — | 対応 |
| セキュリティ強化（8 層） | 対応 | 対応 |
| オフラインライセンス（Ed25519） | 対象外 | 対応 |
| テレメトリ | ゼロ | ゼロ |
| 価格 | **無料** | **$1.99 一括** |

<p align="center">
  <a href="https://gerymk.qd.je/en.html">
    <img src="https://img.shields.io/badge/Proを入手-$1.99（80%OFF）-8B5CF6?style=for-the-badge&logo=apple" alt="MacUnzip Pro を入手">
  </a>
</p>

> **$1.99** 一括払い（ローンチプロモ、通常 $9.99）。永久ライセンス。Mac 1 台。サブスクリプションなし。Ed25519 オフライン認証。

---

## セキュリティ設計

すべてのアーカイブを潜在的に敵対的として扱います。Lite は Pro と同じセキュリティコアを共有：

| 防御層 | メカニズム |
|--------|-----------|
| パストラバーサル | `..`、絶対パス、制御文字を拒否 |
| シンボリックリンク攻撃 | 全事前スキャン；symlink 検出で即中止 |
| リソースボム | 圧縮比・展開サイズ・エントリ数・ディレクトリ深度のバジェット |
| アトミック書き込み | 一時ファイル → fsync → リネーム；失敗時自動クリーンアップ |
| プロセス分離 | 外部ツールは明示的 argv 配列で呼び出し（シェル注入不可） |

---

## インストール

### ソースからビルド

```bash
git clone https://github.com/smkzw/MacUnzip-Lite.git
cd MacUnzip-Lite
open MacUnzipLite.xcodeproj
```

**要件:** macOS 26+、Apple Silicon（M1 以降）、Xcode 26+

Xcode で：scheme `MacUnzipLite` を選択 → Mac をターゲット → **Cmd+R**。

---

## コントリビューション

- **バグ報告** → [GitHub Issues](https://github.com/smkzw/MacUnzip-Lite/issues)
- **機能提案** → [GitHub Discussions](https://github.com/smkzw/MacUnzip-Lite/discussions)
- **コード** → [CONTRIBUTING.md](CONTRIBUTING.md)

---

## ライセンス

**[MIT License](LICENSE)** — 商用・個人を問わず自由に使用・修改・再配布可能。

---

## プロジェクトを支援

1. **スターを付ける** — 可視性が大きな助けに
2. **友達に共有** — 口コミが最も価値がある
3. **Pro にアップグレード** — 40+ フォーマット、作成、暗号化、プレビューを解放

<p align="center">
  <a href="https://gerymk.qd.je/en.html"><strong>MacUnzip Pro にアップグレード — $1.99</strong></a>
</p>

---

<p align="center">
  <sub>macOS コミュニティのために心を込めて。ネイティブ性能。セキュリティ第一。オープンソース。</sub><br>
  <sub>© 2026 MacUnzip · <a href="https://gerymk.qd.je/en.html">公式サイト</a> · <a href="https://github.com/smkzw/MacUnzip-Lite">GitHub</a></sub>
</p>
