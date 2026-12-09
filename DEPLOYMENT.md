# FuyaoRime 部署指南

[手动安装](#手动安装) · [个人词库迁移](#升级与个人词库迁移) · [自动更新](#自动更新) · [元书键盘皮肤](#元书键盘皮肤) · [本地构建](#本地构建)

## 手动安装

安装对应平台的 Rime 客户端，从 [Releases](https://github.com/skyrocketingHong/FuyaoRime/releases/latest) 下载配置包。

| 文件 | 用途 |
| --- | --- |
| `fuyaorime-YYYYMMDD.zip` | 首次安装、跨版更新或无法确认本地版本时使用 |
| `fuyaorime-YYYYMMDD-diff-from-YYYYMMDD.zip` | 仅用于从 `from` 后的版本更新到目标版本 |

同日修订带 `-vN` 后缀，例如标签 `v20261010-v2` 对应全量包 `fuyaorime-20261010-v2.zip`。

1. 备份现有配置。使用增量包时，先核对 `INCREMENTAL-README.txt` 中的本地基线和目标版本。
2. 解压并将包内配置覆盖到下表目录。使用增量包时，按说明中的删除清单移除旧配置文件。
3. 从输入法菜单重新部署。Android 可使用[更新脚本](#android-小企鹅输入法)，元书可使用[更新快捷指令](updater/IOS.md)。

| 平台 | 默认配置目录 |
| --- | --- |
| macOS | `~/Library/Rime/` |
| Windows | `%APPDATA%\Rime\` |
| Linux | `${XDG_CONFIG_HOME:-$HOME/.config}/rime/`，GNOME 的 ibus-rime 使用 `${XDG_CONFIG_HOME:-$HOME/.config}/ibus/rime/` |
| Android | `/storage/emulated/0/Android/data/org.fcitx.fcitx5.android/files/data/rime/` |
| iOS | “我的 iPhone → 元书（Hamster3）→ RimeUserData”下当前使用的本地方案目录 |

手动覆盖配置后删除 `fuyaorime-version.txt`，让更新脚本下次使用全量包重建版本基线。

## 升级与个人词库迁移

全拼、九键和七种双拼共用 `fuyao_rime.userdb`。恢复旧词条和词频时，先转换旧版快照。已有 `fuyao_rime.userdb.txt` 快照可直接恢复。

1. 在 Rime 客户端同步用户资料，将旧版 `.userdb.txt` 快照复制到电脑上的备份目录。
2. 用 Python 3 运行下方命令。脚本会在备份旁新建目录，生成 `fuyao_rime.userdb.txt` 并输出路径。[下载迁移脚本](https://raw.githubusercontent.com/skyrocketingHong/FuyaoRime/main/updater/migrate_user_dict.py)
3. 更新配置并重新部署，切换到“Fuyao Rime”输入一次。通过客户端恢复转换后的快照，或把快照放到同步目录下的一个新子目录，再执行用户资料同步。保留旧库和旧快照，以便回滚。

```bash
python3 migrate_user_dict.py "/path/to/backup.userdb.txt"
```

如自定义过方案列表，将全拼的方案 ID 设为 `fuyao_rime`。个人补丁可合并到 `fuyao_rime.custom.yaml`，基础词库引用使用 `fuyao_rime`。

## 自动更新

脚本优先使用与本地版本匹配的增量包；无有效标记、跨版或增量包不可用时下载全量包。已是最新版本时跳过，本地版本较新时不降级。

桌面更新脚本保留 `installation.yaml`、`userdb` 和所有 `*.userdb`，全量更新时覆盖同名配置。写入失败后，下次运行会使用全量包。

下载有进度和阶段提示。版本查询直连 GitHub，无需 Token。脚本不在配置包中，升级脚本需重新执行下载命令。

### macOS

使用系统自带的 Bash、`curl` 和 `unzip`。

```bash
mkdir -p "$HOME/bin" "$HOME/Library/Logs"
curl -fL -o "$HOME/bin/fuyaorime-update-macos.sh" \
  https://raw.githubusercontent.com/skyrocketingHong/FuyaoRime/main/updater/fuyaorime-update-macos.sh
bash "$HOME/bin/fuyaorime-update-macos.sh"
```

### Linux

需要 Bash、`curl` 和 `unzip`。脚本会尝试重启 fcitx5 或 ibus；定时任务中无法自动部署时，手动重新部署一次。

检测到 fcitx5 时，脚本将薄荷绿、柑橘黄主题装到 `${XDG_DATA_HOME:-$HOME/.local/share}/fcitx5/themes/`。新建 `classicui.conf` 时默认使用柑橘黄并启用暗色主题切换，已有第三方主题时保留用户选择。ibus-rime 的候选窗跟随系统主题。

```bash
mkdir -p "$HOME/bin" "$HOME/.local/state"
curl -fL -o "$HOME/bin/fuyaorime-update-linux.sh" \
  https://raw.githubusercontent.com/skyrocketingHong/FuyaoRime/main/updater/fuyaorime-update-linux.sh
bash "$HOME/bin/fuyaorime-update-linux.sh"
```

macOS 和 Linux 均可将自定义配置目录作为第一个参数。GNOME 的 ibus-rime 示例应在能连接桌面 IBus 的用户会话中执行：

```bash
bash "$HOME/bin/fuyaorime-update-linux.sh" "${XDG_CONFIG_HOME:-$HOME/.config}/ibus/rime"
```

### Windows

使用 Windows PowerShell 5.1 或更高版本。更新前会退出小狼毫，完成后部署并恢复服务，更新期间请暂停输入。找不到部署器时按提示手动部署。

```powershell
Invoke-WebRequest -UseBasicParsing `
  -Uri https://raw.githubusercontent.com/skyrocketingHong/FuyaoRime/main/updater/fuyaorime-update-windows.ps1 `
  -OutFile "$env:USERPROFILE\fuyaorime-update-windows.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "$env:USERPROFILE\fuyaorime-update-windows.ps1"
```

自定义目录使用 `-RimeDir 'D:\Rime'`。

### Android 小企鹅输入法

需要 [Termux](https://termux.dev)、[Shizuku](https://github.com/RikkaApps/Shizuku) 和 `rish`。

1. 在 Termux 执行 `termux-setup-storage`，再安装依赖：`pkg install curl unzip cronie termux-services`。
2. 启动 Shizuku，导出 `rish` 和 `rish_shizuku.dex`。将两者放到 Termux 私有目录；Android 14 起不能从共享存储直接运行 dex。
3. 下载并运行脚本：

```bash
mkdir -p "$HOME/bin"
cp /storage/emulated/0/Download/rish /storage/emulated/0/Download/rish_shizuku.dex "$HOME/bin/"
chmod 755 "$HOME/bin/rish"
curl -fL -o "$HOME/bin/fuyaorime-update-android.sh" \
  https://raw.githubusercontent.com/skyrocketingHong/FuyaoRime/main/updater/fuyaorime-update-android.sh
bash "$HOME/bin/fuyaorime-update-android.sh"
```

脚本通过 Shizuku 写入配置，随后强制停止输入法；再次启用输入法时会自动部署。手机重启后需重新启动 Shizuku。

| 参数 | 用途 |
| --- | --- |
| 第一个位置参数 | 自定义 Rime 配置目录 |
| `--ime-package` | 指定输入法包名，例如 fxliang 改版的 `org.fcitx.fcitx5.android.fx` |
| `--rish` | 指定 rish 路径 |
| `--staging-root` | 指定共享暂存目录，默认为 `Download`，结束后清理 |

### iOS 元书

使用一体更新快捷指令，见[导入与使用说明](updater/IOS.md)。键盘皮肤可[单独导入](#元书键盘皮肤)，字体见[字体清单](FONTS.md)。

### 下载代理

| 平台 | 参数 |
| --- | --- |
| macOS、Linux、Android | `--github-proxy <代理前缀>` |
| Windows | `-GitHubProxy <代理前缀>` |

默认直连。代理前缀使用完整 HTTP(S) 地址，不含查询串或片段；仅影响配置包下载，版本查询仍直连 GitHub。定时任务可追加相同参数。

<details>
<summary>每日定时更新</summary>

以下示例在本机时间 09:00 运行，添加前先手动运行成功。新 Release 尚未发布时，脚本会使用最近已发布的版本。

macOS：执行 `crontab -e`，添加：

```cron
0 9 * * * /bin/bash "$HOME/bin/fuyaorime-update-macos.sh" >> "$HOME/Library/Logs/fuyaorime-update.log" 2>&1
```

Linux：执行 `crontab -e`，添加：

```cron
0 9 * * * /bin/bash "$HOME/bin/fuyaorime-update-linux.sh" >> "$HOME/.local/state/fuyaorime-update.log" 2>&1
```

Termux：先执行 `sv-enable crond`，再执行 `crontab -e` 添加：

```cron
0 9 * * * /data/data/com.termux/files/usr/bin/bash "$HOME/bin/fuyaorime-update-android.sh" >> "$HOME/fuyaorime-update.log" 2>&1
```

休眠可能延迟任务，可使用 `termux-wake-lock` 或调整电池优化。

Windows：在命令提示符中执行：

```bat
schtasks /Create /SC DAILY /ST 09:00 /TN "FuyaoRime Update" ^
  /TR "powershell -NoProfile -ExecutionPolicy Bypass -File \"%USERPROFILE%\fuyaorime-update-windows.ps1\""
```

停用时删除对应 crontab 行，或执行 `schtasks /Delete /TN "FuyaoRime Update" /F`。

</details>

## 元书键盘皮肤

1. 下载 `fuyaokey-v2.cskin`。需要 v1 格式时使用 `fuyaokey-v1.cskin`。[GitHub Releases](https://github.com/skyrocketingHong/FuyaoRime/releases/latest)
2. 在 iOS 将 `.cskin` 文件分享到元书，或在元书内使用“导入皮肤”。导入后，在应用内选用皮肤。[元书 v1 导入说明](https://ihsiao.com/apps/hamster/v3/docs/guides/skins/v1/structure/) · [元书 v2 导入说明](https://ihsiao.com/apps/hamster/v3/docs/guides/skins/v2/package-config/)

皮肤附件单独导入。配置包与更新快捷指令负责部署 Rime 输入方案和词库。

## 本地构建

### Rime 配置包

在已有 Python 环境中执行下列命令。

```bash
git clone https://github.com/skyrocketingHong/FuyaoRime.git
cd FuyaoRime
git clone --depth 1 https://github.com/iDvel/rime-ice.git upstream/base
python3 scripts/fetch_radical_readings.py

mkdir -p upstream/wanxiang
curl -fL -o upstream/wanxiang/wanxiang-lts-zh-hans.gram \
  https://github.com/amzxyz/RIME-LMDG/releases/download/LTS/wanxiang-lts-zh-hans.gram

python3 -m pip install pypinyin opencc regex more-itertools
python3 scripts/update_dicts.py
python3 scripts/build_zhwiki.py
bash scripts/merge.sh
```

结果位于 `output/`，复制到配置目录后重新部署。自行构建的配置没有 Release 基线，使用更新脚本前删除旧版本标记。

`fetch_radical_readings.py` 获取 `build/zdict.reverse.bin` 带调注音词典，资源缺失时构建会停止。已有资源包可使用 `--archive /path/to/extra.zip`。离线检查：

```bash
python3 -m unittest discover -s tests -p 'test_radical_readings.py' -v
```

真实引擎测试见 [test_radical_engine.py](tests/test_radical_engine.py)，需 PyYAML、Rime 探针、引擎及 Lua 插件，并设置 `RIME_PROBE`、`RIME_LIBRARY`、`RIME_LUA_PLUGIN`。

### 元书皮肤包

需要 Python 3 和 Jsonnet 命令行工具。macOS 可用 `brew install jsonnet`，Ubuntu 可用 `sudo apt install jsonnet`。在仓库根目录运行：

```bash
python3 scripts/build_hamster_skins.py
```

两个 `.cskin` 文件位于 `dist/hamster/`，可直接分享给元书。包内只有一层与文件同名的目录，内含 `config.yaml`、`demo.png`、`light/` 和 `dark/`。[元书打包脚本](https://github.com/imfuxiao/hamster-skin-skill/blob/main/scripts/package_skin.sh)

v2 的配置和布局由 [Jsonnet 源码](skins/hamster/v2/main.jsonnet) 生成，编辑按键与样式时从该入口及其引用的组件着手。

v2 的 `fonts/PrivateSymbols-Regular.otf` 沿用原版 v1 皮肤的 Apple CoreGlyphsPrivate 字形，仅映射中英切换键和表情键的三个码位。字体文件 SHA-256 为 `cb3c2e9363bb4f9df0cb24d448b9843859e54f2e56b9605c31297ec3d78db11d`。
