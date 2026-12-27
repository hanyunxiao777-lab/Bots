# Bots

个人 Orca Bot 集合。每个 Bot 使用独立子目录存放系统提示词、技能原件、许可证与同步脚本。

| 目录 | Orca Bot | 技能数 | 同步目标 |
|---|---|---:|---|
| `Product Manager/` | 产品经理 | 16 | `~/.orca/bots/bot-2/skills` |
| `Frontend/` | 前端工程师 | 11 | `~/.orca/bots/bot/skills` |
| `Python Backend/` | Python 后端工程师 | 8 | `~/.orca/bots/python/skills` |
| `Agent Engineer/` | Agent 工程师 | 14 | `~/.orca/bots/agent/skills` |
| `QA Engineer/` | 测试工程师（保留，不参与日常调度） | 14 | `~/.orca/bots/bot-3/skills` |

各目录的 `tools/link-orca.ps1` 用于将 `skills/` 同步至本机 Orca 对应目录并校验 SHA-256。请勿提交会话记录、本机同步状态、令牌或密钥；密钥请保存在本地环境变量或 `.env` 文件中。

## 群聊协作

产品经理和三位开发工程师负责日常交付。开发先自测，产品经理按[日常验收流程](Product%20Manager/skills/product-acceptance/SKILL.md)检查、汇总缺陷并集中复验。产品经理负责全部验收和授权内的小修，仅框架、复杂问题和大改交相关开发。

将[通用规则](COOPERATION.md)同步到各 Bot 私有的 `SOUL.md` 群聊与派工小节，保留个人授权。首次处理实质任务时读取对应角色的 `SYSTEM.md`，同一任务内按需补读。技能同步脚本只处理技能。派工明确共享工作区、版本、范围和验收依据，项目规则留在项目目录。
