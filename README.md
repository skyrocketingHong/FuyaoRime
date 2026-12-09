<h1 align="center">FuyaoRime</h1>

<p align="center">
  每日自动同步发布的 Rime 配置，整合万象语言模型与扩展词库
</p>

<p align="center">
  <a href="https://github.com/skyrocketingHong/FuyaoRime/actions/workflows/sync.yml"><img src="https://img.shields.io/github/actions/workflow/status/skyrocketingHong/FuyaoRime/sync.yml?branch=main&label=Sync" alt="Sync workflow status"></a>
  <a href="https://github.com/skyrocketingHong/FuyaoRime/releases/latest"><img src="https://img.shields.io/github/v/release/skyrocketingHong/FuyaoRime?label=Release" alt="Latest release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0-blue" alt="GPL-3.0"></a>
</p>

Fuyao Rime 基于 [雾凇拼音](https://github.com/iDvel/rime-ice)，适用于 macOS 鼠须管、Windows 小狼毫、Linux Rime、Android 小企鹅输入法和 iOS 元书。

- 保留全拼、七种双拼、九键、部件拆字和英文方案。全拼整合万象语言模型、扩展词库及带调注音的拆字混输。
- macOS、Windows 和 Linux fcitx5 提供薄荷绿、柑橘黄皮肤，支持浅色和深色。元书提供 FuyaoKey v1 和 v2 键盘皮肤。
- 提供四平台更新脚本及元书更新快捷指令。

## 安装与更新

安装对应的 Rime 客户端，在 [GitHub Releases](https://github.com/skyrocketingHong/FuyaoRime/releases/latest) 下载配置包。首次安装或跨版本更新使用 `fuyaorime-YYYYMMDD.zip`。增量包只适用于文件名中 `from` 之后指定的版本。

配置目录、手动部署、自动更新与定时任务见[部署指南](DEPLOYMENT.md)。元书快捷指令的生成和导入见 [iOS 使用说明](updater/IOS.md)。

### 升级与个人词库迁移

全拼、九键和七种双拼共用 `fuyao_rime.userdb`。从旧版恢复词条与词频时，按[迁移步骤](DEPLOYMENT.md#升级与个人词库迁移)转换个人快照。

## 元书键盘皮肤

**FuyaoKey（扶摇键盘）**由扶摇skyrocketing制作。两版使用同一张浅色键盘预览。下载 `fuyaokey-v1.cskin` 或 `fuyaokey-v2.cskin`，在元书内导入。[GitHub Releases](https://github.com/skyrocketingHong/FuyaoRime/releases/latest) · [皮肤导入步骤](DEPLOYMENT.md#元书键盘皮肤)

v2 支持展开候选后按单字、表情和首笔筛选，并根据输入框状态禁用回车键。

<img src="skins/hamster/demo.png" alt="FuyaoKey 元书键盘皮肤预览" width="440">

## 输入方案与自定义

全拼方案 ID 为 `fuyao_rime`。输入 `mamama` 或 `ma'ma'ma` 可用部件拼音找出骉、驫等字，原有 `uUmamama` 反查也可使用。普通候选前三项优先，其后最多插入两个完整拆字候选。双拼沿用各自的拼写规则，英文方案支持输入 `ios` 匹配 `iOS`。

- 九键默认关闭。方案清单与标点设置见 [default.custom.yaml](overlay/default.custom.yaml)。
- 全拼模型、模糊音和拆字设置见 [fuyao_rime.custom.yaml](overlay/fuyao_rime.custom.yaml)。添加额外词库时，将 `.dict.yaml` 放入 `custom_dicts/` 并在 [fuyao_rime.custom.dict.yaml](overlay/fuyao_rime.custom.dict.yaml) 的 `import_tables` 引用。
- 桌面皮肤设置见[鼠须管](overlay/squirrel.custom.yaml)、[小狼毫](overlay/weasel.custom.yaml)和 [fcitx5](overlay/fcitx5-themes)。各客户端的字体顺序和元书设置见[字体清单](FONTS.md)。

## 同步与构建

[同步工作流](.github/workflows/sync.yml)每日计划在北京时间 05:00 运行，实际时间取决于 GitHub Actions 调度。手动触发时可通过 `revision` 发布同日修订版，并通过 `release_note` 填写主要变化。[本地构建配置与皮肤](DEPLOYMENT.md#本地构建)

## 来源与许可

配置包遵循 [GPL-3.0](LICENSE)。项目以个人使用为主，仅接受可复现的同步失败或配置错误报告。

- 基础配置和词库由 Dvel 及其贡献者维护。[雾凇拼音](https://github.com/iDvel/rime-ice)
- 拆字词库与带调注音。[部件拆字](https://github.com/mirtlecn/rime-radical-pinyin)
- [万象拼音](https://github.com/amzxyz/rime_wanxiang)、[万象语言模型](https://github.com/amzxyz/rime-wanxiang-data)。
- 维基系词库。[fcitx5-pinyin-zhwiki](https://github.com/felixonmars/fcitx5-pinyin-zhwiki) · [Wikimedia Dumps](https://dumps.wikimedia.org/)
- [萌娘百科词库](https://github.com/outloudvi/mw2fcitx)。
- [搜狗词库](https://pinyin.sogou.com)、[深蓝词库转换](https://github.com/studyzy/imewlconverter)。
- [中文姓名语料](https://github.com/wainshine/Chinese-Names-Corpus)、[pypinyin](https://github.com/mozillazg/pypinyin)。
- FuyaoKey 的皮肤格式。[元书 v1 文档](https://ihsiao.com/apps/hamster/v3/docs/guides/skins/v1/structure/) · [元书 v2 文档](https://ihsiao.com/apps/hamster/v3/docs/guides/skins/v2/overview/)

## AI 辅助开发

本项目在开发过程中使用生成式 AI 协助编码。

[![Vibe PR](https://raw.githubusercontent.com/fenxer/llm-things/main/stickers/vibe-pr.svg)](https://github.com/fenxer/llm-things/blob/main/stickers/vibe-pr.svg)
