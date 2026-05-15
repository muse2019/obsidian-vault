# Project Memory Index

> AI 每次启动时读取此文件，按需深入检索具体记忆。

## Rules (硬约束)

AI 不允许违反的规则。

- [[rules/auth]] — 认证相关约束
- [[rules/ui]] — UI/UX 约束
- [[rules/data]] — 数据处理约束

## Decisions (架构决策)

ADR 格式记录的架构决策。

- [[decisions/2026-05-15-five-layer-memory-architecture]] — 五层项目语义记忆架构
- [[decisions/2026-05-15-claude-memory-recording-mechanism]] — Claude 记忆记录机制
- [[decisions/template]] — 决策模板

## Business (业务知识)

业务流程、领域知识、历史教训。

- [[business/template]] — 业务知识模板

## Product (产品意图)

产品哲学、用户体验原则。

- [[product/ai-memory-philosophy]] — AI 项目记忆哲学
- [[product/template]] — 产品意图模板

## Discussions (讨论记忆)

按领域分类的讨论记录，包含 tradeoff 和 rejected alternatives。

- [[discussions/memory/2026-05-15-ai-project-memory-system]] — AI 项目记忆系统设计
- [[discussions/template]] — 讨论模板

## Current State (系统现状)

当前架构、技术栈、模块职责的快照。

- [[current-state/architecture-overview]] — 架构概览

---

## 使用指南

### AI 启动时
1. 读取此 MEMORY.md 索引
2. 根据当前任务，检索相关领域的记忆
3. 不要一次性加载所有记忆

### 讨论结束时
1. 总结结论、why、constraints、rejected ideas
2. 写入对应目录
3. 更新此索引

### 文件命名规范
- 规则：`{domain}.md`
- 决策：`{date}-{topic}.md` 或 `{topic}.md`
- 业务：`{domain}.md`
- 产品：`{aspect}.md`
- 讨论：`{domain}/{date}-{topic}.md`
