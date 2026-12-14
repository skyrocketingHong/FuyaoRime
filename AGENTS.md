# AGENTS.md · FuyaoRime

- 任务开始：先读取本文件与 README.md / README_ZH.md。
- 新增的团队约定就近维护，避免重复。

## 版本号与升级规则

- 先核对真实版本和改动归属。产品 `Y.M.P` 为年度标识、年内大版本、该大版本补丁，十进制无前导零。
- 按项目阶段、成熟度、现有功能、累计未发布改动、实际代码与行为、架构、数据格式、兼容性、影响范围、风险及验证综合判定，不按行数、文件数、提交数或标签机械升级。
- 新项目 Y 取目标公历年加一的简写（2026 用 27）。既有项目仅用户明确要求首段加一、年度升级或指定新标识才改，跨年、重构、拆仓、依赖或破坏性变更均不触发。指定版本照办，年度加一默认 M、P 归零，不按日期重算。
- 需升 M 时先完成可审查工作，说明现版、拟版、项目与代码依据、变化及影响并提问。明确同意才 M 加一、P 归零，已指定升段或目标不重问。未获同意可继续授权开发和验证，保留版本，不转为补丁绕过。
- 可交付小修（缺陷、局部界面或文案、小范围性能和稳定性改进）自主 P 加一，项目明定例外优先。低段递增不改高段，9 后为 10。
- 每批按最高级别只升一次，编辑、提交、构建、测试和重试不单独计。仅开发文档、注释、格式、测试或规则变化且交付行为未改时不升。
- 权威版本文件保留三段，通过既有命令和单一源同步清单、锁和派生文件。旧脚本或 CI 强制升级、按提交数派生时先说明并按授权调整，不能代替确认。
- Build Number、Build Train、源码构建标识、versionCode、协议、API、词库、内容和依赖版本独立维护，不随产品升段重置或迁移。
- 对外仅 P 为零可省末段（27.3.0 可展示为 27.3，27.3.1 须写全）。新更新日志、Release 名称和发布提交统一展示，标签数字对应正式版本，不批量改写已发布历史。
- 交付说明“原版本 → 新版本”、升级类别、授权或自主判断依据及同步验证结果，未改明示。

## 文档与发布

- Commit：英文 Conventional Commits；默认不 push，仅在用户明确要求时推送远程。
- 安全红线：敏感信息不得写进源码、文档、日志或长期记忆。

## 项目档案

- 定位：Fuyao Rime 配置仓库，计划每日北京时间 05:00 拉取基础配置和词表、下载万象语言模型、更新额外词库（维基百科、萌娘百科、地名、网络俚语等），保留自定义皮肤并生成可使用的配置包（Release 提供 `fuyaorime-*.zip`）。GitHub Actions 可能延迟调度，文档须区分计划触发时间与实际运行、发布时间，不承诺准点发布。
- 使用性质：个人使用为主，不接受功能建议与定制类请求；仅接受可复现的同步失败或配置错误报告。
- 用户文档简短直接，优先写可执行步骤。README 采用双语结构（英文入口 `README.md`、简体中文 `README_ZH.md`，顶部居中语言切换、标题、简述和必要徽章），放项目介绍、特性、下载与快速开始、皮肤预览、仓库结构及来源许可；DEPLOYMENT.md 放安装、更新、迁移、皮肤导入和本地构建步骤；FONTS.md 放字体清单；updater/IOS.md 放元书快捷指令的导入、运行和生成方式。
- 公开文档不写会话记录、排障流水、制作说明或与实际使用无关的接口和授权说教；必要限制用短句说明，不反复堆叠免责声明。
- 同步工作流会自动提交上游哈希记录，可能与本地未推送的功能提交造成 `main` 分叉。先 fetch 并检查双方新增提交及工作区状态；若仅需重放未发布的本地提交，可显式 rebase 到最新 `origin/main`，用 `git range-diff` 核对改动保留情况，不为处理单次分叉修改全局 pull 策略。
- 万象模型同步先用工作流 `GH_TOKEN` 和 `gh api` 获取 LTS 元数据，确认唯一同名资产及有效 `updated_at` 后再下载；模型版本取该时间的北京时间日期。API、元数据校验、下载或非空检查失败均须中止，下载成功后才写 `version.txt`，不得以空版本或当天日期兜底。

### 关键约束

- 不裁剪输入方案：配置包保留全拼、七种双拼、九键 T9、部件拆字、英文及各双拼专用中英词库（`en_dicts/cn_en*.txt`）；`schema_list` 由 `overlay/default.custom.yaml` 管理，t9 默认注释。
- 自定义内容（macOS/Windows 皮肤：薄荷绿、柑橘黄；Linux fcitx5 主题：同名四套）与上游同步内容分离，同步流程不得覆盖自定义配置。
- 元书 FuyaoKey v1 使用 `skins/hamster/v1/` 下的运行 YAML，v2 以 `skins/hamster/v2/main.jsonnet` 及其组件为权威源，用 `schemaVersion: 2`、原生状态块与内置候选筛选面板生成配置。两版共用 `skins/hamster/demo.png`，由 `scripts/build_hamster_skins.py` 生成独立 `.cskin`。归档只含一层与包名同名的目录，内有配置、预览和配对的 `light/`、`dark/` 布局。皮肤不进 Rime 全量和增量配置包。v2 按项目当前要求复用原 v1 的 `PrivateSymbols-Regular.otf`，只映射 U+E001 至 U+E003，来源与哈希见 DEPLOYMENT.md。更新时用 `tests/test_hamster_skins.py` 核对布局、元数据、状态与包内资源。
- Linux fcitx5 皮肤放在 `overlay/fcitx5-themes/fuyaorime-{bohelv,citrus}(-dark)/theme.conf`，随配置包分发，仅 `fuyaorime-update-linux.sh` 在检测到 fcitx5 用户目录时安装到 `~/.local/share/fcitx5/themes/`；ibus-rime 候选窗跟随系统主题，不由 Rime 配置定制。脚本只管理 `classicui.conf` 的 `Theme`/`DarkTheme`/`UseDarkTheme`（非 fuyaorime 主题保留用户选择，`UseDarkTheme` 仅全新配置时写入），改动安装或键编辑逻辑须同步 `tests/test_updaters.py` 的 Linux 用例。改 squirrel/weasel 配色时必须同步换算 fcitx5 主题：鼠须管（含 1.1.2）硬编码按 `0xAABBGGRR` 解析且不读 `color_format`，薄荷绿实际显示色 `#207F4C`、柑橘黄 `#97B73F`，各含 squirrel 同款 alpha；fcitx5 颜色只支持 `#RRGGBB[AA]`（alpha 在末尾），`CandidateLabelColor`、`LabelTextSizeFactor` 等是新版键，旧版 fcitx5 静默忽略。主题仅经单元测试验证，Linux 真机视觉未验。
- Windows 和 macOS 同步共用的文字、CJK 和符号后备字体；正文首选 `SF Pro Display`，编号首选 `SF Compact Display`，平台 Emoji、字体族名与字形名称按各客户端适配，保持各自字号和布局，两端顺序均为西文字体、Emoji 字体、CJK 字体、符号字体。字体及元书对应清单集中维护在 `FONTS.md`，不纳入 `Noto Sans Bengali`。常用符号由 Zapf、Noto Symbols 系列和 Catrinity 补齐；仍存在的非 CJK 回退例外据实列出。保留现有 CJK 字体的优先级，Unifont 定位为新收录或其他 CJK 缺字的最后兜底，但不假定覆盖全部新增 CJK。不追加 VS16、不替换相似符号、不改写上屏字符。
- 鼠须管 1.1.2 不支持 Unicode 字体范围，也不读取 `preedit_font_face`；`SimSun-ExtB` 会被误拆为普通 SimSun 与 ExtB 字形，macOS 使用 `SimSun-ExtB-Regular`，Windows 使用字体族名 `SimSun-ExtB`，ExtG 同理。Emoji 字体不能全局排首位，否则普通空格变宽；`U+2006` 不能改变客户端固定的候选间双空格。元书支持 `fontFace` 的 `name`、`url`、`ranges`，可将 Unifont 限定到 CJK 范围，但手机字重、导入与范围行为仍需实测。
- macOS Core Text 对不带 VS16 的文本默认 Emoji（`Emoji_Presentation=No`，如 U+1F3F7、U+2600）只把 `AppleColorEmoji` 当最后手段：字体链或系统回退里任意文字字体有字形就先用文字字体，移动 `AppleColorEmoji` 的位置不改变任何落点（9080 样本、四个字段变化为 0）。Emoji 默认字符及 VS16、旗帜、ZWJ 序列不受影响，由 `AppleColorEmoji` 显示。macOS 各 `*_font_face` 在 `AppleColorEmoji` 之后、CJK 和符号字体之前挂 `Noto Color Emoji` 接手这些码位：须用 COLRv1 构建（`Noto-COLRv1-emojicompat.ttf`），CBDT 的 `NotoColorEmoji.ttf` 被 macOS 判为无法识别的字体；未安装时该名称解析失败，链与不挂时逐样本一致。已安装时每字段 176 个裸码位转给 `NotoColorEmoji`（Noto 风格，其余 Emoji 仍为 Apple 风格；两个 Emoji 字体对调则全部为 Noto 风格），主字体 `SF Pro Display`（30 个）和 `Noto Sans`（3 个）自带字形的码位仍为文字字形；VS15 序列落到 `Noto Color Emoji` 时显示彩色，现有语料无此样本。改字体链须用 `scripts/audit_macos_fonts.swift` 分别核对未安装和已安装两种状态并同步 `FONTS.md` 顺序表，已安装状态可用 `CTFontManagerRegisterFontsForURL` 的 `.process` 作用域在测试进程内注册复现，不动系统字体。以上为 Core Text 解析和像素渲染核对，鼠须管界面未做视觉验收。
- 字体覆盖核对应复现客户端的字体解析并查看实际字形字体，不能只检查字体名称或 cmap 并宣称运行验证。使用固定 Unicode 数据和当前 Rime 候选，保留完整 Emoji、旗帜及组合序列，明确检查集范围；新增字符不以旧版 Python Unicode 分类过滤。字体选择、字形存在、视觉验收和 Windows、iPhone 设备结果分别报告。开放字体包只包含可再分发文件，并保留各自许可及来源哈希，不打包 Apple、Microsoft 或未经确认可再分发的字体。
- 全拼展示名为 Fuyao Rime，方案 ID 为 `fuyao_rime`。`scripts/stage_base.py` 从 `upstream/base` 生成配置包内的方案、词库和引用，旧标识仅供上游接入与旧版兼容。上游词条正文、拼写规则、作者署名和许可证须保留，包内源地址集中在 `SOURCES.txt`。
- 全拼、九键和七种双拼共用 `fuyao_rime.userdb`。基础词库和全拼扩展分别为 `fuyao_rime.dict.yaml`、`fuyao_rime.custom.dict.yaml`。迁移脚本只改旧快照的 `db_name` 并另存为 `fuyao_rime.userdb.txt`，保留词条、词频和原快照。用上游引擎生成的合成快照验证恢复。
- 定制补丁（语言模型、额外词库挂载、模糊音）挂载在 `overlay/fuyao_rime.custom.yaml`。双拼沿用各自的拼写规则，不套用全拼模糊音。
- 无前缀拆字混输只挂载到全拼，保留上游 `uU` 反查入口及全部双拼配置。普通候选前三项优先，随后最多插入两个完整多部件匹配；同码优先有注音的字，再优先基本汉字区字形，不为拆字编码启用用户词频学习。Lua 扩展放在 `overlay/lua/`，通过全拼补丁追加，不改上游源码。
- 拆字带调注音由 `scripts/fetch_radical_readings.py` 获取官方 `extra.zip` 中唯一的 `build/zdict.reverse.bin`；文件留在被忽略的 `upstream/radical-readings/`，不提交二进制。`merge.sh` 必须在清理构建缓存后纳入该文件，资源缺失时在清理已有输出前失败，不能只配置 `dictionary: zdict` 而漏打包资源。
- 拆字验证使用临时 Rime 用户目录和合成个人词库，覆盖普通候选顺序、完整匹配、带调注音、uU 入口、去重与选字后词频行为。核对双拼拼写规则和 `prism`，验证全拼、九键和七种双拼共用个人词库。上游 YAML 存在含制表符的标量，结构审查不能用 PyYAML 拒绝解析直接推断 Rime 配置无效，以 Rime 的 yaml-cpp 部署结果为准。
- 标点偏好：关闭数字与字母后的半角标点（`overlay/default.custom.yaml` 清空 `punctuator/digit_separators` 并整体替换 default 预设 `recognizer/patterns` 为空映射），标点一律按全角映射处理；不要恢复 `www.`、`https:` 等通配模式。
- 词库偏好：THUOCL 语料过旧，不引入；人名词库由 `scripts/gen_chinese_names.py` 在每次同步时生成（wainshine 语料 + pypinyin 标注 + 姓氏多音字人工校正，语料版本不变则跳过），生成失败须中止发布；人名词库权重分层：人名统一权重 1（与 tencent、zhwiki 等长尾词库一致，不抢占 base 常用词），姓氏保留语料词频（多数与 8105 字表重复不生效，多音字姓氏需要排序优势），调整权重等生成规则时递增脚本内 `RULES_VERSION` 以强制重新生成；搜狗词库现有成语俗语（15097）、古诗词名句（2）、唐诗300首（1），新增搜狗词库在 `update_dicts.py` 的 `SOGOU_DICTS` 登记并同步修改 `overlay/fuyao_rime.custom.dict.yaml`、`sync.yml` 的 `CUSTOM_DICTS` 与 README。
- zhwiki 系词库获取（zhwiki、web-slang、zhwikisource、zhwiktionary）：上游 `felixonmars/fcitx5-pinyin-zhwiki` 把新词库以"名称-YYYYMMDD.dict.yaml"追加到同一 release，`update_dicts.py` 必须取日期最大的 asset（不能取第一个匹配）；由 `scripts/build_zhwiki.py` 每月自建：三库（zhwiki、zhwikisource、zhwiktionary）取维基媒体标题 dump，dump 固定每月 1 日一批但标题文件就绪时间不固定（多为 1 日 11:00~14:00 UTC，个别批次拖数日，zhwikisource 曾拖到 2 日），月度门槛以当月批次日期（YYYYMM01，北京时间）为目标，dump 三库版本均不早于该日期才停止检查、否则由每日运行重试，dump 按日期去重不重复构建，自建版本号取 dump 日期；web-slang 数据源为维基百科《中国大陆网络用语列表》页面实时 wikitext（解析逻辑移植上游 zhwiki-web-slang.py，上游 release 自 20260416 后停更），每日尝试快照、页面内容无变化不落盘（版本号不空转），有变化时版本号取快照日期，混排词（A站、city不city 等）当前版 convert.py 可转、上游 0416 成品没有，属预期差异；两侧均有"本地版本新于远端则跳过"的保护，防止旧版覆盖新版；自建失败保留现有词库（上游版本兜底），不中止发布；转换规则移植上游 convert.py，并叠加自有过滤（判决书等司法文书标题、连字符开头词目、空拼音词目——维基文库 2026 年批量导入裁判文书占 ns0 标题约八成），调整过滤规则时递增脚本内 `BUILD_RULES_VERSION`（状态文件 `scripts/.zhwiki_build_rules` 入库，不一致即强制重建）；`update_dicts.py` 的 `cleanup_dict_file` 同步清理下载版的连字符开头词目。
- 英文方案补丁：`overlay/melt_eng.custom.yaml` 向 melt_eng 的 `speller/algebra` 追加三字母全小写派生（上游仅四字母以上派生，导致输 `ios` 出不了 `iOS`），用户决策不加词条、只改派生；该补丁作用于英文方案本身，全拼与双拼共用，保留各双拼的拼写规则。
- 词库持久化：`custom_dicts/` 不入库（仓库不背百 MB 级词库 blob），运行状态存于 release 链——workflow 开始时"Download previous release package" 取当前目标版本之前最近稳定版的全量包（含同日较早修订版），"Restore custom_dicts from previous package" 从中恢复 custom_dicts 作为本次起点，每月自建与每日更新的成果经 release 延续到后续运行，"本地版本新于远端则跳过"的保护因此跨运行生效（2026-09-29 之前 CI 每天空目录起步、周一自建成果随运行丢弃、版本在 20260416 与 20260901 间来回翻转）；勿把 `custom_dicts/` 纳入 git 跟踪。
- 词库数据 Release 版本按北京时间日期生成，首次为 `vYYYYMMDD`，同日修订通过 workflow_dispatch 的 `revision` 指定，如 `2` 对应 `vYYYYMMDD-v2`。全量包和增量包使用完整版本名，增量基线取目标版本之前最近的稳定版；已有基线下载失败时中止发布。各更新器按日期和数字修订号比较，不能用整个版本字符串按字典序比较 `v2` 和 `v10`。
- Release 文案保持简洁，正文写主要变化和下载适用范围；词库与模型须有对应来源链接及真实包内版本，长表可折叠。`scripts/release_notes.py` 根据配置包和 `make_diff_package.py` 生成的 JSON 清单分别列出新增、修改、删除文件，不能手填推测的文件数量。公开发布说明按真实数量概述旧命名文件，增量说明保留供更新器清理的原路径。词典版本读取应扫描到 YAML 头结束标记 `...`，不能按固定行数截断，部分上游词库的注释头很长。增量包仍保留 `INCREMENTAL-README.txt` 的适用版本行和“已从配置包移除”段，保证旧删除清单解析逻辑有效。
- 客户端自动更新：`updater/` 提供四平台脚本（macOS 鼠须管、Windows 小狼毫、Linux ibus-rime/fcitx5-rime、Android 小企鹅输入法）。仅在本地 `fuyaorime-version.txt` 与最新 diff 包基线一致、且包内 `INCREMENTAL-README.txt` 的适用版本同时匹配本地版本和目标版本时使用增量；跨版、无有效标记、增量包缺失或校验失败均使用最新全量包，不串联历史增量包，本地版本更新时不降级。写入配置前删除旧标记，全部文件处理成功后再记录新版本；手动覆盖配置后删除旧标记以重建基线。全量安装只覆盖、不清空目录。删除清单从说明文件的"已从配置包移除"段解析，改动格式须同步四个脚本；脚本不入配置包，README 提供下载与定时示例。macOS Bash 3.2 中紧跟全角标点的变量写 `${var}`；含中文的 Windows PowerShell 5.1 脚本使用 UTF-8 BOM，避免中文版本字段在非 UTF-8 系统上误读。
- Android 更新脚本 `updater/fuyaorime-update-android.sh` 在 Termux 运行，经 Shizuku `rish -c` 以 shell 身份写入 `Android/data/<包名>/files/data/rime/`：Termux 只做查版本、下载、校验与解压，暂存目录放在 shell 可读的共享存储（默认 `Download`，参数可改，不可位于 Rime 目录内）；全量按顶层条目先 `rm -rf` 再整项拷贝（顺带清旧文件与同名符号链接），增量按包内文件清单先 `rm -f` 预清理防止 cp 跟随既有符号链接，删除清单按建议性清理容忍失败；写入后 `touch -c` 顶层 `default.custom.yaml`（librime detect_modifications 只看顶层 YAML mtime）并 `am force-stop` 输入法，靠引擎重启自动重新部署；版本标记的读写也经 rish。包名、rish 路径、暂存根目录均可参数化（fxliang 改版换包名），回归测试在 `tests/test_updaters.py` 用 rish 桩覆盖，改远端命令拼接时必须同步测试。
- 部署目录：macOS `~/Library/Rime/`、Windows `%APPDATA%\Rime\`、Android `/storage/emulated/0/Android/data/org.fcitx.fcitx5.android/files/data/rime/`。Linux 更新器默认写入 `${XDG_CONFIG_HOME:-$HOME/.config}/rime/`。部署前核对客户端实际目录。GNOME 的 ibus-rime 使用 `${XDG_CONFIG_HOME:-$HOME/.config}/ibus/rime/`，需显式传入该路径，并在能连接桌面 IBus 的用户会话中执行自动重新部署。
- 客户端版本查询使用 GitHub `/releases/latest` 的公开跳转并严格校验本仓库 `vYYYYMMDD` 或 `vYYYYMMDD-vN` 标签（N 为 1 至 9999），不依赖 REST API 的匿名额度或要求配置 Token；更新包按已确认版本的固定 Release URL 获取，仍须执行增量基线校验。
- 客户端下载代理默认留空直连；macOS 和 Linux 使用 `--github-proxy`，Windows 使用 `-GitHubProxy`，仅为全量包与 diff 包下载拼接代理前缀，版本查询仍直连。代码与 README 不预设或推荐具体转发网站，README 只说明参数；用户指定网站的实际命令单独在回复中给出。
- 桌面更新脚本下载配置包时必须显示真实传输进度，不使用静默下载掩盖等待；同时输出查询、下载、校验、解压和完成阶段。缺少服务器总大小时不编造百分比或预计时间。macOS 和 Linux 使用 curl 进度表及无数据传输超时；Windows 在下载函数局部开启 PowerShell 原生进度，不改用户全局偏好。
- Windows 覆盖配置前必须释放小狼毫对词典和语言模型的内存映射：下载解压后持有上游 `WeaselDeployerExclusiveMutex`，执行原服务路径的 `/quit` 并等待原进程退出，确认退出后才使版本标记失效。覆盖期间防止 TSF 自动拉起；调用 `/deploy` 前释放该互斥体，等待部署命令结束，并在 `finally` 按原运行状态恢复服务。`/quit` 命令返回不代表原服务已退出，`/deploy` 返回 0 也不能替代全部方案的实际部署验收。
- Windows PowerShell 5.1 调用小狼毫时使用 `System.Diagnostics.ProcessStartInfo.Arguments` 和 `Process.Start` 保留参数原文，不用 `Start-Process -ArgumentList`；后者会追加尾空格，使小狼毫严格匹配的 `/quit` 变为重启、`/deploy` 变为交互配置。回归必须核对完整参数串，不能仅依赖会吞掉尾空格的 argv 或 PowerShell 7 模拟结果。
- 用户数据保护：桌面更新器在安装和增量删除阶段必须跳过 `installation.yaml`、`userdb`、所有 `*.userdb` 及其内部文件，不执行目录级增量删除；不能先覆盖活跃数据库再以旧备份恢复。iOS 快捷指令保存前过滤所选方案根目录的同名安装信息和数据库条目，元书自身部署时的数据同步另遵循应用设置。验证使用临时合成数据，不读取或复制真实用户数据库。
- 本机实际迁移鼠须管词库时，先用 `Squirrel --quit` 释放数据库锁，再用 `rime_dict_manager` 在私有本地目录生成快照并合并到新库。原配置指定了云同步目录时，备份命令用单独的本地暂存和同步路径。下载期间恢复输入法后，切换前再合并最新快照。重启后核对版本标记、编译后的方案列表及新词表。
- iOS 元书快捷指令由 `updater/build_ios_shortcut.py` 生成，只保留一体更新版，不生成分体下载或部署版；使用最新全量包，不应用 diff，不根据本地版本跳过下载。代理前缀直接参与下载地址拼接，不通过 If Result 中转；只保留版本校验和用户数据保护所需的判断，不添加空 Else。导入时由用户选择元书当前使用的本地方案子目录，不嵌入设备目录书签或预设代理网站。生成物放在已忽略的 `dist/ios/`，签名与结构检查不能替代 iPhone 上的文件覆盖和元书部署验证。
- 快捷指令的 `text.replace` 动作使用 `WFTextTokenString` 序列化 `WFInput`，不要用 `WFTextTokenAttachment` 代替；验证代理功能时检查原生字段类型和实际下载动作的完整输入，不能只用预先假定的变量值模拟拼接结果。
- `shortcuts sign` 使用二进制 plist 的 `.shortcut` 文件作为输入，并采用 `anyone` 模式；在系统卷临时目录签名后复制回外置盘，避免签名工具直接写入外置盘时保存失败。

## 规则维护

- 只记录可公开的项目约定，使用仓库相对路径和脱敏示例。个人设置、真实设备标识、凭据、内部地址及现场运维记录留在仓库外。提交前核对差异及引用文件，保留必要的验证与安全约束。
