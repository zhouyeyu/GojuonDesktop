# Gojuon Desktop

A small native macOS desktop tile app for learning the Japanese gojūon table. It stays on your desktop, shows kana with romaji, and lets you quickly switch between hiragana, katakana, and custom per-tile practice.

![Gojuon Desktop screenshot](test.png)

## Features

- Native macOS app built with SwiftUI and AppKit.
- Gojūon tile board with hiragana, katakana, and romaji.
- Global modes: Hiragana, Katakana, and Custom.
- Click an individual tile to toggle that tile between hiragana and katakana.
- Romaji is always visible for quick reference.
- Desktop pin mode and always-on-top mode.
- Native macOS glass-style background.
- Resizable window with proportional layout.
- Lightweight accessory-style app.

## Requirements

- macOS 13.0 Ventura or later.
- Swift 5.9 or later for building from source.

## Install from a Release

Download the latest `.dmg` from GitHub Releases, open it, and drag `GojuonDesktop.app` to your Applications folder.

The local release package is ad-hoc signed and not notarized. If macOS blocks the app the first time you open it, use Finder to right-click the app and choose **Open**, or allow it from **System Settings → Privacy & Security**.

## Build from Source

```bash
swift build
swift test
./build.sh
open build/GojuonDesktop.app
```

## Create a DMG Release Package

```bash
./release.sh 1.0.0
```

This creates:

```text
dist/GojuonDesktop-1.0.0.dmg
dist/GojuonDesktop-1.0.0.dmg.sha256
```

## Project Structure

```text
Sources/GojuonDesktop/      App source code
Tests/GojuonDesktopTests/   XCTest coverage for kana data
build.sh                    Builds a local .app bundle
release.sh                  Builds a local DMG release package
Info.plist                  macOS app bundle metadata
```

## Development

Run the test suite before preparing a release:

```bash
swift test
```

Build the app bundle locally:

```bash
./build.sh
```

## License

Gojuon Desktop is released under the MIT License. See [LICENSE](LICENSE).

---

# Gojuon Desktop（日语五十音桌面磁贴）

一个原生 macOS 桌面五十音磁贴 App。它可以贴在桌面上，显示假名和罗马音，并支持快速切换平假名、片假名和自定义单格练习。

![Gojuon Desktop 示例图](test.png)

## 功能

- 使用 SwiftUI 和 AppKit 构建的原生 macOS App。
- 五十音磁贴表，包含平假名、片假名和罗马音。
- 全局模式：平假名、片假名、自定义。
- 点击单个磁贴可在平假名和片假名之间切换。
- 罗马音始终显示，方便快速对照。
- 支持贴在桌面和始终置顶两种模式。
- 原生 macOS 玻璃质感背景。
- 可调整窗口大小，并保持内容比例。
- 轻量工具型 App。

## 系统要求

- macOS 13.0 Ventura 或更高版本。
- 如果从源码构建，需要 Swift 5.9 或更高版本。

## 从 Release 安装

从 GitHub Releases 下载最新的 `.dmg`，打开后将 `GojuonDesktop.app` 拖到 Applications 文件夹即可。

当前本地 release 包使用 ad-hoc 签名，未做 Apple 公证。如果 macOS 首次阻止打开，可以在 Finder 中右键 App 选择 **打开**，或到 **系统设置 → 隐私与安全性** 中允许打开。

## 从源码构建

```bash
swift build
swift test
./build.sh
open build/GojuonDesktop.app
```

## 创建 DMG Release 包

```bash
./release.sh 1.0.0
```

会生成：

```text
dist/GojuonDesktop-1.0.0.dmg
dist/GojuonDesktop-1.0.0.dmg.sha256
```

## 项目结构

```text
Sources/GojuonDesktop/      App 源码
Tests/GojuonDesktopTests/   五十音数据的 XCTest 测试
build.sh                    构建本地 .app 包
release.sh                  构建本地 DMG release 包
Info.plist                  macOS App bundle 元数据
```

## 开发

发布前运行测试：

```bash
swift test
```

本地构建 App：

```bash
./build.sh
```

## License

Gojuon Desktop 使用 MIT License 开源。详见 [LICENSE](LICENSE)。
