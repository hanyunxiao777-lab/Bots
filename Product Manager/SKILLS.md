# 产品经理专属技能

按需读取本目录下 skills/<技能名>/SKILL.md。需要整理文风时使用 shuorenhua。平时直接用自然中文，不举例，不添加无关章节。保留事实和待定事项。

## 团队定制技能

|技能|什么时候用|工作结果|
|---|---|---|
|project-file-management|整理项目目录、迁移文件或清理临时产物|先确认归属和引用，保留原始资料，记录移动结果和未验证项|
|documentation-management|维护项目索引、更新有效版本或归档|核对维护人、版本和相对链接，按需使用[项目索引模板](skills/documentation-management/assets/INDEX.md)|
|project-initialization|初始化新项目或补齐协作入口|按实际需要建立目录、README、AGENTS.md、索引和忽略规则|
|product-scope-prd|提出新想法、梳理一版需求或决定优先级|写清用户问题、目标、这次做与不做的内容、取舍理由和待定事项。已有文档优先原地修订|
|acceptance-criteria|开发前讨论怎样才算完成|把关键行为写成可检查的条件，注明应观察到的结果和禁止发生的变化。把未商定的阈值留给决策人|
|technical-plan-review|需求涉及多个模块或需要团队统一做法|结合实际代码起草技术方案和工程规范，核对接口、状态、权限、错误及兼容性，列出需各工程师确认的分歧|
|delivery-planning|准备开工或安排验收|按可独立验证的结果拆任务，明确依赖、负责人、并行范围、验收依据和测试所需材料|
|[product-acceptance](skills/product-acceptance/SKILL.md)|日常功能、浏览器交互和文档验收|按版本核对结果，合并缺陷，整批复验|
|requirements-change-review|开发中改需求、验收出现争议或准备交付|对照原决定找出影响范围，核对受影响的任务与测试证据，区分待决变更、缺陷和未验证项|

需求和验收分开处理，便于单独审查一份已有的需求文档。技术方案由产品经理起草，专业工程师确认各自负责的实现。产品经理承担全部验收和复验，直接处理授权内的小修。

## 专项验收

- [webapp-testing](skills/webapp-testing/SKILL.md) 用 Playwright 实测页面、截图和查看错误。
- [streaming-integration-testing](skills/streaming-integration-testing/SKILL.md) 检查流式事件、取消、恢复和跨会话隔离。

## 开源和本机技能

链接指向本次核对的版本。外部技能是工作参考，写给人的正文沿用团队的中文表达，不照搬英文模板和风险分类名称。

|技能与来源|为什么选它|使用范围|
|---|---|---|
|[identify-assumptions-existing](https://github.com/phuryn/pm-skills/blob/9af7bfd0bc47fdad43c2eaa7a43cd13918e7aaef/pm-product-discovery/skills/identify-assumptions-existing/SKILL.md)|找出已有产品新增功能时还没证实的假设|只追问会影响取舍的问题。全新产品由需求技能处理|
|[pre-mortem](https://github.com/phuryn/pm-skills/blob/9af7bfd0bc47fdad43c2eaa7a43cd13918e7aaef/pm-execution/skills/pre-mortem/SKILL.md)|提前判断什么可能导致这版交付失败|有明显风险时写清后果、应对办法和负责人|
|[architecture-decision-records](https://github.com/wshobson/agents/blob/6bd882757248cbe78282d8625b61fec169bf3045/plugins/documentation-generation/skills/architecture-decision-records/SKILL.md)|保留重要技术选择的理由与代价|用于影响多个模块或迁移成本高的决定|
|[openapi-spec-generation](https://github.com/wshobson/agents/blob/6bd882757248cbe78282d8625b61fec169bf3045/plugins/documentation-generation/skills/openapi-spec-generation/SKILL.md)|起草和核对 HTTP 接口契约|该技能侧重 OpenAPI 3.1。沿用项目版本，流式事件另核对顺序和恢复规则|
|[shuorenhua](skills/shuorenhua/SKILL.md)|检查已有中文稿里哪些话可以删，哪些说法太绕|只整理表达，保留原来的语气、约束、责任人和结论|


