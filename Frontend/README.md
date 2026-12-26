# 前端工程师

Orca 的前端工程师通过 SOUL.md 读取 [SYSTEM.md](SYSTEM.md)。[技能清单](SKILLS.md) 中包含八个外部技能和三个本地技能。仓库里的 skills 是维护源，Bot 私有目录使用实体副本。不要放到根目录共享入口。

修改或新增技能后，在此目录用 PowerShell 运行

    .\tools\link-orca.ps1

脚本默认定位本机的 bot 目录，验证名称为前端工程师后同步并校验哈希。换电脑时可用 -BotFolder 指定新文件夹名。目标有独立改动时停止。删除或改名不会自动清理旧副本。修改 SYSTEM.md 无需同步。

外部来源版本按下载的 GitHub 归档记录

- anthropics/skills 719bc4d770751e89b8937629f83a2f87bcdef070
- vercel-labs/agent-skills 18e8440f8e9eebe072fe1617bf19af957e942a97
- openai/skills 49f948faa9258a0c61caceaf225e179651397431
- vuejs-ai/skills 198f0cd8f7f9c0a3d9b566ccc16de6677519ee78
- antfu/skills 33347c73b1227a4e15ee653fc4d617ac2e820b86
