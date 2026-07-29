<p align="center">
  <img src="Assets/logo-v2.png" width="128" height="128" alt="MacUnzip Logo">
</p>

<h1 align="center">MacUnzip Lite</h1>

<p align="center">
  <strong>무료 오픈소스 macOS 압축 해제 도구 · 네이티브 Swift · 프라이버시 우선</strong><br>
  <em>ZIP / TAR / GZ — 빠르고, 안전하고, 텔레메트리 제로</em>
</p>

<p align="center">
  <a href="https://github.com/smkzw/MacUnzip-Lite/releases/latest"><img src="https://img.shields.io/badge/다운로드-최신_릴리스-blue?style=for-the-badge" alt="다운로드"></a>
  &nbsp;
  <a href="https://gerymk.qd.je/en.html"><img src="https://img.shields.io/badge/Pro_업그레이드-$1.99-8B5CF6?style=for-the-badge" alt="Pro 업그레이드"></a>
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

## 왜 MacUnzip Lite?

macOS의 대부분의 압축 도구는 다음 문제를 가지고 있습니다:
- Electron 래퍼 (400MB+ RAM 사용)
- 검증되지 않은 CLI 바이너리를 감싼 구식 GUI
- 기본 압축 해제에 월정액을 부과하는 구독 함정

**MacUnzip Lite는 다릅니다.** 순수 네이티브 Swift 6.2, Apple Silicon 전용:

- **즉시 해제** — 대기 시간 제로, 메모리 약 30MB
- **보안 강화** — 경로 순회 방지, 심볼릭 링크 거부, 리소스 버짓
- **완전 무료** — 압축 해제는 영원히 무료, 체험판 없음, nag 화면 없음
- **텔레메트리 제로** — 분석 없음, 네트워크 호출 없음, 충돌 보고 없음

---

## 지원 형식 (Lite)

| 형식 | 해제 | 생성 | 암호화 |
|------|------|------|--------|
| ZIP | 지원 | — | — |
| TAR | 지원 | — | — |
| GZ | 지원 | — | — |

> **40+ 형식**(RAR, 7z, DMG, ISO 포함)이 필요하신가요? [Pro 업그레이드](https://gerymk.qd.je/en.html) $1.99 일회성 결제.

---

## Pro 스크린샷

MacUnzip **Pro**는 전체 기능의 상용 버전입니다. 업그레이드 후 경험:

### 웰컴 화면

<p align="center">
  <img src="Assets/screenshots/welcome.png" width="700" alt="MacUnzip Pro 웰컴 화면">
</p>

### 아카이브 브라우저 + 미디어 미리보기 (다크 모드)

<p align="center">
  <img src="Assets/screenshots/media_dark.png" width="700" alt="MacUnzip Pro 아카이브 브라우저 - 다크 모드">
</p>

### 아카이브 생성 (6가지 형식 + AES-256 암호화)

<p align="center">
  <img src="Assets/screenshots/creation.png" width="700" alt="MacUnzip Pro 아카이브 생성">
</p>

---

## Lite vs Pro

| 기능 | Lite (무료) | Pro ($1.99) |
|------|:-----------:|:-----------:|
| ZIP/TAR/GZ 해제 | 지원 | 지원 |
| 40+ 형식 (RAR, 7z, DMG, ISO...) | — | 지원 |
| 아카이브 생성 | — | 지원 (6가지 형식) |
| AES-256 암호화 | — | 지원 |
| 앱 내 미디어 미리보기 | — | 지원 (동영상/PDF/코드) |
| 중첩 아카이브 탐색 | — | 지원 |
| Finder 우클릭 통합 | — | 지원 |
| QuickLook 플러그인 | — | 지원 |
| 충돌 복구 (저널) | — | 지원 |
| CJK 파일명 자동 감지 | — | 지원 |
| 보안 강화 (8단계) | 지원 | 지원 |
| 오프라인 라이선스 (Ed25519) | 해당 없음 | 지원 |
| 텔레메트리 | 제로 | 제로 |
| 가격 | **무료** | **$1.99 일회** |

<p align="center">
  <a href="https://gerymk.qd.je/en.html">
    <img src="https://img.shields.io/badge/Pro_구매-$1.99_(80%_할인)-8B5CF6?style=for-the-badge&logo=apple" alt="MacUnzip Pro 구매">
  </a>
</p>

> **$1.99** 일회성 결제 (출시 프로모, 정가 $9.99). 평생 라이선스. Mac 1대. 구독 없음. Ed25519 오프라인 인증.

---

## 보안 설계

모든 아카이브를 잠재적으로 적대적으로 취급합니다. Lite는 Pro와 동일한 보안 코어를 공유:

| 방어 층 | 메커니즘 |
|---------|-----------|
| 경로 순회 | `..`, 절대 경로, 제어 문자 거부 |
| 심볼릭 링크 공격 | 전체 사전 스캔; symlink 발견 시 즉시 중단 |
| 리소스 폭탄 | 압축비,展開 크기, 항목 수, 디렉토리 깊이 버짓 |
| 원자적 쓰기 | 임시 파일 → fsync → 이름 변경; 실패 시 자동 정리 |
| 프로세스 격리 | 외부 도구는 명시적 argv 배열로 호출 (셸 주입 불가) |

---

## 설치

### 소스에서 빌드

```bash
git clone https://github.com/smkzw/MacUnzip-Lite.git
cd MacUnzip-Lite
open MacUnzipLite.xcodeproj
```

**요구 사항:** macOS 26+, Apple Silicon (M1 이상), Xcode 26+

Xcode에서: scheme `MacUnzipLite` 선택 → Mac 대상 → **Cmd+R**.

---

## 기여

- **버그 보고** → [GitHub Issues](https://github.com/smkzw/MacUnzip-Lite/issues)
- **기능 제안** → [GitHub Discussions](https://github.com/smkzw/MacUnzip-Lite/discussions)
- **코드** → [CONTRIBUTING.md](CONTRIBUTING.md)

---

## 라이선스

**[MIT License](LICENSE)** — 상업적/개인적 사용, 수정, 재배포 자유.

---

## 프로젝트 지원

1. **스타 누르기** — 가시성에 큰 도움
2. **친구에게 공유** — 입소문이 가장 가치 있음
3. **Pro 업그레이드** — 40+ 형식, 생성, 암호화, 미리보기 잠금 해제

<p align="center">
  <a href="https://gerymk.qd.je/en.html"><strong>MacUnzip Pro 업그레이드 — $1.99</strong></a>
</p>

---

<p align="center">
  <sub>macOS 커뮤니티를 위해 정성을 담아. 네이티브 성능. 보안 우선. 오픈소스.</sub><br>
  <sub>© 2026 MacUnzip · <a href="https://gerymk.qd.je/en.html">공식 웹사이트</a> · <a href="https://github.com/smkzw/MacUnzip-Lite">GitHub</a></sub>
</p>
