<p align="center"><a href="README.md">English</a> · 简体中文</p>

<h1 align="center">FuyaoRime</h1>

<p align="center">
  每日自动同步发布的 Rime 输入法配置，整合雾凇拼音、万象语言模型与常用扩展词库。
</p>

<p align="center">
  <a href="https://github.com/skyrocketingHong/FuyaoRime/actions/workflows/sync.yml"><img src="https://img.shields.io/github/actions/workflow/status/skyrocketingHong/FuyaoRime/sync.yml?branch=main&label=Sync" alt="Sync workflow status"></a>
  <a href="https://github.com/skyrocketingHong/FuyaoRime/releases/latest"><img src="https://img.shields.io/github/v/release/skyrocketingHong/FuyaoRime?label=Release" alt="Latest release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0-blue" alt="GPL-3.0"></a>
</p>

FuyaoRime 是一套开箱即用的 Rime 输入法配置包，基于[雾凇拼音](https://github.com/iDvel/rime-ice)，由 GitHub Actions 每日自动拉取上游词库与语言模型并打包发布。支持 macOS（鼠须管）、Windows（小狼毫）、Linux（fcitx5-rime、ibus-rime）、Android（小企鹅输入法）和 iOS（元书）。

## 特性

- **完整方案与扩展词库**：保留全拼（Fuyao Rime）、七种双拼、九键（默认关闭）和英文输入；全拼内置万象语言模型，并补充维基百科、维基文库、维基词典、萌娘百科、中国地名、中文人名、成语俗语、古诗词、流行新词与网络用语等词库。
- **直接拆字与细节优化**：全拼下直接输入部件拼音就能找出“骉”“驫”等生僻字（例如输入 `mamama` 或 `ma'ma'ma`），附带声调注音且不打断前排正常候选，原有 `uU` 反查入口也一并保留；英文方案支持三字母小写匹配（如输入 `ios` 匹配 `iOS`）；标点统一按全角规则处理。
- **多端配色与键盘皮肤**：macOS、Windows 和 Linux fcitx5 内置薄荷绿、柑橘黄两套皮肤，均支持浅色与深色模式；iOS 元书提供独立的 FuyaoKey 键盘皮肤。
- **每日同步与跨平台更新**：同步工作流计划每天北京时间 05:00 运行并发布新包（实际发布时间视 GitHub Actions 调度而定），同时提供 macOS、Windows、Linux、Android 更新脚本以及 iOS 元书快捷指令。

## 快速开始

1. 安装对应平台的 Rime 客户端。
2. 前往 [GitHub Releases](https://github.com/skyrocketingHong/FuyaoRime/releases/latest) 下载最新配置包：
   - 首次安装、隔了多个版本更新，或不确定本机版本时，下载全量包 `fuyaorime-YYYYMMDD.zip`。
   - 仅从上一个相邻版本升级时，可下载增量包（文件名中 `from` 后标注了适用的旧版本）。
3. 将配置覆盖到客户端配置目录并重新部署。

详细操作请参阅配套文档：

- 各平台配置目录、手动部署、旧版个人词库迁移、自动更新脚本、定时任务与本地构建：[部署指南](DEPLOYMENT.md)
- iOS 元书更新快捷指令的导入与运行：[iOS 使用说明](updater/IOS.md)
- 桌面端与元书的字体回退顺序及下载来源：[字体清单](FONTS.md)

## 元书键盘皮肤

**FuyaoKey（扶摇键盘）**是面向 iOS 元书输入法的独立键盘皮肤，由扶摇skyrocketing制作，不打包在 Rime 配置包中，需在 [GitHub Releases](https://github.com/skyrocketingHong/FuyaoRime/releases/latest) 单独下载 `fuyaokey-v2.cskin` 或 `fuyaokey-v1.cskin` 导入。相比 v1，v2 在展开候选栏后支持按单字、表情和首笔筛选，并能根据输入框状态自动控制回车键。导入步骤见[部署指南](DEPLOYMENT.md#元书键盘皮肤)。

<p align="center">
  <img src="skins/hamster/demo.png" alt="FuyaoKey 元书键盘皮肤预览" width="440">
</p>

## 仓库结构

| 路径 | 说明 |
| --- | --- |
| `overlay/` | 自定义配置补丁，包含方案清单、标点与全拼配置、拆字 Lua 扩展、英文补丁及桌面皮肤 |
| `skins/hamster/` | 元书 FuyaoKey 键盘皮肤源码（v1 YAML、v2 Jsonnet）与预览图 |
| `updater/` | macOS、Windows、Linux、Android 更新脚本，以及 iOS 快捷指令与词库迁移脚本 |
| `scripts/` | 词库拉取与自建、配置合并打包、增量包与发布说明生成脚本 |
| `.github/workflows/` | 每日自动同步与发布工作流 |

## 来源与许可

本仓库及配置包基于以下上游项目与公开语料构建：

- [雾凇拼音](https://github.com/iDvel/rime-ice)（Dvel 及其贡献者维护）：基础输入方案与核心词库
- [部件拆字](https://github.com/mirtlecn/rime-radical-pinyin)：拆字词库与带调注音
- [万象拼音](https://github.com/amzxyz/rime_wanxiang) · [万象语言模型](https://github.com/amzxyz/rime-wanxiang-data)：中文语法与语言模型
- [fcitx5-pinyin-zhwiki](https://github.com/felixonmars/fcitx5-pinyin-zhwiki) · [Wikimedia Dumps](https://dumps.wikimedia.org/)：维基百科、维基文库、维基词典及网络用语词库
- [萌娘百科词库](https://github.com/outloudvi/mw2fcitx)：萌娘百科扩展词库
- [搜狗词库](https://pinyin.sogou.com) · [深蓝词库转换](https://github.com/studyzy/imewlconverter)：地名、流行新词、成语俗语、古诗词词库及词库转换
- [中文姓名语料](https://github.com/wainshine/Chinese-Names-Corpus) · [pypinyin](https://github.com/mozillazg/pypinyin)：中文人名词库语料与拼音标注
- [元书 v1 文档](https://ihsiao.com/apps/hamster/v3/docs/guides/skins/v1/structure/) · [元书 v2 文档](https://ihsiao.com/apps/hamster/v3/docs/guides/skins/v2/overview/)：FuyaoKey 皮肤格式文档

项目遵循 [GPL-3.0](LICENSE) 开源许可。本仓库以个人自用为主，不接受功能定制请求；如遇到可复现的同步失败或配置错误，欢迎反馈。

## AI 辅助开发

本项目在开发过程中使用生成式 AI 协助编码。

[![Vibe PR](https://raw.githubusercontent.com/fenxer/llm-things/main/stickers/vibe-pr.svg)](https://github.com/fenxer/llm-things/blob/main/stickers/vibe-pr.svg)
