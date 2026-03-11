# 目录结构设计

## 推荐的目录结构

```
~/ai-infra/
├── models/              # 存放下载的模型文件（软链或直接存储）
│   ├── qwen2.5-coder/  # 编程模型
│   ├── glm4-flash/     # 日常对话模型
│   └── deepseek-r1/    # 推理模型
│
├── agents/             # 各智能体配置（YAML）
│   ├── coordinator/    # 协调智能体
│   │   ├── prompt.md
│   │   └── config.yaml
│   ├── writing/        # 写作智能体
│   │   ├── prompt.md
│   │   └── tools.yaml
│   ├── coding/         # 编程智能体
│   │   ├── prompt.md
│   │   └── tools.yaml
│   └── health/         # 健康智能体
│       ├── prompt.md
│       └── tools.yaml
│
├── knowledge/          # 知识库
│   ├── lessons/        # 教训库（结构化YAML）
│   │   ├── 2024.yaml
│   │   └── 2025.yaml
│   ├── patterns/       # 模式库（可复用流程）
│   │   ├── writing_routine.yaml
│   │   └── coding_workflow.yaml
│   ├── ontology/       # 个人本体
│   │   ├── concepts.yaml
│   │   ├── relations.yaml
│   │   ├── axioms.yaml
│   │   ├── values.yaml
│   │   └── emotions.yaml
│   └── _index.md      # 目录索引（50 token 快速定位）
│
├── tools/             # 工具调用脚本
│   ├── calendar.py    # 日历集成
│   ├── email.py       # 邮件集成
│   ├── search.py      # 搜索引擎
│   └── sandbox/       # 代码执行沙箱
│       └── docker-compose.yml
│
├── data/              # 本地数据
│   ├── calendar/      # 日历缓存
│   ├── email/         # 邮件缓存
│   └── cache/         # 临时缓存
│
├── config.yaml        # 全局配置
├── .env               # 环境变量（不提交）
└── docker-compose.yml # 整体服务编排
```

## 详细说明

### models/

模型文件存储目录，建议使用软链指向实际模型位置：

```bash
ln -s ~/.ollama/models ~/ai-infra/models
```

### agents/

每个智能体一个子目录，包含：

- `prompt.md` - 提示词模板
- `config.yaml` - 配置文件
- `tools.yaml` - 可用工具列表

示例 `agents/writing/config.yaml`：

```yaml
agent:
  name: "写作助手"
  model: "qwen2.5-coder:7b"
  temperature: 0.7
  max_tokens: 4096

system_prompt: "你是一个专业的写作助手..."

tools:
  - calendar
  - search
  - file_read
```

### knowledge/

知识库的核心目录，参考 [个人本体论](../01-theories/personal-ontology/)

#### lessons/

按年归档的教训库：

```yaml
# lessons/2025.yaml
lessons:
  - id: lesson_001
    problem: "..."
    cause: "..."
    corrective_action: "..."
    status: pending
    tags: []
```

#### _index.md

快速导航索引，建议 50 token 以内：

```markdown
# 知识库索引

## 教训
- 按年：2024/, 2025/

## 模式
- writing_routine - 写作流程
- coding_workflow - 编程流程

## 本体
- concepts.yaml - 核心概念
- relations.yaml - 关系网络
- values.yaml - 价值观体系
```

### tools/

工具实现脚本：

```python
# tools/calendar.py
from typing import List, Dict
import httpx

async def get_events(start: str, end: str) -> List[Dict]:
    """获取日历事件"""
    # CalDAV 集成
    pass

async def create_event(title: str, start: str, end: str) -> Dict:
    """创建日历事件"""
    pass
```

### config.yaml

全局配置：

```yaml
version: "1.0"

ollama:
  host: "http://localhost:11434"
  default_model: "glm4-flash"

vector_db:
  type: "chroma"
  path: "./data/chroma"

redis:
  host: "localhost"
  port: 6379

agents:
  default_timeout: 300
  max_retries: 3

paths:
  knowledge: "./knowledge"
  tools: "./tools"
  data: "./data"
```

## 版本控制

```bash
# .gitignore
.env
data/
models/
*.log
__pycache__/
```

```bash
# 初始化
git init
git add .
git commit -m "Initial: personal AI infrastructure"
```

## 快速初始化脚本

```bash
#!/bin/bash
# scripts/init.sh

mkdir -p ~/ai-infra/{models,agents/{coordinator,writing,coding,health},knowledge/{lessons,patterns,ontology},tools/{sandbox},data/{calendar,email,cache}}

# 创建模板文件
cat > ~/ai-infra/knowledge/_index.md << 'EOF'
# 知识库索引
EOF

cat > ~/ai-infra/config.yaml << 'EOF'
version: "1.0"
EOF

echo "✓ 目录结构初始化完成"
```

## 下一步

完成目录结构设计后，继续 [冷启动方案](./cold-start-solution.md)
