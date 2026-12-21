# Issue tracker：本地 Markdown

本仓库的 issue 与 spec 以 markdown 文件形式存放在 `.scratch/` 下。

## 约定

- 一个功能一个目录：`.scratch/<feature-slug>/`
- spec 位于 `.scratch/<feature-slug>/spec.md`
- 实现类 issue 一个票据一个文件，放在 `.scratch/<feature-slug>/issues/<NN>-<slug>.md`，从 `01` 开始编号，绝不合并成单个 tickets 文件
- 分诊状态写在每个 issue 文件靠顶部的 `Status:` 行（角色字符串见 `triage-labels.md`）
- 评论与会话历史追加到文件末尾的 `## Comments` 标题下

## 当技能要求「publish to the issue tracker」

在 `.scratch/<feature-slug>/` 下新建文件（目录不存在就创建）。

## 当技能要求「fetch the relevant ticket」

读取所引用路径的文件。用户通常会直接给出路径或 issue 编号。

## Wayfinding 操作

供 `/wayfinder` 使用。**map** 是一个文件，每张票据对应一个 **child** 文件。

- **Map**：`.scratch/<effort>/map.md`（正文写 Notes / Decisions-so-far / Fog）。
- **子票据**：`.scratch/<effort>/issues/NN-<slug>.md`，从 `01` 编号，正文写问题本身。`Type:` 行记录票据类型（`research`/`prototype`/`grilling`/`task`）；`Status:` 行记录 `claimed`/`resolved`。
- **Blocking**：文件靠顶部写 `Blocked by: NN, NN`。所列的每个文件都 `resolved` 后，该票据才算解除阻塞。
- **Frontier**：扫描 `.scratch/<effort>/issues/`，找出未关闭、未被阻塞、未被认领的文件；编号最小者优先。
- **Claim**：动手前把 `Status:` 改为 `claimed` 并保存。
- **Resolve**：在 `## Answer` 标题下追加答案，把 `Status:` 改为 `resolved`，然后在 `map.md` 的 `## Decisions so far` 标题下补一条上下文指针（要点 + 链接）。
