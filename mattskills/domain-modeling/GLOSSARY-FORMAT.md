# GLOSSARY.md 格式

## 结构

```md
# {上下文名称}

{用一两句话描述这个上下文是什么，以及它为什么存在。}

## Language

**Order**:
{用一两句话描述这个术语}
_Avoid_: 采购、交易

**Invoice**:
对某个 **Order** 的付款请求，在交付后发送给它的 **Customer**。
_Avoid_: 账单、付款请求

**Customer**:
发出 **Order** 的个人或组织。
_Avoid_: 客户（Client）、买方、账户
```

## 规则

- **要有立场。** 同一个概念存在多个词时，选出最好的那个，把其余的列在 `_Avoid_` 下。
- **定义要紧凑。** 最多一两句话。定义它**是什么**，而不是它做什么。
- **在定义内部把其他术语表词条加粗。** 当一条定义提到另一个术语时，把它写成 `**Order**`，并让周围的句子说明两者如何关联。
- **只收录本项目上下文特有的术语。** 通用编程概念（超时、错误类型、工具模式）即使项目大量使用也不应收入。添加一个术语之前先问：这是本上下文独有的概念，还是通用编程概念？只有前者才属于这里。
- **当自然的聚类出现时，把术语归到小标题下。** 如果所有术语都属于同一个内聚的领域，平铺列表也可以。

## 单上下文与多上下文仓库

**单上下文（大多数仓库）：** 在仓库根目录放一份 `GLOSSARY.md`。

**多上下文：** 仓库根目录的 `GLOSSARY-MAP.md` 列出各个上下文、它们所在的位置，以及它们之间的相互关系：

```md
# Glossary Map

## Contexts

- [Ordering](./src/ordering/GLOSSARY.md): 接收并跟踪客户订单
- [Billing](./src/billing/GLOSSARY.md): 生成发票并处理付款
- [Fulfillment](./src/fulfillment/GLOSSARY.md): 管理仓库拣货与发货

## Relationships

- **Ordering → Fulfillment**: Ordering 发出 `OrderPlaced` 事件；Fulfillment 消费这些事件以开始拣货
- **Fulfillment → Billing**: Fulfillment 发出 `ShipmentDispatched` 事件；Billing 消费这些事件以生成发票
- **Ordering ↔ Billing**: 共享 `CustomerId` 和 `Money` 的类型
```

本技能会推断适用哪种结构：

- 如果存在 `GLOSSARY-MAP.md`，读取它以找到各个上下文
- 如果只存在根目录的 `GLOSSARY.md`，则是单上下文
- 如果两者都不存在，在第一个术语确定时按需创建根目录的 `GLOSSARY.md`

存在多个上下文时，推断当前话题与哪一个相关。如果不清楚，就问。
