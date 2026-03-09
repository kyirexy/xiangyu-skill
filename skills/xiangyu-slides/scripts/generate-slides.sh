#!/bin/bash
# Xiangyu Slides Generator Script

# 配置（环境变量优先）
API_URL="${XIANGYU_API_URL:-http://localhost:3007}"
API_KEY="${XIANGYU_API_KEY:-}"

# 颜色
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# 检查参数
if [ $# -lt 1 ]; then
    echo "用法: $0 <主题> [用途] [长度] [风格]"
    echo ""
    echo "参数:"
    echo "  主题    - 演示文稿的主题（必需）"
    echo "  用途    - teaching|conference|pitch|internal (默认: teaching)"
    echo "  长度    - short|medium|long (默认: medium)"
    echo "  风格    - 风格ID (默认: bold-signal)"
    echo ""
    echo "示例:"
    echo "  $0 '后羿射日' teaching medium bold-signal"
    echo "  $0 'AI发展趋势' conference short electric-studio"
    exit 1
fi

TOPIC="$1"
PURPOSE="${2:-teaching}"
LENGTH="${3:-medium}"
STYLE="${4:-bold-signal}"

# 构建请求
PAYLOAD=$(cat <<EOF
{
  "topic": "$TOPIC",
  "purpose": "$PURPOSE",
  "length": "$LENGTH",
  "style": "$STYLE"
}
EOF
)

echo -e "${BLUE}╔══════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Xiangyu Slides Generator        ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════╝${NC}"
echo ""
echo -e "${YELLOW}正在生成演示文稿...${NC}"
echo -e "  ${GREEN}主题:${NC} $TOPIC"
echo -e "  ${GREEN}用途:${NC} $PURPOSE"
echo -e "  ${GREEN}长度:${NC} $LENGTH"
echo -e "  ${GREEN}风格:${NC} $STYLE"
echo ""

# 调用 API
if [ -n "$API_KEY" ]; then
    echo -e "${YELLOW}使用 API Key: ${API_KEY:0:10}...${NC}"
    RESPONSE=$(curl -s -X POST "$API_URL/api/generate" \
        -H "Content-Type: application/json" \
        -H "Authorization: Bearer $API_KEY" \
        -d "$PAYLOAD")
else
    echo -e "${YELLOW}本地开发模式（无 API Key）${NC}"
    RESPONSE=$(curl -s -X POST "$API_URL/api/generate" \
        -H "Content-Type: application/json" \
        -d "$PAYLOAD")
fi

# 检查响应
if echo "$RESPONSE" | grep -q '"success":true'; then
    echo -e "${GREEN}✓ 生成成功!${NC}"

    # 提取标题
    TITLE=$(echo "$RESPONSE" | grep -o '"title":"[^"]*"' | head -1 | sed 's/"title":"//;s/"$//')
    echo -e "  ${GREEN}标题:${NC} $TITLE"

    # 提取使用统计
    USAGE=$(echo "$RESPONSE" | grep -o '"used":[0-9]*,"limit":[0-9]*' | head -1)
    if [ -n "$USAGE" ]; then
        echo -e "  ${GREEN}使用:${NC} $USAGE"
    fi

    # 保存文件
    FILENAME=$(echo "$TOPIC" | tr ' ' '-' | tr -d '[:punct:]' | tr '[:upper:]' '[:lower:]')
    if [ -z "$FILENAME" ]; then
        FILENAME="presentation"
    fi

    # 提取完整 HTML
    HTML_CONTENT=$(echo "$RESPONSE" | grep -o '"html":"[^}]*}' | sed 's/"html":"//;s/"}$//' | head -c -1)

    if [ -n "$HTML_CONTENT" ]; then
        # 解码 HTML（移除转义）
        echo "$HTML_CONTENT" > "${FILENAME}.tmp"

        # 简单处理：直接写入
        echo "$RESPONSE" | python3 -c "
import sys, json, re
data = json.load(sys.stdin)
html = data.get('html', '')
# 移除 JSON 转义
html = html.replace('\\\\n', '\n').replace('\\\\/', '/').replace('\\\\\"', '\"')
print(html)
" > "${FILENAME}.html" 2>/dev/null

        if [ -f "${FILENAME}.html" ]; then
            rm -f "${FILENAME}.tmp"
            echo -e "${GREEN}✓ 文件已保存: ${FILENAME}.html${NC}"
        else
            # 备用方法：直接提取
            echo "$RESPONSE" | sed 's/.*"html":"//' | sed 's/"}}$//' > "${FILENAME}.html"
            echo -e "${GREEN}✓ 文件已保存: ${FILENAME}.html${NC}"
        fi
    else
        echo -e "${RED}✗ 无法提取 HTML 内容${NC}"
    fi

    # 打开浏览器
    if [ -f "${FILENAME}.html" ]; then
        echo -e "${YELLOW}正在打开预览...${NC}"
        case "$(uname -s)" in
            Darwin) open "${FILENAME}.html" ;;
            Linux) xdg-open "${FILENAME}.html" ;;
            MINGW*|CYGWIN*) start "${FILENAME}.html" ;;
        esac
    fi

else
    ERROR=$(echo "$RESPONSE" | grep -o '"error":"[^"]*"' | sed 's/"error":"//;s/"$//')
    echo -e "${RED}✗ 生成失败: $ERROR${NC}"

    # 检查是否是限额问题
    if echo "$RESPONSE" | grep -q "limit"; then
        LIMIT=$(echo "$RESPONSE" | grep -o '"limit":[0-9]*' | sed 's/"limit"://')
        USED=$(echo "$RESPONSE" | grep -o '"used":[0-9]*' | sed 's/"used"://')
        echo -e "${YELLOW}已使用: $USED / $LIMIT${NC}"
        echo -e "${YELLOW}升级: https://xiangyu-slides.com/pricing${NC}"
    fi

    exit 1
fi
