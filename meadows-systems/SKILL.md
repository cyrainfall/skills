---
name: meadows-systems
description: "Knowledge base from 《系统之美》(Thinking in Systems) by 德内拉·梅多斯 (Donella Meadows). Use when the user wants to see a system as 目标—要素—连接 (purpose, elements, interconnections), map feedback loops, explain why a system behaves as it does, diagnose systemic traps (政策阻力、公地悲剧、目标侵蚀、竞争升级、富者愈富、转嫁负担、规避规则、目标错位), find leverage points, or apply systems thinking to organizations, products, policy, or daily problems. Keywords: 系统思考, 系统之美, 存量流量, 反馈回路, 增强回路, 调节回路, 系统基模, 杠杆点, systems thinking, stock and flow, feedback loop, archetype, leverage point."
---

<!-- argument-hint: [topic, framework name, chapter number, or a description of a system to map] -->

# 系统之美（Thinking in Systems）
**Author**: 德内拉·梅多斯（Donella J. Meadows），邱昭良 译 | **Pages**: ~26 spine items / 14.5 万字 | **Chapters**: 引言 + 7 章 + 附录 | **Generated**: 2026-12-21

## How to Use This Skill

- **Without arguments** — load the core frameworks below for reference.
- **With a system to analyze**（例如"帮我看一下我们团队的士气系统""分析一下这个产品的增长为什么停滞"）— follow the **五步法** in [system-maps.md](system-maps.md) §8: 列存量 → 画流量 → 连信息成回路 → 从行为推目标 → 扫杠杆点。输出一张 Mermaid 结构图 + 要素 / 连接 / 目标三栏说明 + 行为解释 + 可选杠杆点。
- **With a topic** — ask about `延迟`, `公地悲剧`, `杠杆点` etc.; I read the relevant chapter first.
- **With a chapter** — ask for `ch05`; I load that file.
- **Browse** — ask "what chapters do you have?" or "show me the system maps".

**Grounding rule**: framework names, counts and examples come from the chapter files, which are grounded in the book. 64 source images (all stock-flow diagrams) were not extracted; every diagram in this skill is rebuilt from the book's prose and labelled as such.

---

## Core Frameworks & Mental Models

### 1. 系统三要件：要素、连接、目标（ch01）
一个系统 = 相互连接的要素 + 能实现某个目标 → 整体大于部分之和。
- **要素**最显眼却最不重要（换光所有球员仍是一支球队）；**连接**（物质流、信息流、规则）一变系统就大变；**目标**最隐蔽却最关键，且只能从实际行为推断（政府宣称环保却只拨很少的钱，目标就不是环保）。
- 用法：想改变系统，按 目标 > 连接 > 要素 的顺序找干预点；只有当换要素会连带改规则或目标（如换领导人）时要素才重要。

### 2. 存量、流量与两种回路（ch01）
- **存量**是历史记录，变化慢 → 延迟、缓存、减震器、动量；因为它，流入与流出可以暂时失衡。
- 增加存量有两条路：加大流入或减小流出——人们天生只盯流入。
- **调节回路（B）**：寻的、稳定、抵制变革；**增强回路（R）**：自我强化、指数增长或加速崩溃。翻倍时间 ≈ 70 ÷ 增长率。
- 持续一致的行为 = 一定存在回路。问："如果 A 引起 B，B 是否也引起 A？"

### 3. 五种基本动物（ch02）
两个制衡调节回路（温控器）→ 带误差的目标逼近；R+B（人口 / 经济）→ 增长 / 衰退 / 稳定 / 波动；调节 + 延迟（库存）→ 振荡，且**放慢反应比加快更有效**；资本 + 不可再生资源（石油）→ 达峰后衰落，储量翻番只换 14 年；资本 + 可再生资源（渔业）→ 平衡 / 振荡 / 崩溃。**结构相同，行为就相似。**

### 4. 三大特征（ch03）
**适应力**来自多样、冗余、可修复的回路（恒定 ≠ 适应力）；**自组织**让复杂结构生于简单规则（保护多样性与实验）；**层次性**要求层级内部连接强于层级之间、上层服务下层，既防次优化也防过度中央控制。

### 5. 六大障碍（ch04）
所有知识都是模型。别停在事件层（事件 → 行为 → 结构）；世界是非线性的；边界由问题决定（云不是真边界）；瓶颈随成长转移（最小因子定律）；每个存量都是延迟（估计 × 3）；每个角色都是有限理性的——换人在同一位置结果相同，要改的是信息、激励与目标。

### 6. 八大陷阱与对策（ch05）
政策阻力 → 更大的共同目标；公地悲剧 → 修复资源与使用之间的反馈；目标侵蚀 → 绝对 / 历史最佳标准；竞争升级 → 单方让步或引入调节回路；富者愈富 → 校正竞技场规则；转嫁负担 / 上瘾 → 预防，增强系统自愈后退出；规避规则 → 把规避当反馈重设规则；目标错位 → 用真正福利定义指标。**陷阱即机会：结构可改，无需指责。**

### 7. 十二级杠杆点（ch06，效力递增）
12 参数 → 11 缓冲器 → 10 存量—流量结构 → 9 时间延迟 → 8 调节回路 → 7 增强回路 → 6 信息流 → 5 规则 → 4 自组织 → 3 目标 → 2 社会范式 → 1 超越范式。杠杆点违反直觉：找得到，却常推错方向（世界模型的杠杆是增长，方向是放慢）。延迟无法消除时，放慢增长最具杠杆作用。

### 8. 与系统共舞（ch07）
系统不可预测、不可控制，但可被想象、设计和重构。先观察节拍再干预；心智模式见光；不扭曲信息；关注重要而非易衡量；政策自带反馈（《蒙特利尔议定书》）；追求整体利益；聆听系统；界定职责（内在责任）；谦逊学习、拥抱失误；庆祝复杂性；扩展时间与关切；不降低善的标准。

---

## Chapter Index

| # | Title | Key Frameworks |
|---|-------|----------------|
| [ch00](chapters/ch00-introduction.md) | 引言 系统多棱镜（含译者导读） | 机灵鬼原理、归罪于外、系统基模、系统思考缺乏症 |
| [ch01](chapters/ch01-foundations.md) | 系统之基础 | 三要件、存量 / 流量、调节回路、增强回路、翻倍时间 |
| [ch02](chapters/ch02-system-zoo.md) | 系统大观园 | 五种基本系统、主导地位转换、时间延迟、成长上限 |
| [ch03](chapters/ch03-three-properties.md) | 系统之美：3 大特征 | 适应力、自组织、层次性、次优化 |
| [ch04](chapters/ch04-six-obstacles.md) | 系统之奇：6 大障碍 | 事件—行为—结构、非线性、边界、限制因素、延迟、有限理性 |
| [ch05](chapters/ch05-eight-traps.md) | 系统之危与机：8 大陷阱与对策 | 政策阻力、公地悲剧、目标侵蚀、竞争升级、富者愈富、转嫁负担、规避规则、目标错位 |
| [ch06](chapters/ch06-leverage-points.md) | 系统之杠杆点：12 大变革方式 | 杠杆点阶梯、违反直觉、信息流、社会范式 |
| [ch07](chapters/ch07-dancing-with-systems.md) | 与系统共舞：15 大生存法则 | 反馈政策、内在责任、拥抱失误、扩展时间范围 |

## Topic Index

- **要素—连接—目标视图** → system-maps.md §1、§8；ch01
- **存量 / 流量 / 云** → ch01；system-maps.md §0
- **调节回路 / 增强回路 / 主导地位转换** → ch01、ch02
- **时间延迟 / 振荡** → ch02（库存）、ch04、ch06
- **成长上限 / 可再生与不可再生资源** → ch02
- **适应力 / 自组织 / 层次性 / 次优化** → ch03
- **事件—行为—结构 / 非线性 / 边界 / 限制因素 / 有限理性** → ch04
- **八种基模（陷阱与对策）** → ch05；cheatsheet.md §三
- **杠杆点（12 级）** → ch06；system-maps.md §6
- **信息流 / 内在责任 / 反馈政策** → ch06、ch07
- **15 条生存法则** → ch07；cheatsheet.md §六
- **术语中英对照** → glossary.md
- **建模与诊断技术** → patterns.md

## Supporting Files

- [system-maps.md](system-maps.md) — 要素—连接—目标结构图集 + 五步画图法
- [glossary.md](glossary.md) — all key terms with definitions
- [patterns.md](patterns.md) — 14 techniques: stock-flow diagram, behavior-over-time graph, loop dominance, delay diagnosis, limiting-factor scan, archetype recognition, scenario questions, boundary redrawing, leverage scan, information-flow restoration, feedback policy, internal responsibility, modeling to shift paradigms, small-step experimentation
- [cheatsheet.md](cheatsheet.md) — decision rules, tells & smells, trap→leverage table, numbers

## Scope & Limits

This skill covers the book content only. The source EPUB's 64 images (图1—1 ～ 图4—3、图A—1～A—7，均为存量—流量图与行为曲线) were not read; all Mermaid diagrams are reconstructions from the book's textual descriptions and may omit details of the originals. Appendix equations (模型公式) are summarized in glossary/patterns, not reproduced. For topics beyond the book, check related skills or ask the agent directly.
