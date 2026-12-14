# AGENTS.md · FuyaoRime

按下列主题先读[专项约定](agent-guides/topics.md)相关二级节，含调用方、测试和构包。版本查询、更新、安装和迁移须核对客户端章节及下文数据保护。按既有排除规则保护个人词库。同步和构包须核对所有受影响的内容章节。
- 文档及 Release 文案
- 模型同步、词库生成与发布
- 多平台皮肤、字体与字形
- 方案、补丁、拆字与标点
- 客户端更新、安装与迁移
- iOS 与快捷指令

- 任务开始：先读取本文件与 README.md / README_ZH.md。
- 新增的团队约定就近维护，避免重复。

## 版本号与升级规则
Verify baseline, batch & repo exceptions. Explicit target wins. Unpadded decimal Y.M.P. New Y=(target year+1)%100. Existing Y changes only by explicit annual/target request. Annual +1 resets M,P. Judge maturity, cumulative unreleased behavior, architecture/data compatibility, impact, risk & checks, never counts/labels.
M: present reviewable changes, old/new, basis & impact. Ask unless preapproved. Only with approval M+1,P=0. Pending: continue authorized work without bump or patch substitution. Small deliverable fix: auto P+1. Highest bump once/batch, higher fields unchanged, 9→10. No bumps for builds, retries, commits or non-product changes.
Sync manifests/locks via canonical tools. Flag conflicting automation, never bypass approval. Keep build counters/trains, versionCode, protocol/API, content and dependency versions independent. Align new release titles/commits/logs and tags. Display may omit only zero P. Preserve history. Report before/after or unchanged, authority/rationale & verification.

## 文档与发布

- Commit：英文 Conventional Commits；默认不 push，仅在用户明确要求时推送远程。
- 安全红线：敏感信息不得写进源码、文档、日志或长期记忆。

## 项目档案

- 定位：Fuyao Rime 配置仓库，计划每日北京时间 05:00 拉取基础配置和词表、下载万象语言模型、更新额外词库（维基百科、萌娘百科、地名、网络俚语等），保留自定义皮肤并生成可使用的配置包（Release 提供 `fuyaorime-*.zip`）。GitHub Actions 可能延迟调度，文档须区分计划触发时间与实际运行、发布时间，不承诺准点发布。
- 使用性质：个人使用为主，不接受功能建议与定制类请求；仅接受可复现的同步失败或配置错误报告。
- 同步工作流会自动提交上游哈希记录，可能与本地未推送的功能提交造成 `main` 分叉。先 fetch 并检查双方新增提交及工作区状态；若仅需重放未发布的本地提交，可显式 rebase 到最新 `origin/main`，用 `git range-diff` 核对改动保留情况，不为处理单次分叉修改全局 pull 策略。

### 关键约束

- 不裁剪输入方案：配置包保留全拼、七种双拼、九键 T9、部件拆字、英文及各双拼专用中英词库（`en_dicts/cn_en*.txt`）；`schema_list` 由 `overlay/default.custom.yaml` 管理，t9 默认注释。
- 用户数据保护：桌面更新器在安装和增量删除阶段必须跳过 `installation.yaml`、`userdb`、所有 `*.userdb` 及其内部文件，不执行目录级增量删除；不能先覆盖活跃数据库再以旧备份恢复。iOS 快捷指令保存前过滤所选方案根目录的同名安装信息和数据库条目，元书自身部署时的数据同步另遵循应用设置。验证使用临时合成数据，不读取或复制真实用户数据库。

Public-safe rules only: relative paths, sanitized examples. Keep personal settings, credentials, device IDs, internal endpoints and ops notes out. Check diff and references before commit. Preserve safety checks.
