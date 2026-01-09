#!/usr/bin/env python3
"""
Banana 提示词卡片 HTML 生成脚本

功能：
1. 读取 banana/cards.yaml 配置文件
2. 生成现代化的卡片 HTML 代码
3. 验证图片文件是否存在
4. 输出完整的 HTML（包括 CSS 样式）

使用方式：
    python scripts/generate-cards.py

输出：
    完整的 HTML 代码（可直接复制到 README.md）
"""

import yaml
import sys
from pathlib import Path


def load_config():
    """加载配置文件"""
    config_path = Path(__file__).parent.parent / "banana" / "cards.yaml"

    if not config_path.exists():
        print(f"错误：配置文件不存在: {config_path}", file=sys.stderr)
        sys.exit(1)

    with open(config_path, 'r', encoding='utf-8') as f:
        return yaml.safe_load(f)


def validate_card(card, base_path):
    """验证卡片配置的完整性"""
    required_fields = ['id', 'title', 'description', 'image', 'link']
    missing_fields = [field for field in required_fields if field not in card]

    if missing_fields:
        print(f"警告：卡片 '{card.get('id', 'unknown')}' 缺少字段: {', '.join(missing_fields)}", file=sys.stderr)
        return False

    # 检查图片文件是否存在
    image_path = base_path / card['image']
    if not image_path.exists():
        print(f"警告：图片文件不存在: {card['image']}", file=sys.stderr)

    # 检查 Markdown 文件是否存在
    md_path = base_path / card['link']
    if not md_path.exists():
        print(f"警告：Markdown 文件不存在: {card['link']}", file=sys.stderr)

    return True


def generate_card_html(card):
    """生成单个卡片的 HTML（表格单元格版本，兼容 GitHub）"""
    return f'''    <td width="33%" valign="top" align="center">
      <a href="{card['link']}">
        <img src="{card['image']}" alt="{card['title']}" width="100%">
      </a>
      <br>
      <b>{card['title']}</b>
      <br>
      <sub>{card['description']}</sub>
    </td>'''


def generate_html(config):
    """生成完整的 HTML（使用表格布局，兼容 GitHub）"""
    base_path = Path(__file__).parent.parent
    cards = config.get('cards', [])

    # 按 order 字段排序
    cards_sorted = sorted(cards, key=lambda x: x.get('order', 999))

    # 验证所有卡片
    valid_cards = []
    for card in cards_sorted:
        if validate_card(card, base_path):
            valid_cards.append(card)

    if not valid_cards:
        print("错误：没有有效的卡片配置", file=sys.stderr)
        sys.exit(1)

    # 每行显示的列数（可以从配置读取，默认 3）
    columns_per_row = config.get('styling', {}).get('columns_per_row', 3)

    # 生成表格行
    rows_html = []
    for i in range(0, len(valid_cards), columns_per_row):
        row_cards = valid_cards[i:i + columns_per_row]
        cards_html = '\n'.join([generate_card_html(card) for card in row_cards])
        rows_html.append(f'  <tr>\n{cards_html}\n  </tr>')

    table_html = '\n'.join(rows_html)

    # 组合最终 HTML
    output = f'''## Banana 提示词快速浏览

<!-- 卡片数据来源：banana/cards.yaml -->
<!-- 使用 scripts/generate-cards.py 自动生成 -->

<table>
{table_html}
</table>'''

    return output


def main():
    """主函数"""
    try:
        # 加载配置
        config = load_config()

        # 生成 HTML
        html = generate_html(config)

        # 输出到标准输出
        print(html)

        # 输出统计信息到标准错误（不干扰 HTML 输出）
        card_count = len(config.get('cards', []))
        print(f"\n✅ 成功生成 {card_count} 个卡片的 HTML 代码", file=sys.stderr)
        print("💡 提示：将上述 HTML 复制到 README.md 中替换现有的卡片区域", file=sys.stderr)

    except Exception as e:
        print(f"错误：{e}", file=sys.stderr)
        sys.exit(1)


if __name__ == '__main__':
    main()
