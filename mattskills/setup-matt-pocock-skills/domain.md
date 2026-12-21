# 领域文档

工程技能在探索代码库时，应如何消费本仓的领域文档。

## 探索之前先读这些

- **`GLOSSARY.md`**（仓库根目录），或
- **`GLOSSARY-MAP.md`**（仓库根目录，如果存在）：它指向每个上下文各自的 `GLOSSARY.md`。把与当前主题相关的每一份都读了。
- **`docs/adr/`**：读与将要改动的领域相关的 ADR。多上下文仓库还要检查 `src/<context>/docs/adr/` 里上下文级决策。

以上任何文件不存在时**静默跳过**。不要特意指出它们的缺失，也不要主动提议先建起来。`/domain-modeling` 技能（经由 `/grill-with-docs` 与 `/improve-codebase-architecture` 触达）会在术语或决策真正定下来时按需懒创建它们。

## 文件结构

单上下文仓库（绝大多数仓库）：

```
/
├── GLOSSARY.md
├── docs/adr/
│   ├── 0001-event-sourced-orders.md
│   └── 0002-postgres-for-write-model.md
└── src/
```

多上下文仓库（根目录存在 `GLOSSARY-MAP.md`）：

```
/
├── GLOSSARY-MAP.md
├── docs/adr/                          ← 系统级决策
└── src/
    ├── ordering/
    │   ├── GLOSSARY.md
    │   └── docs/adr/                  ← 上下文级决策
    └── billing/
        ├── GLOSSARY.md
        └── docs/adr/
```

## 使用术语表的词汇

当输出里提到某个领域概念（issue 标题、重构提案、假设、测试名）时，按 `GLOSSARY.md` 中的定义使用该术语。不要漂移到术语表明确回避的同义词。

如果你需要的概念还不在术语表里，这是一个信号：要么你在发明项目并不使用的语言（重新考虑），要么确实存在缺口（记下来交给 `/domain-modeling`）。

## 凸显 ADR 冲突

如果输出与既有 ADR 矛盾，要明确摆出来，而不是悄悄覆盖：

> _与 ADR-0007（event-sourced orders）矛盾，但值得重开，因为……_
