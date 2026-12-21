---
name: domain-modeling
description: 构建并打磨项目的领域模型。在讨论代码库术语、编写或编辑 GLOSSARY.md，或记录或编辑 ADR 时使用。
---

# 领域建模

在设计过程中主动构建并打磨项目的领域模型。这是一项*主动的*修炼：质疑用词、编造边界场景，并在术语表和决策一旦成形的那一刻就把它们写下来。（仅仅为了查词汇而*读* `GLOSSARY.md` 不算这项技能：那是一条任何技能都能做到的单行习惯。这项技能用于你正在改变模型的时候，而不只是消费它的时候。）

## 文件结构

大多数仓库只有一个[限界上下文](https://martinfowler.com/bliki/BoundedContext.html)（bounded context），这是 DDD 意义上的：

```
/
├── GLOSSARY.md
├── docs/
│   └── adr/
│       ├── 0001-event-sourced-orders.md
│       └── 0002-postgres-for-write-model.md
└── src/
```

如果根目录存在 `GLOSSARY-MAP.md`，这个仓库就有多个上下文。该映射表指出每个上下文所在的位置：

```
/
├── GLOSSARY-MAP.md
├── docs/
│   └── adr/                          ← 系统级决策
├── src/
│   ├── ordering/
│   │   ├── GLOSSARY.md
│   │   └── docs/adr/                 ← 上下文级决策
│   └── billing/
│       ├── GLOSSARY.md
│       └── docs/adr/
```

按需创建文件：只在确实有东西可写时才创建。如果不存在 `GLOSSARY.md`，在第一个术语确定下来时创建它。如果不存在 `docs/adr/`，在需要第一条 ADR 时创建它。

## 会话进行中

### 对照术语表提出质疑

当用户使用的术语与 `GLOSSARY.md` 中已有的语言冲突时，立即指出来。"你的术语表把 'cancellation' 定义为 X，但你似乎指的是 Y。到底是哪一个？"

### 磨锐模糊的表述

当用户使用含糊或含义过载的术语时，提出一个精确的规范术语。"你说的 'account'：是指 Customer 还是 User？那是两个不同的东西。"

### 讨论具体场景

讨论领域关系时，用具体的场景对它们做压力测试。编造一些能探查边界情况的场景，迫使用户把概念之间的边界说清楚。

### 与代码交叉核对

当用户描述某样东西如何运作时，检查代码是否与之一致。如果发现矛盾，把它摆出来："你的代码取消的是整个 Order，但你刚才说可以部分取消。哪个才对？"

### 当场更新 GLOSSARY.md

当一个术语确定下来时，当场更新 `GLOSSARY.md`。不要攒着批量处理：随发生随记录。使用 [GLOSSARY-FORMAT.md](./GLOSSARY-FORMAT.md) 中的格式。

`GLOSSARY.md` 应当完全不含实现细节。不要把 `GLOSSARY.md` 当作 spec、草稿本或实现决策的存放处。它就是一份术语表，仅此而已。

### 谨慎地提议编写 ADR

只有以下三条全部成立时，才提议创建 ADR：

1. **难以逆转**：日后改变主意的代价不小
2. **缺少上下文时会令人费解**：未来的读者会问"他们为什么这样做？"
3. **是真正权衡的结果**：存在切实的替代方案，而你出于特定理由选择了其中一个

三条中缺少任何一条，就不要写 ADR。使用 [ADR-FORMAT.md](./ADR-FORMAT.md) 中的格式。
