# 实践层

将理论转化为可操作指南。

## 核心文档

### 实践指南

- [个人AI基础设施指南](./personal-ai-infra/) - 搭建你自己的AI系统
- [上下文窗口解决方案](./context-architecture.md) - 解决LLM上下文有限问题
- [模板与Prompt索引](./templates-index.md) - 快速导航

### 目录结构

```
02-practices/
├── personal-ai-infra/      # 个人AI基础设施搭建
│   ├── hardware-setup.md
│   ├── software-stack.md
│   ├── directory-structure.md
│   ├── cold-start-solution.md
│   └── ...
│
├── context-architecture.md   # 上下文架构（三层加载）
│
├── templates/               # 模板库
│   ├── lesson-template.md
│   └── pattern-template.md
│
├── prompts/                 # Prompt库
│   ├── analyze-lesson.md
│   └── query-lessons.md
│
├── examples/                # 示例库
│   └── sample-lessons.md
│
├── protocols/              # 协议模板
│
└── templates-index.md      # 索引导航
```

## 快速导航

| 你想... | 看这个 |
|--------|--------|
| **让系统跑起来** | [RUN.md](./RUN.md) |
| 搭建AI基础设施 | [personal-ai-infra/](./personal-ai-infra/) |
| 解决上下文窗口问题 | [context-architecture.md](./context-architecture.md) |
| 记录教训 | [templates/lesson-template.md](./templates/lesson-template.md) |
| 检索教训 | [prompts/query-lessons.md](./prompts/query-lessons.md) |
| 参考示例 | [examples/sample-lessons.md](./examples/sample-lessons.md) |
| 派生新协议 | [protocols/](./protocols/) |

## 核心理念

**LLM + Markdown**：
- 只有 MD/YAML 文件
- LLM 处理复杂逻辑
- 文件即存储，即备份

## 快速开始

### 1. 记录教训

```
用户：今天写代码又赶时间没检查模块...

LLM：调用 analyze-lesson.md prompt
     ↓
生成：lesson-2025-03-11-001.yaml
     ↓
写入：~/ai/lessons/2025/03/11.yaml
```

### 2. 检索教训

```
用户：提醒我别再犯同样的错

LLM：调用 query-lessons.md prompt
     ↓
检索：相关教训索引
     ↓
输出：相关教训摘要 + 建议
```

### 3. 提炼模式

```
累计一定数量教训后

LLM：分析教训库
     ↓
识别：反复出现的问题模式
     ↓
生成：pattern-XXX.yaml
```

## 与理论层的对应

| 理论层 | 实践层 |
|--------|--------|
| 元协议 op1-op7 | 工作流指南 |
| 认知细胞模型 | 上下文架构 + Prompt |
| 个人本体论 | 教训/模式模板 |
