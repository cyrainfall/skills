# Issue tracker：GitLab

本仓库的 issue 与 spec 以 GitLab issue 的形式存放。所有操作都使用 [`glab`](https://gitlab.com/gitlab-org/cli) CLI。

## 约定

- **创建 issue**：`glab issue create --title "..." --description "..."`。多行描述请使用 heredoc。传入 `--description -` 可打开编辑器。
- **读取 issue**：`glab issue view <number> --comments`。需要机器可读的输出时使用 `-F json`。
- **列出 issue**：`glab issue list -O json`，配合合适的 `--label` 过滤器。
- **评论 issue**：`glab issue note <number> --message "..."`。GitLab 把评论称为 "notes"。
- **添加／移除标签**：`glab issue update <number> --label "..."` / `--unlabel "..."`。多个标签可以用逗号分隔，也可以重复传入该选项。
- **关闭**：`glab issue close <number>`。`glab issue close` 不接受关闭评论，所以先用 `glab issue note <number> --message "..."` 发布说明，然后再关闭。
- **合并请求**：GitLab 把 PR 称为 "merge requests"。使用 `glab mr create`、`glab mr view`、`glab mr note` 等命令，形式与 `gh pr ...` 相同，只是用 `mr` 代替 `pr`，用 `note`/`--message` 代替 `comment`/`--body`。

从 `git remote -v` 推断仓库；在克隆目录内运行 `glab` 时，它会自动这样做。

## 以 MR 作为分诊入口

**MRs as a request surface: no.** _（如果本仓库把外部合并请求当作功能请求，就设为 `yes`；`/triage` 会读取这个开关。）_

设为 `yes` 后，MR 会像 issue 一样走同一套标签与状态，只需使用对应的 `glab mr` 命令：

- **读取 MR**：`glab mr view <number> --comments`，diff 用 `glab mr diff <number>`。
- **列出待分诊的外部 MR**：`glab mr list -O json`，然后只保留作者不是项目成员／所有者的 MR（贡献者提交的 MR，而不是维护者正在进行中的工作）。
- **评论／打标签／关闭**：`glab mr note`、`glab mr update --label`/`--unlabel`、`glab mr close`。

与 GitHub 不同，GitLab 为 issue 与 MR 分别编号，所以一旦知道维护者指的是哪一种，`#42` 就不会有歧义。

## 当技能说 "publish to the issue tracker" 时

创建一个 GitLab issue。

## 当技能说 "fetch the relevant ticket" 时

运行 `glab issue view <number> --comments`。

## Wayfinding 操作

供 `/wayfinder` 使用。**map** 是一张 issue，**child** issue 则是其中的票据。

- **Map**：单个 issue，标签为 `wayfinder:map`，正文包含 Notes / Decisions-so-far / Fog。`glab issue create --label wayfinder:map`。（在支持原生 epic 的 GitLab 套餐中，也可以用一个 epic 承载 map；带标签的 issue 在所有套餐都能用。）
- **子票据**：description 顶部带有 `Part of #<map>` 的 issue，链接到 map（`glab issue create --linked-issues <map> --link-type relates_to`），并带有标签 `wayfinder:<type>`（`research`/`prototype`/`grilling`/`task`）。一旦认领，票据就指派给负责推进的开发。
- **阻塞**：GitLab 的**原生阻塞链接**，这是规范的、UI 可见的表示形式。用 `/blocked_by #<n>` quick action 添加，以 note 的形式发布（`glab issue note <child> --message "/blocked_by #<blocker>"`）。原生阻塞链接是 Premium/Ultimate 功能；在免费套餐（或不可用的地方），退回到在 description 顶部写一行 `Blocked by: #<n>, #<n>`。当每个阻塞方都关闭后，这张票据就解除阻塞。
- **前沿查询**：用 `glab api projects/:id/issues/<map>/links` 列出 map 的子项，保留带有 `wayfinder:<type>` 标签的未关闭 issue；剔除任何存在未关闭阻塞方（指向未关闭 issue 的原生 `blocked_by` 链接，通过 `glab api projects/:id/issues/<child-iid>/links` 查看；或 `Blocked by` 行中有未关闭 issue）或已有指派对象的项；map 顺序中的第一个胜出。
- **认领**：`glab issue update <n> --assignee @me`，这是本次会话的第一次写入。
- **解决**：`glab issue note <n> --message "<answer>"`，然后 `glab issue close <n>`，再在 map 的 `## Decisions so far` 标题下添加一条上下文指针（要点 + 链接）。
