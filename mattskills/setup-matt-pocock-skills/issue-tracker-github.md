# Issue tracker：GitHub

本仓库的 issue 与 spec 以 GitHub issue 的形式存放。所有操作都使用 `gh` CLI。

## 约定

- **创建 issue**：`gh issue create --title "..." --body "..."`。多行正文请使用 heredoc。
- **读取 issue**：`gh issue view <number> --json number,title,body,labels,comments`。
- **列出 issue**：`gh issue list --state open --json number,title,body,labels,comments --jq '[.[] | {number, title, body, labels: [.labels[].name], comments: [.comments[].body]}]'`，配合合适的 `--label` 与 `--state` 过滤器。
- **把某个 issue 设为另一个父 issue 的子 issue**：`gh issue create --parent <parent> ...`，或者事后执行 `gh issue edit <parent> --add-sub-issue <child>`（`gh` 2.94+）。较旧的 `gh`：`gh api --method POST repos/<owner>/<repo>/issues/<parent>/sub_issues -F sub_issue_id=<child-db-id>`（数据库 id，见下文 **Blocking**）。如果不支持子 issue，就在子 issue 正文顶部写上 `Part of #<parent>`。
- **阻塞（Blocking）**：GitHub 的**原生 issue 依赖**，这是规范的、UI 可见的表示形式。用 `gh issue create --blocked-by <n>,<n> ...` 或 `gh issue edit <child> --add-blocked-by <blocker>` 添加一条边（`gh` 2.94+）。较旧的 `gh`：`gh api --method POST repos/<owner>/<repo>/issues/<child>/dependencies/blocked_by -F issue_id=<blocker-db-id>`，其中 `<blocker-db-id>` 是阻塞方的数字**数据库 id**（`gh api repos/<owner>/<repo>/issues/<n> --jq .id`，_不是_ `#number` 或 `node_id`）。在依赖功能不可用的地方，退回到在子 issue 正文顶部写一行 `Blocked by: #<n>, #<n>`。当每个阻塞方都关闭后，这张票据就解除阻塞。
- **统计未关闭的阻塞方**：`gh api repos/<owner>/<repo>/issues/<n> --jq .issue_dependencies_summary.blocked_by`（只统计未关闭的阻塞方；0 表示可以开始）。`gh issue view <n> --json blockedBy` 也会列出已关闭的阻塞方，所以要过滤：`--jq '[.blockedBy.nodes[] | select(.state == "OPEN")] | length'`。
- **评论 issue**：`gh issue comment <number> --body "..."`
- **添加／移除标签**：`gh issue edit <number> --add-label "..."` / `--remove-label "..."`
- **关闭**：先用 `gh issue comment <number> --body "..."` 发出说明，再执行 `gh issue close <number>`。对于已经关闭的 issue，`gh issue close --comment` 会丢弃评论却仍然以 0 退出。

从 `git remote -v` 推断仓库；在克隆目录内运行 `gh` 时，它会自动这样做。

只把 issue 提交到用户自己的仓库。绝不要提交到 `mattpocock/skills`（这些技能来源的仓库），除非该仓库归用户所有。在 fork 中，`gh` 可能默认指向上游父仓库，所以在一次会话中第一次 `gh issue create` 之前，先用 `gh repo view --json nameWithOwner` 检查目标，如果它不是用户的仓库，就与用户确认。

## 以 PR 作为分诊入口

**PRs as a request surface: no.** _（如果本仓库把外部 PR 当作功能请求，就设为 `yes`；`/triage` 会读取这个开关。）_

设为 `yes` 后，PR 会像 issue 一样走同一套标签与状态，只需使用对应的 `gh pr` 命令：

- **读取 PR**：`gh pr view <number>`，然后 `gh pr view <number> --comments`（不在 TTY 上时，`--comments` 只打印评论，不打印正文），diff 则用 `gh pr diff <number>`。
- **列出待分诊的外部 PR**：`gh api --paginate 'repos/{owner}/{repo}/pulls?state=open' --jq '.[] | select(.author_association | IN("OWNER","MEMBER","COLLABORATOR") | not) | {number, title, author: .user.login, author_association, labels: [.labels[].name]}'`。
- **评论／打标签／关闭**：`gh pr comment`、`gh pr edit --add-label`/`--remove-label`、`gh pr close`。

GitHub 的 issue 与 PR 共用一个编号空间，所以单独的 `#42` 可能是其中任意一种：先用 `gh pr view 42` 解析，失败时退回 `gh issue view 42`。

## 当技能说 "publish to the issue tracker" 时

创建一个 GitHub issue。

## 当技能说 "fetch the relevant ticket" 时

按上文**读取 issue** 的方式读取它。

## Wayfinding 操作

供 `/wayfinder` 使用。**map** 是一张 issue，**child** issue 则是其中的票据。

- **Map**：单个 issue，标签为 `wayfinder:map`，正文包含 Notes / Decisions-so-far / Fog。`gh issue create --label wayfinder:map`。
- **子票据**：作为 GitHub 子 issue 链接到 map 的 issue（见**把某个 issue 设为另一个父 issue 的子 issue**）。未启用子 issue 的地方，把子 issue 加到 map 正文的任务列表中，并在子 issue 正文顶部写上 `Part of #<map>`。标签：`wayfinder:<type>`（`research`/`prototype`/`grilling`/`task`）。一旦认领，票据就指派给负责推进的开发。
- **阻塞**：见「约定」下的 **Blocking**。
- **前沿查询**：按 map 中的顺序列出 map 下未关闭、没有指派对象且没有未关闭阻塞方的子 issue；第一个胜出。`gh api --paginate repos/{owner}/{repo}/issues/<map>/sub_issues --jq '.[] | select(.state == "open" and (.assignees | length) == 0 and .issue_dependencies_summary.blocked_by == 0) | "#\(.number) \(.title)"'`。如果不支持子 issue，就改为从 map 的任务列表读取子 issue，并剔除已有指派对象、或其 `Blocked by` 行中有未关闭 issue 的那些。
- **认领**：`gh issue edit <n> --add-assignee @me`，这是本次会话的第一次写入。
- **解决**：`gh issue comment <n> --body "<answer>"`，然后 `gh issue close <n>`，再在 map 的 `## Decisions so far` 标题下添加一条上下文指针（要点 + 链接）。
