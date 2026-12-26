# Bots

个人 Orca Bot 集合。每个 Bot 使用独立子目录存放系统提示词、技能原件、许可证与同步脚本。

| 目录 | Orca Bot | 技能数 | 同步目标 |
|---|---|---:|---|
| `Product Manager/` | 产品经理 | 13 | `~/.orca/bots/bot-2/skills` |
| `Frontend/` | 前端工程师 | 11 | `~/.orca/bots/bot/skills` |
| `Python Backend/` | Python 后端工程师 | 8 | `~/.orca/bots/python/skills` |
| `Agent Engineer/` | Agent 工程师 | 14 | `~/.orca/bots/agent/skills` |
| `QA Engineer/` | 测试工程师 | 14 | `~/.orca/bots/bot-3/skills` |

各目录的 `tools/link-orca.ps1` 用于将 `skills/` 同步至本机 Orca 对应目录并校验 SHA-256。请勿提交会话记录、本机同步状态、令牌或密钥；密钥请保存在本地环境变量或 `.env` 文件中。
