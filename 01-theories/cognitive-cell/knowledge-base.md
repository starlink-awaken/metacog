# 知识库 (Knowledge Base)

数字分身的"长期记忆"和"语义模型"。

## 定义

知识库是存储关于自我和世界的所有持久化信息的系统，包括：
- 事实性知识
- 经验教训
- 价值观体系
- 人生目标
- 情感锚点
- 行为规则

## 关键特性

### 可查询性
- 支持结构化查询（概念、属性、关系）
- 支持语义检索（相似性匹配、向量搜索）

### 可更新性
- 支持增量添加新知识
- 支持修订现有知识（带版本历史）

### 开放世界假设
- 预留占位符（如 `unknown_interest_X`）
- 允许未知概念存在，不强制完备性

### 版本化
- 每次更新记录版本
- 支持回溯和审计

## 具体实现形式

### 个人本体 (Personal Ontology)
结构化的概念、关系、公理系统：
```yaml
concepts:
  - id: project
    name: "项目"
    attributes: [status, deadline, priority]
  - id: health
    name: "健康"
    attributes: [weight, sleep_hours, mood]

relations:
  - type: affects
    from: health
    to: project

axioms:
  - "IF health.mood < 3 THEN postpone_non_urgent_projects"
```

### 教训库 (Lessons Library)
历史经验的显式化：
```yaml
- problem: "下午写作效率低"
  cause: "午餐后血糖升高导致困倦"
  fix: "将重度写作任务移到上午"
  tags: [写作, 效率]
```

### 模式库 (Patterns Library)
可复用的流程和模板：
```yaml
- id: morning_writing_routine
  steps:
    - op7_retrieve_lessons
    - op2_multiperspective
    - write
    - op4_closed_loop
```

### 情感锚点 (Emotional Anchors)
特殊事件的情感意义：
```yaml
- event: "母亲节"
  meaning: "需要特别表达感恩，避免冲突"
- place: "老家"
  meaning: "既怀念又焦虑，边界模糊"
```

## 存储位置建议

```
.ai/
├── ontology/
│   ├── concepts.yaml
│   ├── relations.yaml
│   ├── axioms.yaml
│   └── values.yaml
├── lessons/
│   ├── 2024.yaml
│   └── ...
├── patterns/
│   ├── writing.yaml
│   └── coding.yaml
├── emotions.yaml
└── _index.md
```

## 与元协议的对应

| 元协议操作 | 知识库交互 |
|-----------|-----------|
| op7 (知识优先) | 查询教训库、模式库 |
| op2 (多视角分析) | 检索价值观、多角度观点 |
| op3 (反事实检验) | 基于公理推演可能后果 |
| op4 (闭环验证) | 生成教训，写入知识库 |
| op6 (自我进化) | 聚类教训，提炼新模式 |

## 三级缓存架构

知识库可以配合三级缓存实现高效访问：

- **L1 缓存**：当前会话上下文（临时记忆，内存级）
- **L2 缓存**：高频教训（快速检索，内存映射）
- **L3 缓存**：深度知识（低频查询，磁盘存储）
