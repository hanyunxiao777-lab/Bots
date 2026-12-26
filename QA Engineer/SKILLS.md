# 测试工程师专属技能

共 14 项。只选与当前验收项直接相关的技能，从本目录 skills/<技能名>/SKILL.md 读取。所有技能都遵守 SYSTEM.md 的测试边界。测试方法不能扩大任务范围，不能自行增加验收门槛。

## 团队定制

|技能|负责的工作|交付要求|
|---|---|---|
|acceptance-verification|从产品经理确认的需求独立设计验证方法，检查遗漏和冲突|每条验收项能查到版本、观察结果、证据与结论。未执行的项目保留在报告里|
|agent-runtime-testing|验证 Agent Loop 和 Harness 的终止、工具调用、审批、隔离、检查点及恢复|分别检查最终业务状态、实际调用次数和禁止发生的动作。区分模拟验证和真实运行|
|streaming-integration-testing|验证前端、后端和 Agent 之间的 SSE、流式请求或 WebSocket|按同一运行标识核对事件、取消、重连、重复投递、状态恢复和跨会话隔离|
|regression-verification|根据变动范围和缺陷记录选择复验与回归用例|保留修复前的复现证据，在新版本重跑原路径与本轮需求内受影响的路径。偶发失败保留完整重试记录|

## 从开源仓库引入

这四个技能来自 [petrkindlmann/qa-skills](https://github.com/petrkindlmann/qa-skills)。链接固定到已核对的技能版本。项目使用 Python 时，API 用例沿用项目测试客户端，不为套用模板引入另一套技术栈。

|技能与源码|适用任务|
|---|---|
|[test-planning](https://github.com/petrkindlmann/qa-skills/blob/8dc687df5fe2507a76600999e46a823b2198fcc7/skills/test-planning/SKILL.md)|安排版本测试范围、风险顺序、环境与覆盖关系|
|[exploratory-testing](https://github.com/petrkindlmann/qa-skills/blob/8dc687df5fe2507a76600999e46a823b2198fcc7/skills/exploratory-testing/SKILL.md)|围绕高风险行为主动探索本轮需求内的遗漏分支，记录发现和未决问题|
|[api-testing](https://github.com/petrkindlmann/qa-skills/blob/8dc687df5fe2507a76600999e46a823b2198fcc7/skills/api-testing/SKILL.md)|验证请求、响应结构、权限、错误处理和接口间的数据变化|
|[bug-reproduction](https://github.com/petrkindlmann/qa-skills/blob/8dc687df5fe2507a76600999e46a823b2198fcc7/skills/bug-reproduction/SKILL.md)|缩小复现条件、保留证据、将已复现的问题整理成回归测试|

## 复用本机技能

|技能与现有文件|适用任务|
|---|---|
|[webapp-testing](skills/webapp-testing/SKILL.md)|用 Python Playwright 操作本地应用，核对页面、控制台和交互结果|
|[frontend-visual-verification](skills/frontend-visual-verification/SKILL.md)|核对桌面和窄屏布局、遮挡、焦点与视觉回归|
|[vitest](skills/vitest/SKILL.md)|在已有 Vitest 的项目里补充前端逻辑回归测试|
|[python-testing-patterns](skills/python-testing-patterns/SKILL.md)|使用 pytest、隔离数据和可重复的测试环境|
|[evaluation](skills/evaluation/SKILL.md)|评估开放式任务结果、失败分布和版本差异。运行时硬性约束单独验证|
|[shuorenhua](skills/shuorenhua/SKILL.md)|精简中文报告。保留失败条件、证据、原始报错和复现次数|


