#!/bin/bash
# setup.sh — 从 vault 安装 Claude Code 集成
# 用法: bash ~/obsidian-vault/setup.sh

VAULT="$HOME/obsidian-vault"
CLAUDE="$HOME/.claude"

echo "=== Installing AI Memory System ==="

# 1. Copy commands
mkdir -p "$CLAUDE/commands"
cp "$VAULT/.claude/commands/"*.md "$CLAUDE/commands/"
echo "✓ Commands installed: remember, vault"

# 2. Ensure memory index exists
mkdir -p "$CLAUDE/projects/C--Users-jinmi/memory"
if [ ! -f "$CLAUDE/projects/C--Users-jinmi/memory/vault-index.md" ]; then
    cat > "$CLAUDE/projects/C--Users-jinmi/memory/vault-index.md" << 'INDEX'
---
name: vault-index
description: AI 项目记忆库索引 - 所有长期项目知识的入口
metadata:
  type: reference
---

# AI 项目记忆库

结构化长期记忆存储在 `~/obsidian-vault/`。

## 目录结构

- `rules/` — 硬约束，AI 不允许违反
- `decisions/` — 架构决策记录 (ADR)
- `business/` — 业务知识、流程、历史教训
- `product/` — 产品意图、UX 哲学
- `discussions/` — 讨论记录（含 rejected alternatives）
- `current-state/` — 系统现状快照

## 使用方式

1. 每次项目启动时，读取 `~/obsidian-vault/MEMORY.md` 获取索引
2. 根据当前任务，按需读取相关领域的记忆文件
3. 讨论结束后，将重要结论写入对应目录

## 详细指南

见 `~/obsidian-vault/MEMORY.md`
INDEX
    echo "✓ Memory index created"
else
    echo "✓ Memory index already exists"
fi

echo ""
echo "=== Done ==="
echo "Commands available:"
echo "  /remember  — 提取当前对话记忆"
echo "  /vault     — 查看已有记忆"
echo "  /vault auth — 检索 auth 相关记忆"
