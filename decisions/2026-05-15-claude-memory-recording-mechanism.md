---
type: decision
status: accepted
date: 2026-05-15
deciders: [jinmi]
---

# Claude 记忆记录机制

## 背景

建好了 vault 结构后，需要解决核心问题：Claude 怎么实际记录记忆？

## 决策

采用双轨机制：对话中主动记录 + 手动触发。

## 考虑过的方案

### 方案 A: 纯手动
- 描述：用户每次说"记录"才提取
- 优点：简单
- 缺点：依赖用户记得，容易遗漏
- 结果：❌ 否决

### 方案 B: Hook 自动提取
- 描述：用 Claude Code hook 在对话结束时自动提取
- 优点：全自动
- 缺点：hook 只能看到工具输入输出，无法分析对话内容
- 结果：❌ 否决（技术限制）

### 方案 C: CLAUDE.md 指令驱动 + 手动触发
- 描述：在 CLAUDE.md 中定义触发条件，Claude 主动判断并写入；同时支持 `/remember` 手动触发
- 优点：基于对话理解，准确；手动兜底
- 缺点：依赖 Claude 判断力
- 结果：✅ 采纳

## 理由

Claude Code 的 hook 系统只能看到工具调用的输入输出，无法分析对话语义。真正的"自动"必须靠 CLAUDE.md 指令让 Claude 在对话中主动判断。

## 后果

- CLAUDE.md 中定义了 6 种触发条件
- Claude 在对话中主动写入 vault
- 用户说"记录"或 `/remember` 时全量提取
- `/vault` 命令查看已有记忆

## 相关讨论

- [[discussions/memory/2026-05-15-ai-project-memory-system]]
