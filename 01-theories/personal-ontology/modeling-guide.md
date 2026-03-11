# 个人本体论建模方法指南

渐进式显式化策略——从具体到抽象，从经验到理论。

## 核心理念

不要试图一次性构建完美的个人本体。采用**渐进式显式化**：
- 先记录具体教训
- 再聚类提炼模式
- 最后形成概念和公理

## 建模流程

### 第一阶段：教训库先行

从日常记录开始，每次失误或成功都按模板记录：

```yaml
lesson:
  problem: "下午写作效率低"
  cause: "午餐后血糖升高导致困倦"
  impact_scope: "当日写作产出减少50%"
  reproduction_steps: "13:00-14:00进食后开始写作"
  corrective_action: "将重度写作任务放在上午"
  status: fixed
  tags: [写作, 效率, 日节律]
```

**行动要点**：
- 每天记录至少一条教训
- 使用结构化模板
- 赋予标签便于检索
- 定期回顾和更新状态

### 第二阶段：聚类提炼

定期（建议每周或每月）回顾教训库，识别重复出现的模式：

**手动聚类**：
- 阅读近期教训
- 识别共同主题
- 提炼为模式

**工具辅助**：
- 使用向量数据库相似性搜索
- 利用聚类算法自动发现模式
- 人工验证聚类结果

**示例**：
```
教训1: 下午写作效率低 → 模式: 日节律影响
教训2: 晨跑后头脑清晰 → 模式: 日节律影响
教训3: 深夜思考深刻但疲惫 → 模式: 日节律影响

→ 提炼概念: "日节律"
→ 定义关系: "日节律 → 影响 → 认知效率"
```

### 第三阶段：定义关系

分析概念间的因果、依赖、冲突关系：

```yaml
relations:
  - type: causal
    from: sleep_quality
    to: mood
    description: "睡眠质量直接影响情绪状态"

  - type: conflict
    from: work_deadline
    to: family_time
    description: "工作截止日期与家庭时间冲突"

  - type: dependency
    from: health
    to: productivity
    description: "健康是生产力的基础"
```

### 第四阶段：公理生成

将重复出现的因果链转化为公理：

```yaml
axioms:
  - expression: "IF sleep_hours < 6 THEN productivity = productivity * 0.5"
    description: "睡眠不足6小时生产力减半"
    confidence: 0.9
    source: 经验

  - expression: "IF mood < 3 THEN postpone_non_urgent_decisions"
    description: "情绪低落时推迟非紧急决策"
    confidence: 0.85
    source: 经验
```

### 第五阶段：权重调优

通过多视角分析检验决策一致性：

1. 列出当前价值观权重
2. 模拟具体决策场景
3. 检验决策是否符合权重
4. 调整权重使其一致

### 第六阶段：占位符预留

为未知领域预留扩展空间：

```yaml
# 占位符示例
concepts:
  - id: unknown_interest_1
    name: "待发现兴趣"
    status: placeholder

  - id: future_goal_2026
    name: "2026年目标"
    status: placeholder
```

## 工具支持

### 存储建议

```
.ai/
├── ontology/
│   ├── concepts.yaml       # 概念定义
│   ├── relations.yaml     # 关系定义
│   ├── axioms.yaml        # 公理定义
│   ├── values.yaml        # 价值观
│   └── emotions.yaml      # 情感锚点
├── lessons/
│   ├── 2024.yaml          # 按年归档
│   └── 2025.yaml
├── patterns/
│   ├── productivity.yaml  # 按领域分类
│   ├── relationships.yaml
│   └── creativity.yaml
└── _index.yaml            # 快速导航索引
```

### 推荐工具

- **YAML/JSON**: 存储结构化数据
- **ChromaDB**: 向量存储教训，便于相似性检索
- **Git**: 版本控制，支持回溯
- **VS Code**: 编辑和预览

## 维护节奏

| 频率 | 活动 |
|-----|------|
| 每日 | 记录教训 |
| 每周 | 回顾本周教训，更新状态 |
| 每月 | 聚类分析，提炼模式 |
| 每年 | 全面审视，调整价值观 |

## 常见陷阱

1. **过度形式化**：不要为了完美结构牺牲实用性
2. **只记录不回顾**：教训库变成垃圾堆
3. **追求完备**：接受开放世界假设，允许未知存在
4. **忽视情感**：情感锚点与理性知识同样重要
5. **拒绝迭代**：本体是活的对象，持续演化
