# 个人本体论

形式化地描述一个人的知识结构、经验模式、价值体系、行为习惯以及它们之间的内在关联。

## 概念

个人本体论（Personal Ontology）是将本体论思想应用于个体层面的尝试，旨在构建一个可计算、可演化、可交互的"数字自我"。

### 与企业本体论的区别

| 维度 | 企业本体论 | 个人本体论 |
|-----|-----------|-----------|
| 主体 | 组织（多人协作） | 个体 |
| 目标 | 共享概念模型 | 自我认知与演化 |
| 演化 | 组织决策驱动 | 个人经验驱动 |
| 边界 | 需要共识 | 个人定义 |

## 核心构成

### 概念 (Concepts)
生活中的核心实体：
```yaml
- id: project
  name: "项目"
  attributes: [status, deadline, priority]
- id: health
  name: "健康"
  attributes: [weight, sleep_hours, mood]
- id: family
  name: "家庭"
  attributes: [member_name, relationship, important_dates]
```

### 属性 (Attributes)
实体的具体特征：
- 量化属性：数值、日期、布尔
- 定性属性：描述、标签、状态

### 关系 (Relations)
实体之间的连接：
```yaml
- type: affects
  from: health
  to: project
  description: "健康状况影响项目效率"
- type: requires
  from: project
  to: family
  description: "某些项目需要家庭成员配合"
```

### 公理 (Axioms)
个人独特的规则和假设：
```yaml
- "IF health.mood < 3 THEN postpone_non_urgent_projects"
- "IF family.child.fever > 38.5 THEN trigger_medical_protocol"
- "每次写作前，先检索教训库中关于'开头难'的模式"
```

### 教训库 (Lessons)
历史经验的显式化，详见 [核心抽象/学习器](../core-abstractions/learner.md)

### 价值观权重 (Value Weights)
决策时的优先级排序：
```yaml
values:
  family: 0.9
  health: 0.8
  career: 0.6
  leisure: 0.4
```

### 情感锚点 (Emotional Anchors)
特殊事件的情感意义：
```yaml
- event: "母亲节"
  meaning: "需要特别表达感恩，避免冲突"
- place: "老家"
  meaning: "既怀念又焦虑，边界模糊"
```

## 与元协议的协同

| 元协议操作 | 个人本体论应用 |
|-----------|---------------|
| op7 (知识优先) | 每次启动加载高频概念和教训 |
| op2 (多视角分析) | 模拟不同角色检验价值观一致性 |
| op3 (反事实检验) | 推演决策的不同后果 |
| op4 (闭环验证) | 生成教训并更新本体 |
| op6 (自我进化) | 聚类教训，发现新概念 |

## 建模方法

详见 [建模方法指南](./modeling-guide.md)

## 文件导航

- [协议文档](./protocol.md) - 个人本体论完整协议
- [建模方法指南](./modeling-guide.md) - 如何构建个人本体
- [示例](./examples.yaml) - 模板和示例

## 意义

> **"认识你自己"**
> ——德尔斐神庙铭文

个人本体论让这句古老箴言变成可执行的工程：
- 对抗遗忘与偏差
- 实现真正的个性化
- 构建可传承的数字分身
- 自我认知的工具
