<p align="center">English · <a href="README_ZH.md">简体中文</a></p>

<h1 align="center">FuyaoRime</h1>

<p align="center">
  Daily-synced Rime input configuration combining rime-ice, the Wanxiang language model, and extended dictionaries.
</p>

<p align="center">
  <a href="https://github.com/skyrocketingHong/FuyaoRime/actions/workflows/sync.yml"><img src="https://img.shields.io/github/actions/workflow/status/skyrocketingHong/FuyaoRime/sync.yml?branch=main&label=Sync" alt="Sync workflow status"></a>
  <a href="https://github.com/skyrocketingHong/FuyaoRime/releases/latest"><img src="https://img.shields.io/github/v/release/skyrocketingHong/FuyaoRime?label=Release" alt="Latest release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0-blue" alt="GPL-3.0"></a>
</p>

FuyaoRime is a ready-to-use Rime configuration built on [rime-ice](https://github.com/iDvel/rime-ice). GitHub Actions pulls upstream dictionaries and the language model every day and publishes installable archives to Releases. It works across macOS (Squirrel), Windows (Weasel), Linux (fcitx5-rime and ibus-rime), Android (fcitx5-android), and iOS (Hamster).

## Features

- **Full schema set and extended dictionaries**: Keeps full Pinyin (Fuyao Rime), seven Shuangpin layouts, T9 (disabled by default), and English input. Full Pinyin pairs the Wanxiang language model with extra dictionaries covering Wikipedia, Wikisource, Wiktionary, Moegirlpedia, Chinese place names, personal names, idioms, classical poetry, trending terms, and web slang.
- **Prefix-free radical lookup and typing tweaks**: Type component Pinyin directly in full Pinyin to find rare characters with tone-marked readings (for example, `mamama` or `ma'ma'ma` for "骉" and "驫") without pushing regular top candidates out of the way, while keeping the `uU` reverse lookup prefix. The English schema also supports lowercase three-letter matching (such as `ios` for `iOS`), and punctuation follows full-width rules consistently.
- **Cross-platform themes and skins**: Includes Mint Green (薄荷绿) and Citrus Yellow (柑橘黄) themes in light and dark modes for macOS, Windows, and Linux fcitx5, plus standalone FuyaoKey keyboard skins for iOS Hamster.
- **Daily sync and update tools**: The sync workflow is scheduled daily at 05:00 CST (UTC+8), with actual release times depending on GitHub Actions scheduling. Update scripts for macOS, Windows, Linux, and Android, along with an iOS Hamster Shortcut, are provided for routine updates.

## Quick Start

1. Install a Rime client for your platform.
2. Download the latest archive from [GitHub Releases](https://github.com/skyrocketingHong/FuyaoRime/releases/latest):
   - Use the full package (`fuyaorime-YYYYMMDD.zip`) for first-time setup, multi-version jumps, or when your local version is unknown.
   - Use an incremental diff package only when upgrading from the exact base version listed after `from` in the filename.
3. Copy the files into your Rime user directory and redeploy.

See the companion guides (in Chinese) for step-by-step instructions:

- Platform paths, manual setup, user dictionary migration, updater scripts, scheduled updates, and local builds: [Deployment Guide](DEPLOYMENT.md)
- Importing and running the iOS Hamster update Shortcut: [iOS Guide](updater/IOS.md)
- Desktop and Hamster font fallback order and download sources: [Font List](FONTS.md)

## Hamster Keyboard Skin

**FuyaoKey** is a standalone keyboard skin for iOS Hamster created by 扶摇skyrocketing. It is distributed separately from the Rime configuration archives: download `fuyaokey-v2.cskin` or `fuyaokey-v1.cskin` from [GitHub Releases](https://github.com/skyrocketingHong/FuyaoRime/releases/latest) and import it in Hamster. Compared with v1, v2 adds expanded-candidate filtering by single character, emoji, or first stroke, and adapts the return key to the current input field state. For import steps, see the [Deployment Guide](DEPLOYMENT.md#元书键盘皮肤).

<p align="center">
  <img src="skins/hamster/demo.png" alt="FuyaoKey Hamster keyboard skin preview" width="440">
</p>

## Project Structure

| Path | Description |
| --- | --- |
| `overlay/` | Custom patches for schema list, punctuation, full Pinyin model and radical Lua filter, English schema, and desktop themes |
| `skins/hamster/` | FuyaoKey Hamster skin sources (v1 YAML, v2 Jsonnet) and preview image |
| `updater/` | Update scripts for macOS, Windows, Linux, and Android, plus the iOS Shortcut builder and user-dictionary migration script |
| `scripts/` | Dictionary sync and build scripts, package assembly, diff packaging, and release-note generation |
| `.github/workflows/` | Daily sync and release workflow |

## Sources and License

This configuration is assembled from the following upstream projects and public corpora:

- [rime-ice](https://github.com/iDvel/rime-ice) (maintained by Dvel and contributors): base input schemas and core dictionaries
- [rime-radical-pinyin](https://github.com/mirtlecn/rime-radical-pinyin): radical lookup dictionary and tone-marked readings
- [rime_wanxiang](https://github.com/amzxyz/rime_wanxiang) · [rime-wanxiang-data](https://github.com/amzxyz/rime-wanxiang-data): Chinese grammar and language model
- [fcitx5-pinyin-zhwiki](https://github.com/felixonmars/fcitx5-pinyin-zhwiki) · [Wikimedia Dumps](https://dumps.wikimedia.org/): Wikipedia, Wikisource, Wiktionary, and web-slang dictionaries
- [mw2fcitx](https://github.com/outloudvi/mw2fcitx): Moegirlpedia dictionary
- [Sogou Dictionaries](https://pinyin.sogou.com) · [imewlconverter](https://github.com/studyzy/imewlconverter): place names, trending terms, idioms, classical poetry, and dictionary conversion
- [Chinese-Names-Corpus](https://github.com/wainshine/Chinese-Names-Corpus) · [pypinyin](https://github.com/mozillazg/pypinyin): Chinese name corpus and Pinyin annotation
- [Hamster v1 Docs](https://ihsiao.com/apps/hamster/v3/docs/guides/skins/v1/structure/) · [Hamster v2 Docs](https://ihsiao.com/apps/hamster/v3/docs/guides/skins/v2/overview/): FuyaoKey skin format specifications

Licensed under [GPL-3.0](LICENSE). This repository is maintained primarily for personal use and does not accept feature or customization requests; reproducible sync failures and configuration bug reports are welcome.

## AI-Assisted Development

This project was developed with assistance from generative AI.

[![Vibe PR](https://raw.githubusercontent.com/fenxer/llm-things/main/stickers/vibe-pr.svg)](https://github.com/fenxer/llm-things/blob/main/stickers/vibe-pr.svg)
