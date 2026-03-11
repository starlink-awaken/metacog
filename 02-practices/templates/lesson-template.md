# 教训模板

记录和分析经验教训的标准格式。

## 模板版本

```yaml
template_version: "1.0"
```

## 完整格式

```yaml
lesson:
  # 必需字段
  id: "lesson-YYYY-MM-DD-XXX"
  date: "YYYY-MM-DD"

  problem: |
    用一段话描述具体出了什么问题
    - 发生了什么
    - 在什么场景下

  cause: |
    分析问题的根本原因
    - 直接原因
    - 中间原因
    - 根本原因

  impact: |
    这个问题的影响范围
    - 短期影响
    - 长期影响

  fix: |
    具体如何修复或避免
    1. 立即可行的措施
    2. 长期改进

  # 标签
  tags:
    - [领域，如：编程/写作/决策]
    - [类型，如：效率/质量/方法]
    - [状态，如：新/重复/模式]

  # 状态
  status: pending  # pending | fixed | monitoring | wont_fix

  # 置信度（LLM评估）
  confidence:
    cause_analysis: 0.0-1.0
    fix_effectiveness: 0.0-1.0

  # 关联
  related_lessons: []

  # 验证记录
  validation: []

# 元数据
meta:
  created_by: "human | LLM"
  generation_prompt: "prompt_id"
  template_version: "1.0"
```

## 简化格式

```yaml
lesson:
  id: "lesson-YYYY-MM-DD-XXX"
  date: "YYYY-MM-DD"

  problem: "一句话描述问题"

  cause: "原因分析"

  fix: "解决措施"

  tags: []

  status: pending
```

## 使用说明

### 何时记录

- 任务完成后的复盘
- 遇到错误或问题
- 决策后验证效果
- 重要经历后的反思

### 记录步骤

1. **描述问题** - 客观描述发生了什么
2. **分析原因** - 区分直接/间接/根本原因
3. **评估影响** - 明确影响范围
4. **制定措施** - 具体的可执行行动
5. **设定验证** - 明确如何验证修复有效

### LLM辅助

使用 `prompts/analyze-lesson.md` 让LLM帮你分析和格式化。
