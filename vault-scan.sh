#!/bin/bash
# vault-scan.sh — 快速扫描 vault 内容，用于 AI 按需检索
# 用法: bash ~/obsidian-vault/vault-scan.sh [domain]
# 无参数: 返回所有文件列表
# 有参数: 返回该领域的所有文件内容摘要

VAULT="$HOME/obsidian-vault"

if [ -z "$1" ]; then
    echo "=== Vault Index ==="
    echo ""
    echo "--- Rules ---"
    ls -1 "$VAULT/rules/" 2>/dev/null | grep -v template | sed 's/^/  /'
    echo ""
    echo "--- Decisions ---"
    ls -1 "$VAULT/decisions/" 2>/dev/null | grep -v template | sed 's/^/  /'
    echo ""
    echo "--- Business ---"
    ls -1 "$VAULT/business/" 2>/dev/null | grep -v template | sed 's/^/  /'
    echo ""
    echo "--- Product ---"
    ls -1 "$VAULT/product/" 2>/dev/null | grep -v template | sed 's/^/  /'
    echo ""
    echo "--- Discussions ---"
    find "$VAULT/discussions/" -name "*.md" ! -name "template*" 2>/dev/null | sed "s|$VAULT/discussions/||" | sed 's/^/  /'
    echo ""
    echo "--- Current State ---"
    ls -1 "$VAULT/current-state/" 2>/dev/null | grep -v template | sed 's/^/  /'
else
    DOMAIN="$1"
    echo "=== Domain: $DOMAIN ==="
    echo ""

    # Search in all directories
    for DIR in rules decisions business product discussions current-state; do
        MATCHES=$(find "$VAULT/$DIR/" -iname "*$DOMAIN*" -o -iname "*${DOMAIN}*" 2>/dev/null | grep -v template)
        if [ -n "$MATCHES" ]; then
            echo "--- In $DIR/ ---"
            for f in $MATCHES; do
                echo ""
                echo "## $(basename "$f" .md)"
                head -20 "$f"
                echo "..."
                echo ""
            done
        fi
    done
fi
