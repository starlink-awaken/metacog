#!/bin/bash
# AI Infrastructure Setup Script
# 运行此脚本初始化你的AI基础设施

echo "=== AI Infrastructure Setup ==="

# 1. 创建目录结构
echo "[1/4] 创建目录结构..."
mkdir -p ~/.ai/{lessons,patterns,templates,prompts,examples,context,data}

# 2. 创建索引文件
echo "[2/4] 创建索引文件..."

# 教训索引
cat > ~/.ai/lessons/_index.yaml << 'EOF'
# 教训索引
# 按时间: lessons/YYYY/MM/
# 按标签: 通过 tag 检索
index:
  version: "1.0"
  total_lessons: 0
  tags: {}
  timeline: {}
EOF

# 模式索引
cat > ~/.ai/patterns/_index.yaml << 'EOF'
# 模式索引
index:
  version: "1.0"
  total_patterns: 0
  active_patterns: []
EOF

# 上下文
cat > ~/.ai/context/session.yaml << 'EOF'
# 当前会话上下文
# 每次会话开始时加载
session:
  id: ""
  started_at: ""
  user_profile:
    expertise: []
    goals: []
  recent_lessons: []
  current_task: {}
EOF

# 3. 复制模板
echo "[3/4] 复制模板..."

# 获取脚本所在目录的模板
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_DIR="/Users/xiamingxing/Desktop/通用认知操作系统内核/02-practices"

# 复制模板
cp "$PROJECT_DIR/templates/lesson-template.md" ~/.ai/templates/
cp "$PROJECT_DIR/templates/pattern-template.md" ~/.ai/templates/
cp "$PROJECT_DIR/prompts/analyze-lesson.md" ~/.ai/prompts/
cp "$PROJECT_DIR/prompts/query-lessons.md" ~/.ai/prompts/
cp "$PROJECT_DIR/examples/sample-lessons.md" ~/.ai/examples/

# 复制上下文架构参考
cp "$PROJECT_DIR/context-architecture.md" ~/.ai/

echo "[4/4] 设置完成！"

echo ""
echo "=== 目录结构 ==="
ls -la ~/.ai/

echo ""
echo "=== 下一步 ==="
echo "1. 安装 Ollama: brew install ollama"
echo "2. 运行模型: ollama run qwen2.5-coder:7b"
echo "3. 开始记录教训！"
