#!/bin/bash
# Banana 提示词卡片快速添加工具
#
# 功能：
# 1. 快速创建新卡片的 Markdown 文件模板
# 2. 自动更新 banana/cards.yaml 配置文件
# 3. 提醒添加图片和后续操作
#
# 使用方式：
#   chmod +x scripts/add-card.sh
#   ./scripts/add-card.sh <card-id> "<title>" "<description>"
#
# 示例：
#   ./scripts/add-card.sh my-new-card "My New Card" "This is a great prompt"

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 参数检查
if [ $# -ne 3 ]; then
    echo -e "${RED}错误：参数数量不正确${NC}"
    echo ""
    echo "用法: $0 <card-id> \"<title>\" \"<description>\""
    echo ""
    echo "示例:"
    echo "  $0 my-prompt \"My Prompt\" \"This is my prompt description\""
    echo ""
    echo "参数说明:"
    echo "  card-id      : 卡片唯一标识符（kebab-case 格式，如 my-new-card）"
    echo "  title        : 卡片标题（如 My New Card）"
    echo "  description  : 卡片描述（简短说明）"
    exit 1
fi

CARD_ID=$1
TITLE=$2
DESCRIPTION=$3

# 文件路径
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
MD_FILE="$PROJECT_ROOT/banana/${CARD_ID}.md"
IMAGE_FILE="$PROJECT_ROOT/banana/images/${CARD_ID}.jpeg"
YAML_FILE="$PROJECT_ROOT/banana/cards.yaml"

echo -e "${BLUE}🍌 Banana 提示词卡片添加工具${NC}"
echo ""

# 检查文件是否已存在
if [ -f "$MD_FILE" ]; then
    echo -e "${RED}错误：Markdown 文件已存在: $MD_FILE${NC}"
    exit 1
fi

# 创建 Markdown 文件模板
cat > "$MD_FILE" <<EOF
[source]()

🍌 nano banana pro prompt

![${CARD_ID}-example](./images/${CARD_ID}.jpeg)

${DESCRIPTION}

--- Prompt ---

[在此填写英文提示词内容]

------

--- 提示词 ---

[在此填写中文提示词内容]

------
EOF

echo -e "${GREEN}✅ 已创建 Markdown 文件:${NC} banana/${CARD_ID}.md"

# 检查图片文件
if [ ! -f "$IMAGE_FILE" ]; then
    echo -e "${YELLOW}⚠️  请添加图片文件到:${NC} banana/images/${CARD_ID}.jpeg"
else
    echo -e "${GREEN}✅ 图片文件已存在${NC}"
fi

# 计算下一个 order 值
if [ -f "$YAML_FILE" ]; then
    # 统计当前有多少个卡片（通过 '  - id:' 行数）
    CARD_COUNT=$(grep -c "^  - id:" "$YAML_FILE" || echo "0")
    NEXT_ORDER=$((CARD_COUNT + 1))
else
    echo -e "${RED}错误：配置文件不存在: $YAML_FILE${NC}"
    exit 1
fi

# 更新 YAML 配置文件（在 cards 列表末尾，styling 配置之前插入）
# 找到 styling 配置的行号
STYLING_LINE=$(grep -n "^# 视觉样式配置" "$YAML_FILE" | cut -d: -f1)

if [ -z "$STYLING_LINE" ]; then
    # 如果没有 styling 配置，直接追加到文件末尾
    cat >> "$YAML_FILE" <<EOF

  - id: ${CARD_ID}
    title: ${TITLE}
    description: ${DESCRIPTION}
    image: banana/images/${CARD_ID}.jpeg
    link: banana/${CARD_ID}.md
    order: ${NEXT_ORDER}
EOF
else
    # 在 styling 配置之前插入
    INSERT_LINE=$((STYLING_LINE - 1))
    TEMP_FILE=$(mktemp)

    # 前半部分
    head -n "$INSERT_LINE" "$YAML_FILE" > "$TEMP_FILE"

    # 插入新卡片
    cat >> "$TEMP_FILE" <<EOF

  - id: ${CARD_ID}
    title: ${TITLE}
    description: ${DESCRIPTION}
    image: banana/images/${CARD_ID}.jpeg
    link: banana/${CARD_ID}.md
    order: ${NEXT_ORDER}

EOF

    # 后半部分（从 styling 配置开始）
    tail -n +$STYLING_LINE "$YAML_FILE" >> "$TEMP_FILE"

    # 替换原文件
    mv "$TEMP_FILE" "$YAML_FILE"
fi

echo -e "${GREEN}✅ 已更新配置文件:${NC} banana/cards.yaml"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}下一步操作：${NC}"
echo ""
echo -e "  1. ${YELLOW}添加图片${NC}"
echo -e "     将图片文件保存为: ${BLUE}banana/images/${CARD_ID}.jpeg${NC}"
echo ""
echo -e "  2. ${YELLOW}编辑提示词内容${NC}"
echo -e "     编辑文件: ${BLUE}banana/${CARD_ID}.md${NC}"
echo -e "     填写英文和中文提示词内容"
echo ""
echo -e "  3. ${YELLOW}重新生成 README.md${NC}"
echo -e "     运行: ${BLUE}python3 scripts/generate-cards.py > temp.html${NC}"
echo -e "     然后将生成的内容复制到 README.md"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "${GREEN}🎉 卡片创建成功！${NC}"
