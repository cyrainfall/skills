---
name: handoff
description: 把当前对话压缩成一份交接文档（handoff），供另一个 agent 接手。
argument-hint: "下一个会话将用来做什么？"
disable-model-invocation: true
---

写一份交接文档，总结当前对话，以便一个全新的 agent 能继续这项工作。保存到用户操作系统的临时目录（`$TMPDIR`，否则 `/tmp`；Windows 上是 `%TEMP%`）——不要保存到当前工作区。

在文档开头写上你撰写时的日期和时间，并告诉下一位 agent：每一项陈述在彼时属实，但可能已经变化——在据此行动之前先核查任何状态（分支、PR、issue）。

在文档中包含一个「建议使用的技能」小节，写明下一位 agent 应该为哪些技能调用 Skill 工具。

不要重复其他工件（spec、计划、ADR、issue、commit、diff）中已经记录的内容。改用路径或 URL 引用它们。

隐去任何敏感信息，例如 API 密钥、密码或个人身份信息。

如果用户传入了参数，把它们当作对下一会话重点的描述，并据此调整文档。
