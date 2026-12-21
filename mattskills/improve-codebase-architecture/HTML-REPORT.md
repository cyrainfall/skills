# HTML 报告格式

架构评审被渲染为操作系统临时目录中的单个自包含 HTML 文件。Tailwind 和 Mermaid 都来自 CDN。Mermaid 能可靠地处理图状示意图；手工搭建的 div 和内联 SVG 处理更具编辑设计感的视觉元素（体量图、剖面图）。两者混用：不要凡事都依赖 Mermaid，它会开始显得千篇一律。

## 脚手架

```html
<!doctype html>
<html lang="zh-CN">
  <head>
    <meta charset="utf-8" />
    <title>{{repo name}} 的架构评审</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script type="module">
      import mermaid from "https://cdn.jsdelivr.net/npm/mermaid@11/dist/mermaid.esm.min.mjs";
      mermaid.initialize({ startOnLoad: true, theme: "neutral", securityLevel: "loose" });
    </script>
    <style>
      /* 为 Tailwind 覆盖得不够干净的东西准备的一小层自定义样式：
         虚线接缝、带手绘感的箭头头部等。 */
      .seam { stroke-dasharray: 4 4; }
      .leak { stroke: #dc2626; }
      .deep { background: linear-gradient(135deg, #0f172a, #1e293b); }
    </style>
  </head>
  <body class="bg-stone-50 text-slate-900 font-sans">
    <main class="max-w-5xl mx-auto px-6 py-12 space-y-12">
      <header>...</header>
      <section id="candidates" class="space-y-10">...</section>
      <section id="top-recommendation">...</section>
    </main>
  </body>
</html>
```

## 页眉

仓库名、日期，以及一个紧凑的图例：实线方框 = 模块，虚线 = 接缝，红色箭头 = 泄漏，粗深色方框 = 深模块。不要引言段落。直接进入候选方案。

## 候选卡片

示意图承担主要分量。文字要稀疏、平实，并毫无架子地使用术语表（来自 `codebase-design` 技能）中的术语。

每个候选方案是一个 `<article>`：

- **标题（Title）**：简短，点出这次深化（例如“合并 Order 接收入口管线”）。
- **徽章行（Badge row）**：推荐力度（`Strong` = 翠绿色，`Worth exploring` = 琥珀色，`Speculative` = 石板灰），外加一个依赖类别标签（`in-process`、`local-substitutable`、`ports & adapters`、`mock`）。
- **文件（Files）**：等宽字体列表，`font-mono text-sm`。
- **前后对比图（Before / After diagram）**：核心部分。两栏，左右并排。见下文模式。
- **问题（Problem）**：一句话。哪里让人难受。
- **解决方案（Solution）**：一句话。改变什么。
- **收益（Wins）**：要点列表，每条不超过 6 个词。例如“测试只命中一个接口”“定价逻辑不再泄漏”“删掉 4 个浅包装器”。
- **ADR 提示块（ADR callout）**（如适用）：琥珀色调方框中的一行字。

不要大段解释性文字。如果示意图需要一段话才能被理解，就重画示意图。

## 图示模式

挑选适合该候选方案的模式。混合使用。不要让每张图看起来都一样。多样性本身就是重点的一部分。

### Mermaid 图（处理依赖 / 调用流的主力）

当要点是“X 调用 Y，Y 调用 Z，看看这团乱麻”时，使用 Mermaid 的 `flowchart` 或 `graph`。把它包进一件 Tailwind 风格的卡片里，以免显得像是空降而来。用 classDef 给泄漏边着色为红色，给深模块着色为深色。时序图很适合表达“之前：6 次往返；之后：1 次。”

```html
<div class="rounded-lg border border-slate-200 bg-white p-4">
  <pre class="mermaid">
    flowchart LR
      A[OrderHandler] --> B[OrderValidator]
      B --> C[OrderRepo]
      C -.leak.-> D[PricingClient]
      classDef leak stroke:#dc2626,stroke-width:2px;
      class C,D leak
  </pre>
</div>
```

### 手工搭建的方框与箭头（当 Mermaid 的布局跟你作对时）

模块是带边框和标签的 `<div>`。箭头是绝对定位在相对定位容器上的内联 SVG `<line>` 或 `<path>` 元素。当你希望“之后”的图感觉像是一个带粗边框的深模块、内部是灰掉的细节时，就用这一种，因为 Mermaid 无法用恰当的视觉分量渲染出那种效果。

### 剖面图（适合分层造成的浅薄）

把水平色带（`h-12 border-l-4`）叠起来，展示一次调用穿过的各层。之前：6 层薄薄的层，每层什么都不干。之后：1 条粗色带，标注合并后的职责。

### 体量图（适合“接口和实现一样宽”）

每个模块两个矩形：一个表示接口的表面积，一个表示实现。之前：接口矩形几乎和实现矩形一样高（浅）。之后：接口矩形很矮，实现矩形很高（深）。

### 调用图折叠

之前：函数调用树渲染为嵌套的方框。之后：同一棵树折叠成一个方框，如今已变成内部的调用在其中以淡化的方式显示。

## 样式指南

- 偏向编辑设计感，而不是企业仪表盘。留白要慷慨。标题可选择衬线字体（`font-serif` 与 stone/slate 配色搭配效果很好）。
- 节制用色：一个强调色（翠绿或靛蓝），加上用于泄漏的红色和用于警告的琥珀色。
- 让示意图高度保持在约 320px，这样前后对比可以舒适地并排显示而无需滚动。
- 示意图内的模块标签使用 `text-xs uppercase tracking-wider`，让它们读起来像原理图，而不是 UI。
- 仅有的脚本是 Tailwind CDN 和 Mermaid ESM 导入。除此之外报告是静态的：没有应用代码，没有超出 Mermaid 自身渲染的交互。

## 首要推荐一节

一张更大的卡片。候选方案名称，一句话说明为什么，指向其卡片的锚点链接。仅此而已。

## 语气

平实的语言，简洁，但架构名词和动词直接取自 `codebase-design` 技能。简洁不是跑偏的借口。

**严格使用：** module、interface、implementation、depth、deep、shallow、seam、adapter、leverage、locality。

**绝不替换为：** component、service、unit（用于 module）· API、signature（用于 interface）· boundary（用于 seam）· layer、wrapper（用于 module，当你想说 module 时）。

**符合这种风格的措辞：**

- “Order 接收入口模块是浅的：接口几乎与实现等价。”
- “定价逻辑跨越接缝向外泄漏。”
- “深化：一个接口，一处可测试。”
- “两个适配器足以证明接缝的必要性：生产环境用 HTTP，测试环境用内存实现。”

**收益要点**用术语表的词汇点明所得：*“局部性：bug 集中在一个模块里”*、*“杠杆效应：一个接口，N 个调用点”*、*“接口缩小；实现吸收了那些包装器”*。不要写*“更易于维护”*或*“代码更干净”*，因为这些术语不在术语表中，配不上它们的位置。

不要含糊其辞，不要清嗓子式开场，不要“值得一提的是……”。如果一句话可以成为要点，就把它做成要点。如果一条要点可以删掉，就删掉。如果一个术语不在 `codebase-design` 的术语表中，先找一个在表中的，而不是发明新的。
