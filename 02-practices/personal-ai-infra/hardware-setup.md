# 硬件配置指南

## 设备角色分工

| 设备 | 角色 | 规格 | 适合模型 |
|-----|------|------|---------|
| 联想Y7000P | 重计算节点 | 48GB RAM + 8GB VRAM | 编程/推理模型 |
| Mac mini | 日常服务节点 | Apple Silicon | 极速响应模型 |
| MacBook Pro | 移动客户端 | 便携 | 轻量Agent |

## 联想Y7000P 配置

### 角色定位
- **重计算任务**：编程（Qwen3-Coder-Next）、复杂推理（DeepSeek-R1）
- **模型存储**：大模型文件（~20GB+）

### 推荐配置

```bash
# 使用 Ollama 保持模型常驻
# 配置方法：编辑 ~/.ollama/config.yaml
gpu_layers: 35  # 根据显存调整
threads: 8
num_ctx: 8192
```

### 推荐模型

| 模型 | 量化 | 显存需求 | 用途 |
|-----|------|---------|------|
| Qwen3-Coder-Next | Q3 | ~16GB | 编程 |
| DeepSeek-R1-Distill-Qwen-32B | Q4 | ~20GB | 复杂推理 |
| Qwen2.5-14B | Q4 | ~10GB | 综合 |

### 优化建议

1. 将模型文件存放在 SSD（系统盘）
2. 使用 tmpfs 缓存高频访问数据：
   ```bash
   # /etc/fstab 添加
   tmpfs /tmp/ai tmpfs size=16G 0 0
   ```
3. 保持 Ollama 服务常驻后台运行

## Mac mini 配置

### 角色定位
- **日常服务**：意图识别、轻量对话
- **API服务**：为其他设备提供 REST API
- **数据库**：向量数据库、知识库存储

### 推荐配置

```bash
# 使用 Ollama + Metal 加速
# 配置方法：编辑 ~/.ollama/config.yaml
gpu_layers: 99  # 使用全部 Metal
threads: 8
```

### 推荐模型

| 模型 | 量化 | 内存需求 | 用途 |
|-----|------|---------|------|
| GLM-4.7-Flash | Q4 | ~4GB | 极速对话 |
| Qwen2.5-7B | Q4 | ~5GB | 轻量推理 |
| bge-m3 | - | ~1GB | 向量嵌入 |

### 优化建议

1. 使用 Apple Metal 加速推理
2. 部署 FastAPI 服务：
   ```python
   # api/main.py
   from fastapi import FastAPI
   import ollama

   app = FastAPI()

   @app.post("/chat")
   def chat(message: dict):
       response = ollama.chat(
           model='glm4-flash',
           messages=[{"role": "user", "content": message["text"]}]
       )
       return response
   ```
3. 使用 Redis 缓存高频查询

## MacBook Pro 配置

### 角色定位
- **移动客户端**：随时随地调用智能体
- **开发环境**：编写智能体代码
- **临时任务**：轻量推理

### 推荐配置

1. 安装 VS Code + Continue.dev 插件
2. 配置远程连接 Y7000P/Mac mini
3. 使用 iPad 作为扩展显示器

### 优化建议

1. 使用 VS Code Remote 连接重计算节点
2. 配置 SSH 密钥实现无密码登录
3. 使用 tmux 保持会话

## 网络配置

### 局域网设置

```bash
# Y7000P (Windows)
# 启动 Ollama 并监听局域网
set OLLAMA_HOST=0.0.0.0:11434

# Mac mini (macOS/Linux)
# 启动 Ollama 并监听局域网
export OLLAMA_HOST=0.0.0.0:11434
```

### 访问配置

在 MacBook Pro 上配置连接：

```bash
# ~/.ssh/config
Host y7000p
    HostName 192.168.1.x
    User username
    Port 22

Host macmini
    HostName 192.168.1.y
    User username
    Port 22
```

## 电力管理

### Y7000P
- 始终接通电源运行
- 设置高性能电源模式
- 禁用睡眠

### Mac mini
- 接通电源
- 永不睡眠

### MacBook Pro
- 按需使用电池
- 设置节能选项

## 下一步

完成硬件配置后，继续 [软件栈安装](./software-stack.md)
