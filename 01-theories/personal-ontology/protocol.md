# 个人本体论协议 (Personal Ontology Protocol)

版本: 1.0
状态: 草稿

## 1. 概述

个人本体论协议定义了对个体知识、经验、价值观进行形式化描述的标准，使个人数字分身能够理解、学习和演化。

## 2. 核心元素

### 2.1 概念定义

```yaml
concept:
  id: string          # 唯一标识符
  name: string        # 显示名称
  description: string # 描述
  attributes:         # 属性列表
    - name: string
      type: string   # string | number | boolean | date | array
      required: boolean
  tags: [string]     # 分类标签
  created_at: date
  updated_at: date
```

### 2.2 关系定义

```yaml
relation:
  id: string
  type: string        # affects | requires | conflicts | enables | ...（可扩展）
  from: concept_id
  to: concept_id
  description: string
  weight: float      # 关系强度 0-1
  conditions:        # 触发条件（可选）
    - if: condition
      then: weight_modifier
```

### 2.3 公理定义

```yaml
axiom:
  id: string
  expression: string # IF-THEN 形式的逻辑表达式
  description: string
  confidence: float  # 置信度 0-1
  source: string    # 来源：经验/推理/假设
  status: active | disputed | deprecated
  created_at: date
  validated_at: date
```

### 2.4 教训定义

```yaml
lesson:
  id: string
  problem: string    # 问题描述
  cause: string      # 原因分析
  impact_scope: string # 影响范围
  reproduction_steps: string # 复现步骤
  corrective_action: string  # 纠偏措施
  status: fixed | pending | monitoring | wont_fix
  tags: [string]
  frequency: int     # 发生次数
  last_occurred: date
  created_at: date
```

### 2.5 价值观定义

```yaml
values:
  version: string
  hierarchy:         # 价值层级
    - id: string
      name: string
      weight: float # 0-1
      children:     # 子价值（可选）
        - id: string
          name: string
          weight: float
  decision_contexts: # 决策场景示例
    - scenario: string
      chosen: value_id
      reasoning: string
```

### 2.6 情感锚点定义

```yaml
emotional_anchor:
  id: string
  type: event | place | person | object | time
  identifier: string
  meaning: string   # 对你的特殊意义
  valence: float    # 情感效价 -1（负）到 +1（正）
  arousal: float    # 唤醒度 0（平静）到 1（激动）
  tags: [string]
```

## 3. 操作接口

### 3.1 查询操作

```yaml
query:
  intent: get_concepts | get_relations | get_lessons | get_values
  filters:
    by_tags: [string]
    by_date_range: [start, end]
    by_status: [string]
  options:
    limit: int
    include_archived: boolean
```

### 3.2 推理操作

```yaml
inference:
  intent: deduce | analogize | counterfactual
  input:
    context: string
    question: string
  constraints:
    max_depth: int
    required_confidence: float
```

### 3.3 更新操作

```yaml
update:
  intent: add | modify | deprecate | archive
  target: concept | relation | axiom | lesson | value | anchor
  data: {...}
  reason: string
```

## 4. 与元协议的映射

| 本体论操作 | 元协议操作 |
|-----------|-----------|
| 查询概念 → 检索教训 | op7 (知识优先) |
| 多角度推理 | op2 (多视角分析) |
| 后果推演 | op3 (反事实检验) |
| 添加教训 | op4 (闭环验证) |
| 审计优化 | op5 (过程审计) |
| 聚类进化 | op6 (自我进化) |

## 5. 存储格式

推荐使用 YAML 格式存储，便于人类阅读和版本控制：

```
.ai/
├── ontology/
│   ├── concepts.yaml
│   ├── relations.yaml
│   ├── axioms.yaml
│   ├── values.yaml
│   └── emotions.yaml
├── lessons/
│   └── {year}.yaml
└── patterns/
    └── {domain}.yaml
```

## 6. 扩展性

个人本体论协议设计为可扩展：

- **新概念类型**：可添加新的概念分类
- **新关系类型**：可定义领域特定的关系
- **新公理模式**：支持更复杂的逻辑表达式
- **新学习机制**：可集成新的学习算法
