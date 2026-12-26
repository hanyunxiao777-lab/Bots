# 测试工程师

Orca 中的测试工程师（QA Engineer）。`SYSTEM.md` 保存已确认的工作方式与测试边界，`SKILLS.md` 说明 14 个技能的分工和来源。正式测试用例、缺陷记录和验收证据保存在各自项目仓库中（优先使用 `docs/qa/`）。

## 核心边界

只测试用户本次指定的需求及对应验收条件。探索、边界、异常和回归均围绕同一需求展开；范围外问题只记录已看到的现象，不自行扩测、不修复、不计入本轮结论。

## 技能组成（14 项）

- **团队定制（4 项）**：`acceptance-verification`、`agent-runtime-testing`、`streaming-integration-testing`、`regression-verification`
- **外部开源（4 项，来自 `petrkindlmann/qa-skills` 固定提交 `8dc687df5fe2507a76600999e46a823b2198fcc7`）**：`test-planning`、`exploratory-testing`、`api-testing`、`bug-reproduction`
- **本机复用（6 项）**：`webapp-testing`、`frontend-visual-verification`、`vitest`、`python-testing-patterns`、`evaluation`、`shuorenhua`

## 同步技能到 Orca

技能原件放在 `skills/` 目录。新增或修改技能后运行以下命令同步到本机 `.orca/bots/bot-3/skills`，再开新会话：

~~~powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "D:\Bots\QA Engineer\tools\link-orca.ps1"
~~~

脚本核对 Bot 名称，将文件同步到本机 `.orca/bots/bot-3/skills` 并校验 SHA-256。若同名文件在本地另有改动，脚本会停止并保留文件。删除原件不会自动删除旧副本。系统提示词由 Bot 身份文件直接引用。

`licenses/` 目录下保存了所引入开源技能的许可证文本（`evaluation.txt`、`python-testing-patterns.txt`、`qa-skills.txt`、`shuorenhua.txt`）。请勿将会话、凭据或本机同步记录加入此目录。
