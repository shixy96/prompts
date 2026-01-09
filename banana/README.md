# Banana 提示词卡片系统使用指南

本文档说明如何维护和扩展 Banana 提示词卡片系统。

## 📁 文件结构

```
prompts/
├── banana/
│   ├── cards.yaml              # 卡片配置文件（唯一数据源）
│   ├── *.md                    # 提示词内容文件
│   ├── images/                 # 卡片预览图片
│   │   └── *.jpeg
│   └── README.md               # 本文档
├── scripts/
│   ├── generate-cards.py       # HTML 生成脚本
│   └── add-card.sh             # 快速添加卡片工具
└── README.md                   # 主展示页面
```

## 🎯 核心概念

### 配置驱动架构

所有卡片的元数据（标题、描述、图片路径等）都存储在 `banana/cards.yaml` 配置文件中。这是系统的**唯一数据源**（Single Source of Truth）。

**优势**：
- 修改卡片信息只需编辑配置文件
- 避免重复和不一致
- 便于批量管理和验证

### 自动化生成

通过 `scripts/generate-cards.py` 脚本，可以从配置文件自动生成 README.md 中的卡片 HTML 代码。

**优势**：
- 零人工错误
- 统一的视觉风格
- 快速更新

**技术实现**：
- 使用内联样式（inline styles）替代 CSS 类
- 使用 CSS Grid 布局（`display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr))`）
- 移除了媒体查询和伪类（:hover、::before 等）

### GitHub Markdown 限制

⚠️ **重要提示**：GitHub Markdown 对某些 CSS 属性的支持有限。

**本系统采用的策略**：
- ✅ 使用内联样式（`style` 属性）
- ✅ 使用 CSS Grid 自动填充布局（`auto-fill`）
- ✅ 保留所有基础视觉效果（边框、圆角、阴影等）
- ❌ 移除 `:hover` 伪类和 `::before`/`::after` 伪元素
- ❌ 移除媒体查询（`@media`）

**注意**：GitHub 可能会过滤某些 CSS 属性（如 `display: grid`），但在支持完整 HTML/CSS 的环境中（如 VS Code 预览、本地 Markdown 渲染器）可以正常显示。

---

## ➕ 如何添加新卡片

### 方法一：使用自动化脚本（推荐）

**步骤 1：运行添加脚本**

```bash
cd /Users/shixy/Desktop/prompt/prompts
./scripts/add-card.sh <card-id> "<标题>" "<描述>"
```

**示例**：

```bash
./scripts/add-card.sh business-card "Business Card" "Create professional business card designs"
```

**脚本会自动完成**：
- ✅ 创建 `banana/business-card.md` 模板文件
- ✅ 更新 `banana/cards.yaml` 配置文件
- ✅ 提示后续操作步骤

**步骤 2：添加图片**

将卡片的预览图片保存为：
```
banana/images/<card-id>.jpeg
```

**图片要求**：
- 格式：JPEG 或 PNG
- 尺寸：建议 800x600 或更高
- 大小：< 5MB
- 命名：与 `card-id` 完全一致

**步骤 3：编辑提示词内容**

编辑 `banana/<card-id>.md` 文件，填写英文和中文提示词内容。

**步骤 4：重新生成 README**

```bash
python3 scripts/generate-cards.py > temp.html
```

然后将 `temp.html` 中的内容复制到 `README.md` 中，替换现有的卡片区域。

---

### 方法二：手动添加

如果不想使用脚本，也可以手动添加卡片。

**步骤 1：创建 Markdown 文件**

在 `banana/` 目录创建新文件，如 `business-card.md`，内容模板：

```markdown
[source]()

🍌 nano banana pro prompt

![business-card-example](./images/business-card.jpeg)

Create professional business card designs

--- Prompt ---

[英文提示词内容]

------

--- 提示词 ---

[中文提示词内容]

------
```

**步骤 2：添加图片**

将图片保存为 `banana/images/business-card.jpeg`

**步骤 3：更新配置文件**

编辑 `banana/cards.yaml`，在 `cards` 列表中添加：

```yaml
  - id: business-card
    title: Business Card
    description: Create professional business card designs
    image: banana/images/business-card.jpeg
    link: banana/business-card.md
    order: 7  # 下一个序号
```

**步骤 4：生成 HTML**

运行：
```bash
python3 scripts/generate-cards.py > temp.html
```

复制生成的内容到 README.md。

---

## ✏️ 如何修改现有卡片

### 修改卡片信息（标题、描述等）

直接编辑 `banana/cards.yaml` 文件，找到对应的卡片配置，修改相应字段。

**示例**：修改 `city-weather-card` 的描述

```yaml
  - id: city-weather-card
    title: City Weather Card
    description: 新的描述内容  # 修改这里
    image: banana/images/city-weather-card.jpeg
    link: banana/city-weather-card.md
    order: 2
```

修改后，重新运行生成脚本更新 README.md。

### 修改提示词内容

直接编辑对应的 `.md` 文件，如 `banana/city-weather-card.md`。

### 替换图片

用新图片覆盖 `banana/images/<card-id>.jpeg` 文件即可。

注意保持文件名不变，或同时更新配置文件中的 `image` 字段。

---

## 🔄 更新流程

当你修改了配置文件或添加了新卡片后，需要重新生成 README.md 中的卡片 HTML。

### 完整更新步骤

```bash
# 1. 确保在项目根目录
cd /Users/shixy/Desktop/prompt/prompts

# 2. 运行生成脚本
python3 scripts/generate-cards.py > temp.html

# 3. 查看生成的内容
cat temp.html

# 4. 复制到 README.md
# 打开 README.md，找到卡片区域（从 "## Banana 提示词快速浏览" 开始）
# 用 temp.html 的内容替换

# 5. 清理临时文件
rm temp.html

# 6. 验证效果
# 在 VS Code 中打开 README.md，使用 Markdown 预览功能查看效果
```

---

## 🎨 配置文件说明

### cards.yaml 结构

```yaml
# 卡片列表
cards:
  - id: unique-card-id           # 唯一标识符（kebab-case）
    title: Card Title             # 卡片标题
    description: Card description # 卡片描述（简短说明）
    image: banana/images/xxx.jpeg # 图片相对路径
    link: banana/xxx.md           # Markdown 文件相对路径
    order: 1                      # 显示顺序（数字越小越靠前）

# 视觉样式配置（可选，用于未来扩展）
styling:
  grid_columns: 3                 # 每行显示卡片数量
  card_gap: 24px                  # 卡片间距
  border_radius: 12px             # 圆角大小
  image_height: 200px             # 图片高度
```

### 字段说明

| 字段 | 必填 | 说明 |
|------|------|------|
| `id` | ✅ | 卡片唯一标识符，建议使用 kebab-case 格式（如 `my-new-card`） |
| `title` | ✅ | 卡片标题，显示在 UI 上 |
| `description` | ✅ | 卡片描述，简短说明（1-2 句话） |
| `image` | ✅ | 图片相对路径，相对于项目根目录 |
| `link` | ✅ | Markdown 文件相对路径，相对于项目根目录 |
| `order` | ⭕ | 显示顺序，数字越小越靠前（可选，默认按配置文件顺序） |

---

## 🛠️ 脚本使用说明

### generate-cards.py

**功能**：从配置文件生成卡片 HTML 代码（使用 grid 布局和内联样式）

**使用方式**：

```bash
# 输出到标准输出
python3 scripts/generate-cards.py

# 保存到文件
python3 scripts/generate-cards.py > output.html

# 查看帮助信息
python3 scripts/generate-cards.py --help
```

**脚本会**：
- 读取 `banana/cards.yaml` 配置
- 验证文件完整性（检查图片和 Markdown 文件是否存在）
- 生成使用内联样式的 HTML 代码
- 使用 CSS Grid 自动填充布局（`repeat(auto-fill, minmax(280px, 1fr))`）
- 输出警告信息（如文件缺失）

**技术细节**：
- 所有样式通过 `style` 属性内联
- 不使用 CSS 类或 `<style>` 标签
- 使用 CSS Grid 实现响应式布局
- 移除了伪类和媒体查询

---

### add-card.sh

**功能**：快速创建新卡片

**使用方式**：

```bash
./scripts/add-card.sh <card-id> "<标题>" "<描述>"
```

**参数**：
1. `card-id`：卡片唯一标识符（kebab-case 格式）
2. `title`：卡片标题
3. `description`：卡片描述

**示例**：

```bash
./scripts/add-card.sh ai-poster "AI Poster" "Generate stunning AI-powered posters"
```

**脚本会**：
- 创建 Markdown 文件模板
- 更新 `cards.yaml` 配置
- 提示后续操作步骤

---

## ❓ 常见问题

### Q: 为什么修改了配置文件但 README 没有变化？

**A**: 配置文件只是数据源，你需要运行 `generate-cards.py` 脚本重新生成 HTML，然后手动更新 README.md。

---

### Q: 如何调整卡片显示顺序？

**A**: 修改配置文件中卡片的 `order` 字段，数字越小越靠前。也可以直接调整卡片在配置文件中的顺序。

---

### Q: 为什么卡片没有 hover 动画效果？

**A**: 为了兼容 GitHub Markdown 的限制，我们移除了所有 `:hover` 伪类和动画效果。保留了边框、圆角、阴影等静态视觉效果。

如果需要完整的动画效果，可以：
1. 在支持完整 CSS 的环境中查看（VS Code、本地 Markdown 渲染器等）
2. 创建独立的 GitHub Pages 页面（支持完整 CSS）

---

### Q: GitHub 上卡片布局显示不正确怎么办？

**A**: GitHub 可能会过滤 `display: grid` 等某些 CSS 属性。如果卡片在 GitHub 上显示为垂直列表而非网格，这是预期行为。

本地或其他支持完整 CSS 的环境中会正常显示为网格布局。如果需要在 GitHub 上显示网格效果，可以考虑：
1. 使用 `<table>` 布局替代（修改生成脚本）
2. 将卡片渲染为图片并使用图片映射

---

### Q: 可以自定义卡片样式吗？

**A**: 可以！编辑 `scripts/generate-cards.py` 文件中的 `generate_card_html()` 函数，修改内联样式。

常用的可修改样式包括：
- 卡片边框：`border: 1px solid #e1e4e8`
- 圆角大小：`border-radius: 12px`
- 阴影效果：`box-shadow: 0 4px 12px rgba(0,0,0,0.08)`
- 卡片间距：在容器的 `gap: 24px` 中调整
- 图片高度：`height: 200px`
- 文字颜色和大小

---

### Q: 图片格式有什么要求？

**A**:
- **格式**：建议使用 JPEG（`.jpeg` 或 `.jpg`），也支持 PNG
- **尺寸**：建议 800x600 或更高分辨率
- **大小**：< 5MB（考虑加载速度）
- **命名**：必须与 `card-id` 一致

---

### Q: 可以批量添加卡片吗？

**A**: 可以！直接编辑 `banana/cards.yaml` 文件，添加多个卡片配置，然后一次性运行生成脚本。

---

### Q: 生成脚本报错怎么办？

**A**: 常见错误原因：
1. **配置文件格式错误**：检查 YAML 语法是否正确（注意缩进）
2. **图片文件缺失**：脚本会提示哪些文件不存在
3. **Python 依赖缺失**：确保安装了 `pyyaml` 库（`pip install pyyaml`）

---

### Q: 如何删除卡片？

**A**:
1. 从 `banana/cards.yaml` 中删除对应的卡片配置
2. 删除对应的 `.md` 文件和图片文件（可选）
3. 重新运行生成脚本更新 README.md

---

### Q: 可以自定义卡片样式吗？

**A**: 可以！编辑 `scripts/generate-cards.py` 文件中的 `generate_css()` 函数，修改 CSS 样式。

---

## 📚 最佳实践

### 命名规范

1. **card-id**：使用 kebab-case 格式，如 `city-weather-card`
2. **文件名**：与 `card-id` 保持一致
3. **图片命名**：与 `card-id` 完全一致

### 提示词内容

1. **结构一致**：所有提示词文件使用统一的模板结构
2. **双语支持**：提供英文和中文两个版本
3. **添加来源**：在 `[source]()` 中标注提示词来源链接

### 图片质量

1. **高清晰度**：建议至少 800x600 分辨率
2. **统一比例**：保持卡片图片的宽高比一致（如 4:3 或 16:9）
3. **文件优化**：使用图片压缩工具减小文件大小

### 版本控制

1. **提交前验证**：确保生成脚本运行成功，无警告
2. **原子提交**：配置文件、Markdown 文件、图片一起提交
3. **有意义的提交信息**：如 `feat: add business-card prompt`

---

## 🎯 下一步

- 添加更多提示词卡片
- 考虑引入分类/标签系统
- 开发静态网站版本
- 添加搜索功能

---

**最后更新**：2025-01-08
**维护者**：Banana Prompts Team
