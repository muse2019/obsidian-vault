---
type: decision
status: accepted
date: 2026-05-15
deciders: [jinmi]
---

# 五层项目语义记忆架构

## 背景

AI coding 最大问题是：AI 只看到当前代码，看不到"为什么世界是这样的"。传统 changelog 只能记录"改了什么"，但 AI 需要的是"为什么这么设计"。

## 决策

采用五层记忆架构：

1. **Rules（硬约束）** — AI 不允许违反的规则
2. **Decisions（架构决策）** — ADR 格式，含 rejected alternatives
3. **Domain Knowledge（业务知识）** — 流程、规则、历史教训
4. **Product Intent（产品意图）** — UX 哲学、设计原则
5. **Discussion Memory（讨论记忆）** — tradeoff、被否决方案、thinking

## 考虑过的方案

### 方案 A: 传统 changelog
- 描述：按时间记录代码变更
- 优点：简单、现成
- 缺点：只记录 what，不记录 why；无法存储业务知识和产品意图
- 结果：❌ 否决

### 方案 B: Notion/文档
- 描述：用 Notion 记录讨论和决策
- 优点：富文本、协作
- 缺点：AI 不易检索；非本地；需要额外工具
- 结果：❌ 否决

### 方案 C: Obsidian vault（五层架构）
- 描述：本地 markdown vault，按语义分层组织
- 优点：AI 可读写、本地优先、双向链接、Git 可版本化、可语义检索
- 缺点：需要手动维护结构
- 结果：✅ 采纳

## 理由

Obsidian 天然匹配 AI memory 需求：markdown-first、本地存储、双向链接、可结构化。五层分离确保不同类型的知识有各自的存储和检索路径，避免 context 爆炸。

## 后果

- 所有项目记忆统一存储在 `~/obsidian-vault/`
- Claude Code 启动时读取索引，按需检索
- 讨论结束后自动提取记忆写入对应层

## 相关讨论

- [[discussions/memory/2026-05-15-ai-project-memory-system]]

## 未来触发条件

- 当记忆数量导致检索效率下降时，考虑引入 RAG/语义搜索
- 当多个项目需要隔离时，考虑 vault 分项目
