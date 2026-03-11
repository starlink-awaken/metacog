# 快速入门

5分钟了解项目，10分钟开始实践。

## 这是什么？

一个**认知操作系统框架**，帮助你：
- 构建能自我进化的AI系统
- 将个人知识形式化
- 派生领域专用协议

## 核心理念

> AI负责"如何做"，你负责"为何做"

## 快速理解

### 1. 认知细胞（三核心）

```
边界(B) ─────┐
             ├──→ 自我演进
处理器(P) ────┤
             │
知识库(K) ───┘
```

- **知识库K**：记忆、经验、价值观
- **处理器P**：推理、决策、学习
- **边界B**：感知输入、行动输出

### 2. 元协议（操作集）

| 操作 | 功能 |
|-----|------|
| op1 | 未来回望 |
| op2 | 多视角分析 |
| op3 | 反事实检验 |
| op4 | 闭环验证 |
| op5 | 过程审计 |
| op6 | 自我进化 |
| op7 | 知识优先 |

### 3. 演化引擎

```
行动 → 反馈 → 教训 → 模式 → 系统更新
```

## 立即开始

### 选项A：搭建个人AI（推荐）

1. 安装Ollama：
```bash
brew install ollama
```

2. 运行模型：
```bash
ollama run qwen2.5-coder:7b
```

3. 创建你的知识库目录：
```bash
mkdir -p ~/ai/{lessons,patterns,ontology}
```

详细指南：[个人AI基础设施](./02-practices/personal-ai-infra/)

### 选项B：理解理论

1. 阅读认知细胞理论 → [theory.md](./01-theories/cognitive-cell/theory.md)
2. 理解元协议 → [meta-protocol-v2.2.md](./01-theories/meta-protocol/meta-protocol-v2.2.md)

### 选项C：派生协议

查看现有协议 → [04-applications/](./04-applications/)

## 文档索引

| 你想... | 看这个 |
|--------|--------|
| 理解整体框架 | [README](./README.md) |
| 深入理论 | [01-theories/](01-theories/) |
| 搭建实践系统 | [02-practices/personal-ai-infra/](02-practices/personal-ai-infra/) |
| 派生新协议 | [04-applications/](04-applications/) |
| 理解认知模型 | [cognitive-cell/](01-theories/cognitive-cell/) |

## 常见问题

**Q: 需要编程基础吗？**
A: 理论部分不需要，实践部分需要基础。

**Q: 能做什么？**
A: 构建个人AI助手、写作系统、知识管理系统等。

**Q: 从哪里开始？**
A: 从QUICKSTART开始，然后选择理论或实践路径。
