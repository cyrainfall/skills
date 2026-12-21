---
name: setup-matt-pocock-skills
description: "为本仓库配置工程技能：设置其 issue tracker、分诊标签词表和领域文档布局。在首次使用其他工程技能之前运行一次。"
disable-model-invocation: true
---

# 配置 Matt Pocock 的技能

生成工程技能所假定的、按仓库维护的配置（脚手架）：

- **Issue tracker**：issue 存放在哪里（默认是 GitHub；本地 markdown 也开箱即用）
- **分诊标签**：五个规范分诊角色所使用的字符串
- **领域文档**：`GLOSSARY.md` 与 ADR 存放在哪里，以及读取它们的消费规则

这是一个由提示词驱动的技能，而不是确定性的脚本。先探索，呈现你的发现，与用户确认，然后再写入。

## 流程

### 1. 探索

查看当前仓库，了解它的初始状态。无论存在什么文件都先读一读；不要假设：

- `git remote -v` 与 `.git/config`：这是不是一个 GitHub 仓库？是哪一个？
- 仓库根目录下的 `AGENTS.md` 与 `CLAUDE.md`：是否存在其中之一？两者中是否已经有 `## Agent skills` 小节？
- 仓库根目录下的 `GLOSSARY.md` 与 `GLOSSARY-MAP.md`，以及旧版的 `CONTEXT.md` / `CONTEXT-MAP.md`。如果存在旧版文件，且它是一份领域术语表（而不是比如 `CLAUDE.md` 所链接到的 agent 上下文文件），主动提出用 `git mv` 将其改名为对应的 `GLOSSARY` 名称，并重写 `docs/agents/domain.md` 中这些名称。
- `docs/adr/` 以及任何 `src/*/docs/adr/` 目录
- `docs/agents/`：本技能此前的输出是否已经存在？
- `.scratch/`：这是本地 markdown issue tracker 约定已在使用的信号
- `triage` 技能是否已安装？（与本技能同级的 `triage` 技能文件夹，或你可用技能中的 `triage`。）这决定 B 节是否要运行。
- [限界上下文](https://martinfowler.com/bliki/BoundedContext.html)（Bounded contexts），DDD 意义上的。几乎每个仓库都只有一个。

### 2. 呈现发现并提问

总结哪些已存在、哪些还缺失。然后按顺序逐个小节处理。一个小节，一个回答，然后进入下一个。

每个小节都以推荐答案开头，这样用户一个字就能接受。只有当选择确实产生分支时才给出单行解释；如果探索已经确定了答案，就完全跳过该小节（未安装 `triage` 时跳过 B 节；只有一个限界上下文时跳过 C 节）。

**A 节：Issue tracker。**

> 解释：所谓 "issue tracker" 就是本仓库的 issue 所存放的地方。`to-tickets`、`triage`、`to-spec` 等技能会读写它。它们需要知道是该调用 `gh issue create`、在 `.scratch/` 下写一个 markdown 文件，还是遵循你描述的其他工作流。请选择你实际用来跟踪本仓库工作的地方。

默认取向：这些技能是为 GitHub 设计的。如果某个 `git remote` 指向 GitHub，就推荐它。如果某个 `git remote` 指向 GitLab（`gitlab.com` 或自建主机），就推荐 GitLab。其他情况（或者用户更偏好其他方案），就提供以下选项：

- **GitHub**：issue 存放在仓库的 GitHub Issues 中（使用 `gh` CLI）
- **GitLab**：issue 存放在仓库的 GitLab Issues 中（使用 [`glab`](https://gitlab.com/gitlab-org/cli) CLI）
- **本地 markdown**：issue 以文件形式存放在本仓库的 `.scratch/<feature>/` 下（适合个人项目或没有远程仓库的仓库）
- **其他**（Jira、Linear 等）：请用户用一段话描述其工作流；技能会把它记为自由形式的说明文字

把选择记录到 `docs/agents/issue-tracker.md`。GitHub 与 GitLab 模板带有一个 "PRs as a request surface" 开关，默认**关闭**。保持关闭：如果用户希望把外部 PR 纳入分诊队列，之后可以在文件里把这个开关打开。

GitHub 或 GitLab tracker 需要一个可达的仓库。当用户选择其中之一，而没有任何 `git remote` 指向该主机时，先从用户那里取得仓库 URL 并把它接好（必要时 `git init`，然后 `git remote add origin <url>`），再继续往下做。完成的标准是：在本目录内运行 `gh repo view` / `glab repo view` 能打印出该项目；如果打印不出来，停下来并告诉用户缺了什么。

**B 节：分诊标签词表。** 如果 `triage` 技能未安装（探索已经告诉你结果），就完全跳过本节，因为未安装的技能不需要任何标签。

如果已安装，只问一个问题：

> 你想保留默认的分诊标签吗？（推荐：**是**）

默认值就是五个规范角色，每个标签字符串都与其角色名相同：`needs-triage`、`needs-info`、`ready-for-agent`、`ready-for-human`、`wontfix`。回答**是**，就原样写入。只有当用户说不——通常是因为他们的 tracker 已经在用别的名字（例如用 `bug:triage` 表示 `needs-triage`）——才收集这些覆盖映射，好让 `triage` 套用既有标签，而不是创建重复标签。

**C 节：领域文档。** 默认使用**单上下文**（single-context，根目录一份 `GLOSSARY.md` + `docs/adr/`）。这适合几乎每个仓库；不必询问，直接写入。

只有当探索发现存在多个限界上下文时，才提供**多上下文**（multi-context，根目录一份 `GLOSSARY-MAP.md`，指向各上下文各自的 `GLOSSARY.md`）选项。然后确认他们想要哪种布局。

### 3. 确认并编辑

向用户展示以下内容的草稿：

- 要添加到 `CLAUDE.md` / `AGENTS.md` 中被编辑那一份的 `## Agent skills` 块（选择规则见第 4 步）
- `docs/agents/issue-tracker.md`、`docs/agents/domain.md` 与 `docs/agents/triage-labels.md` 的内容（最后一份只在 `triage` 已安装时展示）

写入之前先让他们可以修改。

### 4. 写入

**选择要编辑的文件：**

- 如果 `CLAUDE.md` 存在，就编辑它。
- 否则如果 `AGENTS.md` 存在，就编辑它。
- 如果两者都不存在，问用户要创建哪一个；不要替他们做选择。

绝不要在 `CLAUDE.md` 已存在时创建 `AGENTS.md`（反之亦然）；始终编辑已经存在的那一份。

如果选中的文件里已经存在 `## Agent skills` 块，就原地更新它的内容，而不是再追加一份重复的。不要覆盖用户对周边小节的修改。

这个块：

```markdown
## Agent skills

### Issue tracker

[一句话概括 issue 记录在哪里]。见 `docs/agents/issue-tracker.md`。

### Triage labels

[一句话概括标签词表]。见 `docs/agents/triage-labels.md`。

### Domain docs

[一句话概括文档布局："single-context" 或 "multi-context"]。见 `docs/agents/domain.md`。
```

在 GitLab 上，在 `### Issue tracker` 的摘要末尾写上："使用 `pr` 技能撰写合并请求（MR）的描述。"

只有当 `triage` 已安装且 B 节实际运行过时，才包含 `### Triage labels` 子块并写入 `docs/agents/triage-labels.md`。否则两者都省略。

当 B 节在 GitHub 或 GitLab 上运行时，为 tracker 中缺少的每个已配置标签创建标签（`gh label create` / `glab label create`）。

然后，以本技能文件夹中的种子模板为起点，写出这些文档文件：

- [issue-tracker-github.md](./issue-tracker-github.md)：GitHub issue tracker
- [issue-tracker-gitlab.md](./issue-tracker-gitlab.md)：GitLab issue tracker
- [issue-tracker-local.md](./issue-tracker-local.md)：本地 markdown issue tracker
- [triage-labels.md](./triage-labels.md)：标签映射（仅当 `triage` 已安装时）
- [domain.md](./domain.md)：领域文档的消费规则 + 布局

对于 "其他" issue tracker，依据用户的描述从零撰写 `docs/agents/issue-tracker.md`。

### 5. 完成

告诉用户配置已完成。提醒他们之后可以直接编辑 `docs/agents/*.md`；只有在想切换 issue tracker 或彻底重新开始时，才需要重新运行本技能。
