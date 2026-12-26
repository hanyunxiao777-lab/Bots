# Python 后端工程师

Orca 的 Codex Bot 从 [SYSTEM.md](SYSTEM.md) 读取工作指令。技能正文、参考资料和附带脚本位于 [skills](skills/)。修改这里的文件即可维护项目版，用户全局技能独立保留。

| 任务 | 技能 |
| --- | --- |
| Python 实现与异步并发 | python-patterns、async-python-patterns |
| 测试与回归 | python-testing-patterns、tdd |
| 数据库变更 | database-migrations |
| 排障与代码质量 | diagnosing-bugs、clean-code-guard、code-review |

## Windows 本地关联

Python 的技能原件放在 Python Backend/skills，脚本逐项同步为实体副本到用户目录下的 .orca/bots/python/skills（兼容 Orca 私有技能扫描，不依赖目录链接）。已有指向本仓库原件的旧 Junction 会自动替换为实体目录；若检测到本地手动修改则停止，不覆盖已有内容。新增或修改技能后，运行下方命令，再开新会话。

    powershell -ExecutionPolicy Bypass -File "D:\Bots\Python Backend\tools\link-orca.ps1"

其他 Bot 可以复制这份脚本到自己的 tools 目录，将默认参数 python 和 Bot 名称校验改成对应的本机配置，再运行该副本。每个 Bot 的 SOUL.md 分别指向自己的 SYSTEM.md。仓库根目录的 .agents/skills 或 .claude/skills 只放各 Bot 共用的技能。

这里区分技能来源。全局安装的同名技能仍可能被其他 Bot 发现。同步脚本不会自动清理已删除技能的旧副本。不要把凭据、对话、记忆或本机 Bot ID 放入仓库。

## 来源

- [wshobson/agents](https://github.com/wshobson/agents/tree/6bd882757248cbe78282d8625b61fec169bf3045/plugins/python-development/skills) 提供异步与 Python 测试技能。
- [everything-claude-code](https://github.com/affaan-m/everything-claude-code/tree/88e768f5966094ce7ee163d205ce61c0a566ae31/skills) 提供 Python 规范与数据库迁移技能。
- 其余四项来自本机已有技能。全局技能升级后，需单独核对并更新项目副本。
