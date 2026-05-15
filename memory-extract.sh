#!/bin/bash
# memory-extract.sh — 从讨论中提取记忆并写入 vault
# 用法: bash ~/obsidian-vault/memory-extract.sh <type> <domain> <title>
# 示例: bash ~/obsidian-vault/memory-extract.sh discussion auth "jwt-vs-session"
# 类型: rule | decision | business | product | discussion

VAULT="$HOME/obsidian-vault"
TYPE="$1"
DOMAIN="$2"
TITLE="$3"
DATE=$(date +%Y-%m-%d)

if [ -z "$TYPE" ] || [ -z "$DOMAIN" ] || [ -z "$TITLE" ]; then
    echo "Usage: memory-extract.sh <type> <domain> <title>"
    echo "Types: rule | decision | business | product | discussion"
    exit 1
fi

case "$TYPE" in
    rule)
        FILE="$VAULT/rules/$DOMAIN.md"
        ;;
    decision)
        FILE="$VAULT/decisions/$DATE-$TITLE.md"
        ;;
    business)
        FILE="$VAULT/business/$DOMAIN.md"
        ;;
    product)
        FILE="$VAULT/product/$DOMAIN.md"
        ;;
    discussion)
        mkdir -p "$VAULT/discussions/$DOMAIN"
        FILE="$VAULT/discussions/$DOMAIN/$DATE-$TITLE.md"
        ;;
    *)
        echo "Unknown type: $TYPE"
        exit 1
        ;;
esac

if [ -f "$FILE" ]; then
    echo "File already exists: $FILE"
    echo "Edit it manually or choose a different name."
    exit 1
fi

# Copy template
TEMPLATE="$VAULT/$TYPE/template.md"
if [ -f "$TEMPLATE" ]; then
    sed "s/{{date}}/$DATE/g; s/{domain}/$DOMAIN/g; s/{Domain}/$DOMAIN/g; s/{aspect}/$DOMAIN/g; s/{topic}/$TITLE/g; s/{Decision Title}/$TITLE/g; s/{Topic}/$TITLE/g" "$TEMPLATE" > "$FILE"
    echo "Created: $FILE"
    echo "Edit it to fill in the content."
else
    echo "Template not found: $TEMPLATE"
    exit 1
fi
