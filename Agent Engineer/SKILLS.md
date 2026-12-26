Agent 工程师专属技能
==================

共 14 项。每项入口为 skills/<名称>/SKILL.md，按任务加载。外部技能链接固定到引入时的提交。若框架建议与仓库约定冲突，先查项目约定和实际版本。

## 自定义技能

|技能目录|何时使用|验收例子|
|---|---|---|
|agent-loop-engineering|从零写循环或扩展 SDK，处理工具结果、交接、并发及终止|翻页有进展时继续，游标卡住时有限停止。乱序返回的调用结果按 ID 对齐|
|agent-harness-engineering|设计执行环境、权限、隔离、预算、审批、检查点和恢复|写成功后丢失响应，重启仍只有一条记录。审批参数改变后旧授权失效|
|agent-runtime-debugging|复现并诊断重复调用、上下文丢失、状态漂移和错误终止|定位首次偏离预期的步骤，给出修复前失败、修复后通过的测试|
|agent-stream-contract|与前后端约定流式事件、断线续传、去重和取消|重连不会重复显示内容，用户关闭页面与执行端确认取消分开处理|

## 引入已有技能

|技能目录及来源|触发任务|
|---|---|
|[project-development](https://github.com/muratcankoylan/Agent-Skills-for-Context-Engineering/tree/0129d834c3f03effb7567ab54560ab67c5aa4048/skills/project-development)|划分普通代码、固定工作流和模型决策的职责|
|[multi-agent-patterns](https://github.com/muratcankoylan/Agent-Skills-for-Context-Engineering/tree/0129d834c3f03effb7567ab54560ab67c5aa4048/skills/multi-agent-patterns)|评估拆分收益，定义交接与结果合并规则|
|[context-fundamentals](https://github.com/muratcankoylan/Agent-Skills-for-Context-Engineering/tree/0129d834c3f03effb7567ab54560ab67c5aa4048/skills/context-fundamentals)|检查每轮可见信息、检索证据与上下文预算|
|[tool-design](https://github.com/muratcankoylan/Agent-Skills-for-Context-Engineering/tree/0129d834c3f03effb7567ab54560ab67c5aa4048/skills/tool-design)|设计工具参数、输出、错误和恢复方式|
|[evaluation](https://github.com/muratcankoylan/Agent-Skills-for-Context-Engineering/tree/0129d834c3f03effb7567ab54560ab67c5aa4048/skills/evaluation)|建立任务集，比较业务结果、副作用、耗时与成本|
|[mcp-builder](https://github.com/anthropics/skills/tree/719bc4d770751e89b8937629f83a2f87bcdef070/skills/mcp-builder)|开发或测试 MCP 服务端|
|[langchain-build-agent](https://github.com/langchain-ai/langchain-skills/tree/87f84f40e7d7954720e1fa7658054e7c3f8afd0f/skills/langchain-build-agent)|项目使用 LangChain、LangGraph 或 Deep Agents 时加载|

## 复用本机技能

来源为 D:\Bots\Python Backend\skills，采用独立副本。

|技能目录|触发任务|
|---|---|
|async-python-patterns|异步工具、并发限制、超时与取消传播|
|python-testing-patterns|模拟模型和工具、注入故障、编写回归测试|
|tdd|修复明确缺陷或实现有可测验收条件的功能|


