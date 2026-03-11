# 快速开始

让系统跑起来！

---

## 第一步：初始化

```bash
# 进入项目目录
cd "/Users/xiamingxing/Desktop/通用认知操作系统内核/02-practices"

# 运行初始化脚本
chmod +x setup-ai.sh
./setup-ai.sh
```

这会创建 `~/.ai/` 目录结构。

---

## 第二步：安装 Ollama

```bash
# macOS
brew install ollama

# 运行模型
ollama run qwen2.5-coder:7b
```

---

## 第三步：开始使用

### 记录教训

```
你：我想记录一个教训，今天写代码时赶时间没检查模块是否存在...
```

LLM 会：
1. 读取 `~/.ai/prompts/analyze-lesson.md`
2. 读取 `~/.ai/templates/lesson-template.md`
3. 分析你的输入
4. 生成结构化教训
5. 写入 `~/.ai/lessons/2025/03/11.yaml`

### 查询教训

```
你：提醒我别再犯同样的错
```

LLM 会：
1. 读取 `~/.ai/prompts/query-lessons.md`
2. 搜索教训索引
3. 返回相关建议

---

## 文件结构

```
~/.ai/
├── lessons/              # 教训库
│   ├── _index.yaml    # 索引
│   └── 2025/
│       └── 03/
│           └── 11.yaml
│
├── patterns/            # 模式库
│   └── _index.yaml
│
├── templates/           # 模板
│   ├── lesson_template.md
│   └── pattern_template.md
│
├── prompts/            # Prompt
│   ├── analyze-lesson.md
│   └── query_lessons.md
│
├── examples/           # 示例
│   └── sample-lessons.md
│
├── context/            # 上下文
│   └── session.yaml
│
└── context-architecture.md  # 架构参考
```

---

## 核心Prompt

### analyze-lesson.md

让LLM帮你分析教训：

```
你是元协议助手，擅长从经验中提取教训。

用户描述了一个经历，请帮我：
1. 提取并整理问题描述
2. 分析根本原因
3. 评估影响范围
4. 提出修复措施

请按 lesson_template.md 格式输出。
```

### query-lessons.md

让LLM帮你检索：

```
你是元协议助手，擅长从教训库中检索。

用户的问题是：[用户问题]
请从教训库中找到相关教训，给出建议。
```

---

## 常用操作

| 操作 | 怎么做 |
|-----|--------|
| 记录教训 | 告诉LLM"我想记录一个教训..." |
| 查询教训 | 告诉LLM"提醒我别再犯..." |
| 分析模式 | 告诉LLM"分析我的问题模式..." |
| 更新索引 | LLM会自动更新 |

---

## 下一步

1. 运行 `./setup-ai.sh`
2. 安装 Ollama
3. 告诉 LLM 你想记录一个教训

开始吧！
