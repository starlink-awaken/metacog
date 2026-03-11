# 模板与Prompt索引

实践层核心资源导航。

---

## 模板 (templates/)

| 模板 | 用途 |
|------|------|
| [lesson-template.md](./templates/lesson-template.md) | 教训记录标准格式 |
| [pattern-template.md](./templates/pattern-template.md) | 模式提炼格式 |

---

## Prompt (prompts/)

| Prompt | 用途 |
|--------|------|
| [analyze-lesson.md](./prompts/analyze-lesson.md) | 分析并记录教训 |
| [query-lessons.md](./prompts/query-lessons.md) | 检索相关教训 |

---

## 示例 (examples/)

| 示例 | 说明 |
|------|------|
| [sample-lessons.md](./examples/sample-lessons.md) | 标准教训示例集 |

---

## 使用流程

```
1. 用户遇到问题/完成复盘
        ↓
2. 调用 analyze-lesson.md prompt
        ↓
3. LLM分析 → 生成结构化教训
        ↓
4. 按 lesson-template.md 格式写入
        ↓
5. 教训自动进入索引
        ↓
6. 下次遇到问题
        ↓
7. 调用 query-lessons.md prompt
        ↓
8. LLM检索 → 给出相关建议
```

---

## 文件命名规范

### 教训文件

```
lesson-YYYY-MM-DD-XXX.yaml
示例：lesson-2025-03-11-001.yaml
```

### 模式文件

```
pattern-XXX-YYY.yaml
示例：pattern-coding-haste.yaml
```

### 会话文件

```
session-YYYY-MM-DD-XXX.yaml
示例：session-2025-03-11-001.yaml
```
