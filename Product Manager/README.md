# 产品经理

Orca 中的产品经理使用 Codex。SYSTEM.md 保存已确认的工作方式，SKILLS.md 说明 14 个技能的分工和来源。产品需求、接口和任务记录保存在各自的项目仓库。

技能原件放在 skills 目录。新增或修改技能后运行以下命令，再开新会话。

~~~powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "D:\Bots\Product Manager\tools\link-orca.ps1"
~~~

脚本核对 Bot 名称，将文件同步到本机 .orca/bots/bot-2/skills。若同名文件在本地另有改动，脚本会停止并保留文件。删除仓库原件不会自动删除旧副本。系统提示词由身份文件直接引用。

licenses 下的 LICENSE 对应 shuorenhua，phuryn.txt 和 wshobson.txt 对应两组外部技能。请勿将会话、凭据或本机同步记录加入仓库。

产品经理负责项目目录规划与文档入口。已有项目沿用原来的入口，新项目按需使用[索引模板](skills/documentation-management/assets/INDEX.md)。
