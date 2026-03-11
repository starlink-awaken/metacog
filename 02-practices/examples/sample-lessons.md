# 示例教训

展示标准格式的教训记录。

---

## 示例1：编程问题

```yaml
lesson:
  id: "lesson-2025-03-10-001"
  date: "2025-03-10"

  problem: |
    在Python项目中，import了一个不存在的模块名导致运行时报错 ModuleNotFoundError

  cause: |
    1. 直接原因：拼写错误，import了不存在的模块名
    2. 中间原因：没有使用IDE的自动补全和linting
    3. 根本原因：赶时间，跳过了代码检查步骤

  impact: |
    - 浪费15分钟排查问题
    - 延迟了任务进度
    - 影响当天心情

  fix: |
    1. 编写代码时使用IDE的自动补全确认模块存在
    2. 提交代码前运行基本检查（pytest/fastlint）
    3. 给自己设定强制code review规则

  tags:
    - 编程
    - Python
    - 代码质量

  status: fixed

  confidence:
    cause_analysis: 0.85
    fix_effectiveness: 0.70

  validation:
    - date: "2025-03-11"
      result: "有效"
      note: "使用了IDE linting，没再犯"

meta:
  created_by: "LLM"
  template_version: "1.0"
```

---

## 示例2：写作问题

```yaml
lesson:
  id: "lesson-2025-03-09-002"
  date: "2025-03-09"

  problem: |
    写小说第三章时，开头不知道怎么写，纠结了1小时

  cause: |
    1. 直接原因：完美主义，总想写出完美的开头
    2. 中间原因：没有先写内容再调整
    3. 根本原因：把"开头"想得太重要

  impact: |
    - 浪费1小时在无意义的纠结上
    - 影响了写作进度

  fix: |
    1. 从中间精彩片段开始写，不追求顺序
    2. 开头用占位符，后续再补
    3. 告诉自己：开头可以改100遍，先写出来

  tags:
    - 写作
    - 方法
    - 心理

  status: fixed

  confidence:
    cause_analysis: 0.80
    fix_effectiveness: 0.75

  validation:
    - date: "2025-03-10"
      result: "有效"
      note: "跳过了开头，先写了第四章"

meta:
  created_by: "LLM"
  template_version: "1.0"
```

---

## 示例3：决策问题

```yaml
lesson:
  id: "lesson-2025-03-08-003"
  date: "2025-03-08"

  problem: |
    犹豫要不要接受一个项目，花了3天调研分析，错过了最佳时机

  cause: |
    1. 直接原因：过度分析，收集了过多信息
    2. 中间原因：害怕做出错误决策
    3. 根本原因：没有明确决策标准

  impact: |
    - 浪费3天时间
    - 机会成本
    - 陷入"分析瘫痪"

  fix: |
    1. 设定决策截止日期
    2. 准备3个选项就停止调研
    3. 明确"足够好"的标准，而非"最优"

  tags:
    - 决策
    - 效率
    - 心理

  status: monitoring

  confidence:
    cause_analysis: 0.75
    fix_effectiveness: 0.60

  related_lessons:
    - id: "lesson-2025-03-05-015"
      relation: "类似过度分析"

meta:
  created_by: "LLM"
  template_version: "1.0"
```

---

## 示例4问题：健康

```yaml
lesson:
  id: "lesson-2025-03-07-004"
  date: "2025-03-07"

  problem: |
    凌晨2点还在写代码，第二天精神很差，效率极低

  cause: |
    1. 直接原因：没有设定截止时间
    2. 中间原因：陷入心流，忘记时间
    3. 根本原因：没有尊重自己的身体节律

  impact: |
    - 第二天工作效率降低50%
    - 影响家人相处时间
    - 连续几天状态不佳

  fix: |
    1. 设定明确的结束时间（23:00）
    2. 23:00后不看代码，做简单整理
    3. 建立"睡前仪式"

  tags:
    - 健康
    - 睡眠
    - 工作节奏

  status: fixed

  confidence:
    cause_analysis: 0.90
    fix_effectiveness: 0.85

  validation:
    - date: "2025-03-08"
      result: "有效"
    - date: "2025-03-09"
      result: "有效"

meta:
  created_by: "LLM"
  template_version: "1.0"
```
