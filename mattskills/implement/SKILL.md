---
name: implement
description: "根据一份 spec 或一组票据实现一项工作。"
disable-model-invocation: true
---

实现用户在 spec 或票据中描述的工作。

如果用户传入了一个票据引用，就从 issue tracker 获取它（及其 spec，如果有），并在开始前说明其标题。如果引用有歧义，就问。

在事先约定好的接缝（seam）处，尽可能调用 Skill 工具加载 `tdd` 技能。

定期运行类型检查，定期运行单个测试文件，最后完整运行一次全部测试套件。

完成后，将你的工作提交到当前分支。

然后调用 Skill 工具加载 `code-review` 技能，审查本次会话中产生的所有 commit。把任何修复提交在其之上。
