# 模式模板

从多个教训中提炼的通用模式。

## 模板版本

```yaml
template_version: "1.0"
```

## 完整格式

```yaml
pattern:
  # 必需字段
  id: "pattern-XXX-YYY"
  name: "模式名称"
  date_identified: "YYYY-MM-DD"

  description: |
    用一段话描述这个模式
    - 什么问题反复出现
    - 根本原因是什么

  # 触发条件
  triggers:
    - condition: "场景1"
      frequency: 10
    - condition: "场景2"
      frequency: 5

  # 解决方案
  solutions:
    - action: "具体行动1"
      effectiveness: 0.0-1.0
      note: "效果说明"
    - action: "具体行动2"
      effectiveness: 0.0-1.0

  # 关联教训
  related_lessons:
    - id: "lesson-XXX"
      relevance: 0.0-1.0

  # 统计
  stats:
    total_occurrences: 15
    first_occurrence: "YYYY-MM-DD"
    last_occurrence: "YYYY-MM-DD"

  # 状态
  status: active  # active | resolved | monitoring

  # 验证
  validation: []

# 元数据
meta:
  template_version: "1.0"
  confidence: 0.0-1.0
```

## 简化格式

```yaml
pattern:
  id: "pattern-XXX"
  name: "模式名称"

  description: "一句话描述"

  triggers:
    - "触发条件1"
    - "触发条件2"

  solutions:
    - "解决方案1"
    - "解决方案2"

  related_lessons:
    - lesson_id_1
    - lesson_id_2
```

## 使用说明

### 何时提炼

- 同一个问题出现3次以上
- 多个教训有共同的根本原因
- 发现了有效的解决方案

### 提炼步骤

1. **聚类** - 找到相关的教训
2. **分析** - 识别共同模式
3. **抽象** - 提炼通用触发条件
4. **验证** - 确认解决方案有效

### 模式类型

| 类型 | 描述 | 示例 |
|-----|------|------|
| 行为模式 | 反复出现的行动 | 赶时间跳检查 |
| 思维模式 | 反复出现的思维 | 过度分析 |
| 决策模式 | 反复出现的决策 | 忽略情感因素 |
| 环境模式 | 反复出现的环境 | 深夜效率高 |
