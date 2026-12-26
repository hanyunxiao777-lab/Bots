# Agent 工程师

Orca 本地 Codex Bot。身份文件关联 SYSTEM.md，技能按 SKILLS.md 分工加载。修改系统提示词后开新会话，新增或修改技能后执行下方同步命令。

~~~powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "D:\Bots\Agent Engineer\tools\link-orca.ps1"
~~~

仓库 skills 为原件，本机 .orca/bots/agent/skills 为实体副本。脚本按名称检查目标，通过 .agent-sync.json 记录文件哈希。发现同名文件被本地修改会停止。不会自动删除已移除技能的旧副本。不要把本机身份、记忆、密钥或同步状态提交到仓库。

外部来源见 SKILLS.md，社区技能许可见 LICENSE-context.txt，MCP 技能许可见 skills/mcp-builder/LICENSE.txt。使用 MCP 的可选在线评测脚本时，按其说明单独配置项目依赖与凭据。仅安装技能不会调用在线模型。
