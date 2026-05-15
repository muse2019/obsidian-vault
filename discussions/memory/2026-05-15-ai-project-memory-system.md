---
type: discussion
domain: memory
date: 2026-05-15
participants: [jinmi]
outcome: decided
---

# AI 项目记忆系统设计

## 问题

AI coding 中，AI 只能看到当前代码，无法获取：
- 讨论历史
- 产品思考
- 业务规则
- UX 意图
- 以前失败的方案
- 隐性约束

导致 AI "技术上正确，业务上灾难"。

## 讨论内容

### Changelog 不够用

传统 changelog 只记录"改了什么"，但 AI 需要"为什么世界是这样的"。这是完全不同的两回事。

### 需要分层存储

不同类型的知识需要不同的存储方式：
- Rules → 硬约束，AI 必须遵守
- Decisions → 架构决策，含被否决方案
- Business → 业务知识，无法从代码推断
- Product → 产品意图，防止过度设计
- Discussions → 讨论记忆，最宝贵的部分

### 最关键的记忆：Rejected Alternatives

AI 特别容易把曾经否决的方案重新提出来。记录"被否决的方案"比记录"选了什么"更重要。

### Obsidian 是最佳底层

Obsidian 天然适合：markdown-first、本地存储、双向链接、图谱关系、Git 管理、AI 可读。

### 核心问题不是存储，而是检索

项目后期会有几百条讨论、几千个决策。AI context 会爆。正确做法是按语义检索，不是全量加载。

## 结论

采用 Obsidian vault + 五层架构 + Claude Code 集成。

## Why

- Obsidian 是目前性价比最高的 AI memory 底层
- 五层分离避免不同类型知识混淆
- 双向链接构建项目知识图谱
- 本地优先，Git 版本化

## Rejected Alternatives

### 传统 changelog
- 否决原因：只记录 what，不记录 why

### Notion/在线文档
- 否决原因：AI 不易检索，非本地

### 全量加载到 context
- 否决原因：context 会爆，必须按需检索

### 按时间组织
- 否决原因：应该按语义（auth、billing、onboarding）组织，不是按日期

## Constraints

- 记录 why，不只是 what
- 必须记录 rejected alternatives
- 不要一次性加载所有记忆
- 按当前任务语义检索

## Future Triggers

- 记忆数量 > 100 时考虑 RAG
- 多项目时考虑 vault 隔离
- 评估是否需要 MCP 集成

## 相关决策

- [[decisions/2026-05-15-five-layer-memory-architecture]]
