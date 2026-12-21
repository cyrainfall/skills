---
name: pr
description: "撰写 PR 正文时使用。"
metadata:
  credits:
    skill: show-me
    author: Dex Horthy
    organisation: Humanlayer
    url: "https://github.com/humanlayer/skills/blob/main/plugins/show-me/skills/show-me/SKILL.md"
---

使用此模板撰写 PR 正文：

```markdown
## 摘要

<图示、diff 草图或树形图>

## 证据

- **之前：** <截图/输出/失败的测试运行>
  **之后：** <截图/输出/通过的测试运行>

## 合并风险

**门：** <单向门或双向门>

<可选：描述>

**影响半径（Blast Radius）：** <一个词的描述>

<可选：合并可能带来的后果>
```

## 各章节

跳过所有开场白，保持行文简短。使用 `GLOSSARY.md` 中用户的领域语言。

### 摘要

选择能清楚表达关键点的最小视图。

- 用伪代码展示逻辑或算法：

```text
on(save)
  如果内容未变化
    返回缓存结果
  写入新内容
  返回新结果
```

- 用调用树展示运行时控制流：

```text
submitForm
  createSession
    persistPrompt
    launchAgent
  navigateToSession
```

- 把 UI 结构展示为组件树，包括有意义的状态和模块边界：

```text
<SessionPage> (apps/example/src/routes/session.tsx)
  useSessionEvents()
  <SessionToolbar>
    <RunSkillButton> (packages/ui)
```

- 把文件职责或大范围重构展示为浅层文件树：

```text
src/
├── commands/       # 解析用户操作
├── sessions/       # 持有会话状态
└── transport/      # 发送 API 请求
```

- 用 Mermaid 展示组件交互、控制流或数据流：

```mermaid
sequenceDiagram
    participant User
    participant UI
    participant Daemon
    User->>UI: 选择命令
    UI->>Daemon: 发送展开后的提示词
    Daemon-->>UI: 流式返回结果
```

- 当重点是改动了什么、而周边结构已经存在时，使用 `diff`。让 diff 的形状与主题匹配。

对于组件改动：

```diff
 <SessionPage>
   useSessionEvents()
   <SessionToolbar>
+    <RunSkillButton />
   <SessionTimeline>
+    <SkillResultCard />
```

对于文件布局改动：

```diff
 src/
 ├── commands/
+│   └── show-me.ts       # 展开 slash 命令
 ├── sessions/
-└── transport.ts
+└── transport/
+    ├── client.ts
+    └── stream.ts
```

对于调用树或调用栈改动：

```diff
 submitForm
   createSession
     persistPrompt
+    expandSkillMention
     launchAgent
-  navigateToSession
+  navigateToSession
+    subscribeToEvents
```

对于状态或控制流改动：

```diff
 on(save)
-  写入内容
+  如果内容未变化
+    返回缓存结果
+  写入新内容
+  使缓存失效
```

- 当大部分内容都是新的、省略的上下文会掩盖归属或顺序，或用户需要可复制的目标形态时，展示整个代码块：

```ts
function expandSkill(command: string): string {
  const skillName = command.slice(1);
  return `use the ${skillName} skill`;
}
```

#### 指南

把每个可视化内容放在它所支撑的简短文字旁边。只保留回答用户当前问题或解决当前讨论点所需选项的调用、文件、props、状态和边界。

你可以使用其中一种，也可以使用几种，但不太可能全部用到。运用你的判断力，不要压垮用户。

### 证据

改动确实生效的具体证据。展示之前和之后。

截图是 S 级证据——当环境已为此准备好且改动是视觉性的时。

基于执行的证据是 A 级证据。测试结果、控制台输出。用伪代码展示那个先失败后通过的确切测试。

### 合并风险

描述它是单向门还是双向门。你可以往回走过双向门，但不能走过单向门。回滚成本低的 PR 风险更低。涉及破坏性操作或难以逆转的决策的改动是单向门。

影响半径（blast radius）是本 PR 引入的改动可能造成的影响或范围。考虑所有可能性。例如布局偏移、对使用方的破坏、移动端响应式适配等。
