# 学习器 (Learner)

数字分身的"成长引擎"——驱动系统持续进化。

## 定义

学习器是从行动结果和环境反馈中获取教训，更新知识库，并可能优化推理机策略的系统。它是分身的"学习"组件，负责将经验转化为能力。

## 核心机制

### 闭环验证 (Closed Loop Verification) - op4
```yaml
步骤:
  1. 记录预期结果
  2. 记录实际结果
  3. 对比差异
  4. 识别偏差原因
  5. 生成结构化教训
```

**教训格式**：
```yaml
lesson:
  problem: "..."
  cause: "..."
  impact_scope: "..."
  reproduction_steps: "..."
  corrective_action: "..."
  status: "fixed|pending|monitoring"
```

### 过程审计 (Process Audit) - op5
- 分析推理效率
- 识别瓶颈和冗余
- 记录性能指标
- 生成优化建议

### 自我进化 (Self-Evolution) - op6
- 定期聚类教训库
- 发现高频问题模式
- 提炼可复用模式
- 自动更新知识库

### 自举验证 (Bootstrapping Verification)
- 用当前规则生成新版本配置
- 在沙盒中运行对比
- 若改进超过阈值，自动部署
- 否则保留原配置

## 学习类型

### 经验学习 (From Results)
- 从成功中提取有效模式
- 从失败中识别陷阱

### 观察学习 (From Examples)
- 从他人经验中学习
- 通过阅读获取知识

### 推理学习 (From Structure)
- 从公理推导新结论
- 通过类比扩展知识

## 与知识库的交互

```
行动结果 → 学习器 → 教训生成 → 知识库更新 → 推理机
```

1. **读取**：查询现有教训和模式
2. **写入**：添加新教训
3. **修订**：更新已有教训状态
4. **提炼**：从教训聚类生成新模式

## 异步运行

学习器可以设计为异步运行：

- **即时学习**：关键失败后立即生成教训
- **定期学习**：每周/每月聚类分析
- **触发式学习**：特定条件满足时运行

## 与元协议的对应

| 元协议操作 | 学习器行为 |
|-----------|-----------|
| op4 (闭环验证) | 核心学习机制 |
| op5 (过程审计) | 性能分析与优化建议 |
| op6 (自我进化) | 教训聚类与模式提炼 |
| op1 (未来回望) | 基于历史教训规划未来 |

## 演化引擎

学习器是元协议"演化引擎"的核心实现：

```yaml
evolution_engine:
  triggers:
    - task_completion
    - user_feedback
    - scheduled_analysis

  processes:
    - lesson_extraction
    - pattern_mining
    - axiom_refinement
    - knowledge_versioning

  outputs:
    - updated_knowledge_base
    - refined_inference_strategies
    - performance_report
```

## 持续成长

学习器确保数字分身：
- 不会重复同样的错误
- 持续积累个人智慧
- 随时间变得更懂你
- 逐步实现自举进化
