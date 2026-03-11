# 个人本体论示例

本文件提供各类模板和示例，供构建个人本体时参考。

## 概念示例

### 核心概念

```yaml
concepts:
  # 领域概念
  - id: writing
    name: "写作"
    description: "小说创作活动"
    attributes:
      - name: status
        type: string
        required: true
        values: [planning, drafting, revising, completed]
      - name: daily_word_count
        type: number
      - name: current_chapter
        type: number
    tags: [creative, long_term]

  - id: health
    name: "健康"
    description: "身体和心理健康状态"
    attributes:
      - name: sleep_hours
        type: number
      - name: mood
        type: number
        range: [1, 10]
      - name: exercise_minutes
        type: number
    tags: [fundamental]

  - id: family
    name: "家庭"
    description: "家庭成员和关系"
    attributes:
      - name: member_name
        type: string
      - name: relationship
        type: string
      - name: important_dates
        type: array
    tags: [fundamental]

  # 占位符概念
  - id: future_interest_1
    name: "待发现兴趣"
    description: "未来可能培养的兴趣领域"
    status: placeholder
    tags: [placeholder]
```

## 关系示例

```yaml
relations:
  - id: rel_1
    type: affects
    from: health
    to: writing
    description: "健康状况影响写作效率"
    weight: 0.8

  - id: rel_2
    type: requires
    from: writing
    to: family
    description: "写作需要家庭时间配合"
    weight: 0.6
    conditions:
      - if: "writing.status == drafting"
        then: 0.9

  - id: rel_3
    type: conflicts
    from: work_overtime
    to: family_time
    description: "加班与家庭时间冲突"
    weight: 0.7
```

## 公理示例

```yaml
axioms:
  - id: axiom_1
    expression: "IF health.sleep_hours < 6 THEN writing.productivity = writing.productivity * 0.5"
    description: "睡眠不足6小时写作生产力减半"
    confidence: 0.9
    source: 经验
    status: active
    validated_at: 2025-01-15

  - id: axiom_2
    expression: "IF health.mood < 4 THEN postpone_non_urgent_decisions"
    description: "情绪低落时推迟非紧急决策"
    confidence: 0.85
    source: 经验
    status: active

  - id: axiom_3
    expression: "IF family.child.fever > 38.5 THEN trigger_medical_protocol"
    description: "孩子发烧超过38.5度触发就医流程"
    confidence: 0.95
    source: 经验
    status: active
```

## 教训示例

```yaml
lessons:
  - id: lesson_001
    problem: "与母亲通话后情绪低落"
    cause: "未提前设定时间边界"
    impact_scope: "影响后续工作2小时"
    reproduction_steps: "母亲主动来电，未说明时长限制"
    corrective_action: "每次通话前设定15分钟闹钟"
    status: fixed
    tags: [家庭, 边界, 情绪管理]
    frequency: 3
    created_at: 2025-02-01

  - id: lesson_002
    problem: "下午写作效率低"
    cause: "午餐后血糖升高导致困倦"
    impact_scope: "下午产出减少50%"
    reproduction_steps: "13:00-14:00进食后开始写作"
    corrective_action: "将重度写作放在上午"
    status: fixed
    tags: [写作, 效率, 日节律]
    frequency: 5
    created_at: 2025-01-20
```

## 价值观示例

```yaml
values:
  version: "1.0"
  updated_at: 2025-03-01

  hierarchy:
    - id: family
      name: "家庭"
      weight: 0.9
      children:
        - id: child_wellbeing
          name: "孩子福祉"
          weight: 0.95
        - id: partner_relationship
          name: "伴侣关系"
          weight: 0.85

    - id: health
      name: "健康"
      weight: 0.8

    - id: career
      name: "事业"
      weight: 0.6
      children:
        - id: creative_work
          name: "创造性工作"
          weight: 0.7
        - id: financial_stability
          name: "财务稳定"
          weight: 0.5

    - id: leisure
      name: "休闲"
      weight: 0.4

  decision_contexts:
    - scenario: "周末加班还是陪孩子"
      chosen: family
      reasoning: "孩子成长不可逆，加班可以调整节奏"
      date: 2025-02-15
```

## 情感锚点示例

```yaml
emotional_anchors:
  - id: anchor_1
    type: event
    identifier: "母亲节"
    meaning: "需要特别表达感恩，避免冲突，是修复关系的机会"
    valence: 0.3
    arousal: 0.7
    tags: [家庭, 关系, 年度事件]

  - id: anchor_2
    type: place
    identifier: "老家"
    meaning: "既怀念又焦虑，熟悉与陌生交织，边界模糊"
    valence: -0.2
    arousal: 0.6
    tags: [家庭, 地域, 情感复杂]

  - id: anchor_3
    type: person
    identifier: "孩子第一次叫爸爸"
    meaning: "生命中最幸福的时刻之一，代表新的责任"
    valence: 0.95
    arousal: 0.9
    tags: [家庭, 里程碑, 幸福]

  - id: anchor_4
    type: time
    identifier: "深夜23:00-01:00"
    meaning: "独处思考的黄金时间，灵感高峰"
    valence: 0.5
    arousal: 0.4
    tags: [时间, 创造性, 个人时光]
```

## 教训库模板

每次添加新教训时使用此模板：

```yaml
lesson:
  # 必填字段
  problem: "问题描述（什么出了问题？）"
  cause: "原因分析（为什么出问题？）"
  impact_scope: "影响范围（后果多严重？）"
  corrective_action: "纠偏措施（如何修复？）"

  # 可选字段
  reproduction_steps: "复现步骤"
  status: pending  # pending | fixed | monitoring | wont_fix
  tags: []
  frequency: 1
  related_lessons: []
  related_concepts: []
```
