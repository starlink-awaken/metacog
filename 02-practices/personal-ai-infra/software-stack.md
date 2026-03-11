# 软件栈安装指南

## 容器化环境

### Docker 安装

**Windows (Y7000P)**
```powershell
# 使用 WSL2
wsl --install
# 然后在 WSL2 中安装 Docker
sudo apt-get update
sudo apt-get install docker.io
sudo systemctl start docker
```

**macOS (Mac mini/MacBook Pro)**
```bash
# 使用 Homebrew
brew install --cask docker
# 启动 Docker Desktop
```

### Docker Compose

创建 `docker-compose.yml`：

```yaml
version: '3.8'

services:
  # 向量数据库
  chromadb:
    image: chromadb/chroma:latest
    ports:
      - "8000:8000"
    volumes:
      - ./data/chroma:/chroma/chroma

  # FastAPI 服务
  api:
    build: ./api
    ports:
      - "8001:8001"
    environment:
      - OLLAMA_HOST=http://host.docker.internal:11434
    depends_on:
      - chromadb

  # 代码沙箱
  sandbox:
    image: codercom/code-server:latest
    ports:
      - "8080:8080"
    volumes:
      - ./projects:/home/coder/project
```

## 模型运行框架

### Ollama（推荐）

**安装**

```bash
# macOS
brew install ollama

# Linux (WSL2)
curl -fsSL https://ollama.com/install.sh | sh

# Windows
# 下载安装包：https://github.com/ollama/ollama/releases
```

**配置**

```bash
# 创建配置文件
mkdir -p ~/.ollama
cat > ~/.ollama/config.yaml <<EOF
gpu_layers: 35
threads: 8
num_ctx: 8192
EOF
```

**常用命令**

```bash
# 列出可用模型
ollama list

# 拉取模型
ollama pull qwen2.5-coder:7b
ollama pull glm4-flash

# 启动服务
ollama serve

# 运行模型
ollama run qwen2.5-coder:7b
```

### LM Studio（可选，用于快速体验）

```bash
# macOS
brew install lm-studio

# Windows
# 下载：https://lmstudio.ai/
```

## 智能体框架

### LangChain

```bash
# Python 环境
python -m venv venv
source venv/bin/activate  # Linux/macOS
# Windows: venv\Scripts\activate

pip install langchain langchain-community langchain-ollama
```

### Dify（社区版）

```bash
# 使用 Docker 部署
git clone https://github.com/langgenius/dify.git
cd dify/docker
cp .env.example .env
docker-compose up -d
```

访问 http://localhost:3000 配置 Dify。

### AutoGen

```bash
pip install pyautogen
```

## 数据库

### ChromaDB（向量数据库）

```bash
pip install chromadb
```

**持久化配置**：

```python
import chromadb

client = chromadb.PersistentClient(path="./chroma_db")
collection = client.get_or_create_collection("lessons")
```

### Redis（缓存）

```bash
# Docker 部署
docker run -d -p 6379:6379 redis:latest
```

```python
import redis

r = redis.Redis(host='localhost', port=6379, db=0)
r.set('key', 'value')
```

## API 框架

### FastAPI

```bash
pip install fastapi uvicorn pydantic httpx
```

**创建服务**：

```python
# api/main.py
from fastapi import FastAPI
from pydantic import BaseModel
import ollama

app = FastAPI()

class ChatRequest(BaseModel):
    model: str = "glm4-flash"
    message: str

@app.post("/chat")
def chat(request: ChatRequest):
    response = ollama.chat(
        model=request.model,
        messages=[{"role": "user", "content": request.message}]
    )
    return response["message"]["content"]

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8001)
```

**运行**：

```bash
uvicorn api.main:app --reload
```

## 开发工具

### VS Code 插件

1. **Continue.dev** - AI 编程助手
2. **YAML** - YAML 语法高亮
3. **Remote-SSH** - 远程开发

### 意图树插件（可选）

配置 IDE 嵌入用户上下文：

```xml
<!-- IDE 设置中的自定义指令 -->
<user_context>
  <name>用户</name>
  <role>个人开发者，小说作者</role>
  <preferences>极简、优雅、高信噪比</preferences>
  <rules>
    <rule>所有回复优先使用中文</rule>
    <rule>复杂任务需输出思考链</rule>
  </rules>
  <knowledge_base_path>~/ai/</knowledge_base_path>
</user_context>
```

## 下一步

完成软件栈安装后，继续 [目录结构](./directory-structure.md)
