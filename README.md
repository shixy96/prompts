# prompts

<!-- 卡片数据来源：banana/cards.yaml -->
<!-- 使用 scripts/generate-cards.py 自动生成以下内容 -->

## Banana 提示词快速浏览

<style>
:root {
  --card-primary: #0969da;
  --card-secondary: #8250df;
  --card-shadow-light: rgba(0, 0, 0, 0.08);
  --card-shadow-heavy: rgba(0, 0, 0, 0.15);
  --card-border: #e1e4e8;
  --card-hover-border: #0969da;
  --text-primary: #1f2328;
  --text-secondary: #656d76;
  --bg-white: #ffffff;
  --bg-surface: #f6f8fa;
  --radius-lg: 12px;
  --radius-md: 8px;
}

.card-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 24px;
  margin: 32px 0;
  padding: 0;
}

.prompt-card {
  position: relative;
  border: 1px solid var(--card-border);
  border-radius: var(--radius-lg);
  background: var(--bg-white);
  box-shadow: 0 4px 12px var(--card-shadow-light);
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  overflow: hidden;
}

.prompt-card::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  background: linear-gradient(90deg, var(--card-primary), var(--card-secondary));
  opacity: 0;
  transition: opacity 0.3s ease;
  z-index: 1;
}

.prompt-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px var(--card-shadow-heavy);
  border-color: var(--card-hover-border);
}

.prompt-card:hover::before {
  opacity: 1;
}

.prompt-card a {
  text-decoration: none;
  color: inherit;
  display: block;
}

.card-image-wrapper {
  position: relative;
  width: 100%;
  height: 200px;
  overflow: hidden;
  background: var(--bg-surface);
}

.card-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
  display: block;
  transition: transform 0.3s ease;
}

.prompt-card:hover .card-image {
  transform: scale(1.05);
}

.card-content {
  padding: 20px;
}

.card-title {
  margin: 0 0 12px 0;
  font-size: 18px;
  font-weight: 600;
  color: var(--text-primary);
  line-height: 1.4;
  transition: color 0.2s ease;
}

.prompt-card:hover .card-title {
  color: var(--card-primary);
}

.card-description {
  margin: 0;
  font-size: 14px;
  color: var(--text-secondary);
  line-height: 1.6;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .card-grid {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .card-image-wrapper {
    height: 180px;
  }
}

@media (min-width: 1200px) {
  .card-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}
</style>

<div class="card-grid">

<div class="prompt-card">
  <a href="banana/article-carton-image.md">
    <div class="card-image-wrapper">
      <img src="banana/images/article-carton-image.jpeg" alt="Article Carton Image" class="card-image">
    </div>
    <div class="card-content">
      <h3 class="card-title">Article Carton Image</h3>
      <p class="card-description">Convert your article/content to a cartoon-style infographic</p>
    </div>
  </a>
</div>

<div class="prompt-card">
  <a href="banana/city-weather-card.md">
    <div class="card-image-wrapper">
      <img src="banana/images/city-weather-card.jpeg" alt="City Weather Card" class="card-image">
    </div>
    <div class="card-content">
      <h3 class="card-title">City Weather Card</h3>
      <p class="card-description">Dynamically generate a current weather card based on a given city name</p>
    </div>
  </a>
</div>

<div class="prompt-card">
  <a href="banana/compan-3d.md">
    <div class="card-image-wrapper">
      <img src="banana/images/compan-3d.jpeg" alt="Company 3D" class="card-image">
    </div>
    <div class="card-content">
      <h3 class="card-title">Company 3D</h3>
      <p class="card-description">Isometric Miniature Stock Scene</p>
    </div>
  </a>
</div>

<div class="prompt-card">
  <a href="banana/content-infographic.md">
    <div class="card-image-wrapper">
      <img src="banana/images/content-infographic.jpeg" alt="Content Infographic" class="card-image">
    </div>
    <div class="card-content">
      <h3 class="card-title">Content Infographic</h3>
      <p class="card-description">Create an infographic based on the input content</p>
    </div>
  </a>
</div>

<div class="prompt-card">
  <a href="banana/hand-drawn-infographic-card.md">
    <div class="card-image-wrapper">
      <img src="banana/images/hand-drawn-infographic-card.jpeg" alt="Hand Drawn Infographic Card" class="card-image">
    </div>
    <div class="card-content">
      <h3 class="card-title">Hand Drawn Infographic Card</h3>
      <p class="card-description">Create a hand-drawn style infographic card for a topic</p>
    </div>
  </a>
</div>

<div class="prompt-card">
  <a href="banana/crayon-travel-journal-Illustration.md">
    <div class="card-image-wrapper">
      <img src="banana/images/crayon-travel-journal-Illustration.jpeg" alt="Crayon Travel Journal Illustration" class="card-image">
    </div>
    <div class="card-content">
      <h3 class="card-title">Crayon Travel Journal Illustration</h3>
      <p class="card-description">Kids' Crayon Travel Journal Illustration Prompt</p>
    </div>
  </a>
</div>

</div>
