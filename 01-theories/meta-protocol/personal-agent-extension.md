# 个人智能体协议扩展

元协议 v2.2 的个人智能体应用扩展

## 概述

本文档将元协议应用于个人AI智能体的构建，形成"个人智能体协议"。核心思想：
- **AI负责"如何做"，你负责"为何做"**
- 智能体是能力的放大器，而非体验的替代品

## 与元协议的映射

| 个人智能体组件 | 元协议对应 |
|---------------|-----------|
| 知识库 | 个人本体 (op7) |
| 推理机 | 元协议操作集 (op1-op7) |
| 学习器 | 闭环验证 + 演化引擎 (op4-op6) |

## 智能体架构

### 核心三抽象

```
┌─────────────────────────────────────────┐
│            自适应推理机                  │
│  (元协议操作集 + 多智能体协同)           │
└──────────────────┬──────────────────────┘
                   │
        ┌──────────┴──────────┐
        ▼                     ▼
┌───────────────┐    ┌───────────────┐
│   知识库      │◄──►│   学习器      │
│ (个人本体)    │    │ (教训+演化)   │
└───────────────┘    └───────────────┘
```

### 多智能体协同

```yaml
multi_agent_system:
  coordinator:
    role: 任务分解和路由
    tools: [task_tree, agent_router]

  domain_agents:
    - name: writing
      model: qwen2.5-coder
      ontology: writing_ontology
    - name: coding
      model: deepseek-r1
      ontology: coding_ontology
    - name: health
      model: glm4-flash
      ontology: health_ontology
```

## 操作实现

### op1: 未来回望

个人智能体中的应用：

```python
async def op1_future_backlook(goal: str) -> dict:
    """从目标倒推计划路径"""

    # 1. 获取长期目标
    long_term_goal = knowledge.query(f"目标: {goal}")

    # 2. 倒推关键里程碑
    milestones = [
        "明确目标",
        "分解任务",
        "分配资源",
        "执行监控",
        "复盘优化"
    ]

    # 3. 检索历史类似目标
    similar = lessons.query_tags([goal, "目标设定"])

    return {
        "goal": goal,
        "milestones": milestones,
        "historical_lessons": similar,
        "suggested_path": "..."
    }
```

### op2: 多视角分析

模拟不同决策者视角：

```python
async def op2_multiperspective(scenario: str) -> dict:
    """多视角分析决策"""

    perspectives = [
        {
            "name": "现在的你",
            "context": knowledge.get_context("当前状态")
        },
        {
            "name": "十年后的你",
            "context": knowledge.get_context("长期目标")
        },
        {
            "name": "理想自我",
            "context": knowledge.get_context("价值观")
        }
    ]

    # 分别推理
    results = []
    for p in perspectives:
        analysis = await reasoning_engine.analyze(
            scenario=scenario,
            context=p["context"]
        )
        results.append({
            "perspective": p["name"],
            "analysis": analysis
        })

    return results
```

### op3: 反事实检验

推演不同选择的后果：

```python
async def op3_counterfactual(decision: str, options: list) -> dict:
    """反事实检验"""

    results = []
    for option in options:
        # 模拟执行
        outcome = await simulation.run(
            action=option,
            context=knowledge.get_current_context()
        )

        # 检索历史类似情况
        similar = lessons.query_similar(option)

        results.append({
            "option": option,
            "projected_outcome": outcome,
            "historical_similar": similar
        })

    return results
```

### op4: 闭环验证

对比预期与实际：

```python
async def op4_closed_loop(task: dict, result: dict) -> lesson:
    """闭环验证生成教训"""

    expected = task["expected"]
    actual = result["actual"]

    diff = calculate_diff(expected, actual)

    if diff > threshold:
        lesson = {
            "problem": f"预期 {expected}, 实际 {actual}",
            "cause": analyze_cause(diff),
            "impact_scope": result.get("impact"),
            "corrective_action": suggest_fix(diff)
        }

        # 存入教训库
        lessons.add(lesson)

        # 可能触发 op6 演化
        if should_evolve(lesson):
            await op6_self_evolution()

    return lesson
```

### op5: 过程审计

分析执行效率：

```python
async def op5_audit(logs: list) -> dict:
    """过程审计"""

    # 分析耗时
    time_analysis = analyze_time(logs)

    # 识别瓶颈
    bottlenecks = identify_bottlenecks(time_analysis)

    # 评估策略选择
    strategy_eval = evaluate_strategy(logs)

    # 生成建议
    suggestions = generate_suggestions(
        bottlenecks=bottlenecks,
        strategy=strategy_eval
    )

    return {
        "bottlenecks": bottlenecks,
        "strategy_score": strategy_eval,
        "suggestions": suggestions
    }
```

### op6: 自我进化

教训聚类与模式提炼：

```python
async def op6_self_evolution() -> dict:
    """自我进化"""

    # 1. 聚类近期教训
    recent_lessons = lessons.get_recent(n=50)
    clusters = cluster_lessons(recent_lessons)

    # 2. 识别新模式
    new_patterns = []
    for cluster in clusters:
        if cluster.frequency > 3:
            pattern = extract_pattern(cluster)
            new_patterns.append(pattern)

    # 3. 更新知识库
    if new_patterns:
        knowledge.add_patterns(new_patterns)

    # 4. 优化提示词（可选）
    suggestions = optimize_prompts(new_patterns)

    return {
        "clusters": clusters,
        "new_patterns": new_patterns,
        "suggestions": suggestions
    }
```

### op7: 知识优先

启动时预加载知识：

```python
async def op7_knowledge_first(user_id: str) -> dict:
    """知识优先检索"""

    # 1. 加载用户上下文
    context = user_context.load(user_id)

    # 2. 检索高频教训
    high_freq = lessons.get_high_freq(user_id, n=10)

    # 3. 检索相关模式
    recent_tasks = history.get_recent_tasks(user_id, n=5)
    patterns = patterns.query_tasks(recent_tasks)

    # 4. 加载价值观
    values = ontology.get_values(user_id)

    return {
        "context": context,
        "lessons": high_freq,
        "patterns": patterns,
        "values": values
    }
```

## 边界协议

### 权限边界

```yaml
permission_boundaries:
  read:
    - knowledge/lessons
    - knowledge/patterns
    - knowledge/ontology

  write:
    - knowledge/lessons (append only)
    - history/sessions

  execute:
    - tools/calendar
    - tools/email
    - tools/search

  denied:
    - external_api (without explicit approval)
    - file_system (sandbox only)
```

### 升级协议

```yaml
escalation:
  triggers:
    - uncertain_response
    - ethical_concern
    - user_disagreement

  levels:
    1: "承认不确定，询问用户"
    2: "提供选项，请用户决策"
    3: "明确标记风险，寻求确认"
    4: "拒绝执行，解释原因"
```

### 熔断机制

```yaml
circuit_breaker:
  error_threshold: 3
  timeout: 300

  recovery:
    - pause_agent
    - log_error
    - notify_user
    - await_acknowledgment
```

## 冷启动策略

详见 [实践/个人AI基础设施/冷启动方案](../02-practices/personal-ai-infra/cold-start-solution.md)

## 实施路径

### Phase 1: 智能体外壳（1周）
1. 初始化 `~/ai/` 目录
2. 部署本地模型（Ollama）
3. 实现最简单的教训记录

### Phase 2: 第一个智能体（1个月）
选择最频繁需求（写作助手）
- LangChain 搭建
- 集成 op7 教训检索
- 手动评分与教训记录

### Phase 3: 引入演化引擎（3个月）
- ChromaDB 向量检索
- op5 过程审计
- op1 雏形

### Phase 4: 扩展智能体家族（6个月）
- 育儿智能体
- 健康智能体
- 编程智能体

### Phase 5: 自举验证（1年）
- 新版本生成
- 沙盒对比
- 自动回滚

## 总结

个人智能体 = 元协议 × 三个核心抽象 × 个人本体

这套系统让你：
- 拥有真正个性化的AI伙伴
- 数据主权完全掌握
- 持续进化，与你共同成长
