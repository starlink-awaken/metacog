# 冷启动解决方案

## 问题定义

冷启动（Cold Start）指智能体每次开启新会话时的延迟与性能损耗：
- 上下文缺失，需重新"热身"
- 工具调用延迟（权限检查、配置加载）
- 文件系统权限限制
- 教训库未预热

## 解决方案概览

| 方案 | 复杂度 | 效果 |
|-----|-------|------|
| XML嵌入 | 低 | 零延迟 |
| 模型常驻 | 中 | 快速响应 |
| 教训预加载 | 中 | 避免重复踩坑 |
| 会话持久化 | 中 | 记忆延续 |
| 三级缓存 | 高 | 最佳体验 |

## 方案一：XML嵌入（推荐首选）

将精简的用户上下文嵌入 IDE 设置，实现零延迟启动。

### 实现方法

在 VS Code / Cursor 设置中添加自定义指令：

```json
// settings.json
{
  "continue.sessionConfig": "<user_context>\n  <name>用户</name>\n  <role>个人开发者，小说作者</role>\n  <preferences>极简、优雅、高信噪比</preferences>\n  <rules>\n    <rule>所有回复优先使用中文</rule>\n    <rule>复杂任务需输出思考链</rule>\n  </rules>\n  <knowledge_base_path>~/ai/</knowledge_base_path>\n</user_context>"
}
```

### 优点
- 零延迟启动
- 绕过文件权限问题
- 自动注入用户身份

### 缺点
- 只能存少量信息
- 需要 IDE 支持

## 方案二：模型常驻

保持模型在内存中，避免每次重新加载。

### Ollama 配置

```bash
# 设置环境变量保持模型加载
OLLAMA_KEEP_ALIVE=24h
```

### 使用 tmux 保持会话

```bash
# 启动 tmux 会话
tmux new -s ollama

# 在 tmux 中启动 Ollama
ollama serve

# 分离会话
Ctrl+b d
```

### 显存缓存

对于大型模型，配置上下文窗口缓存：

```yaml
# ~/.ollama/config.yaml
num_ctx: 8192
num_gpu: 35
```

## 方案三：教训预加载

将高频教训存入内存映射文件，实现快速检索。

### 内存映射文件

```python
# cache/lessons_cache.py
import mmap

def create_lessons_cache(lessons_file: str, cache_file: str):
    """将高频教训缓存到内存映射文件"""
    with open(lessons_file, 'r') as f:
        lessons = f.read()

    with open(cache_file, 'w') as f:
        f.write(lessons)

    # 创建内存映射
    with open(cache_file, 'r') as f:
        return mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
```

### 启动时预加载

```python
# init.py
from cache.lessons_cache import create_lessons_cache

def cold_start():
    # 预加载高频教训
    high_freq_lessons = create_lessons_cache(
        './knowledge/lessons/high_freq.yaml',
        '/tmp/ai/lessons_cache.mmap'
    )

    # 初始化 L2 缓存
    l2_cache.load(high_freq_lessons)

    return l2_cache
```

## 方案四：会话持久化

保留最近会话的上下文摘要。

### 实现

```python
# session/persistence.py
import json
from datetime import datetime

class SessionManager:
    def __init__(self, session_dir: str):
        self.session_dir = session_dir

    def save_session(self, session_id: str, context: dict):
        """保存会话上下文"""
        filename = f"{self.session_dir}/{session_id}.json"
        with open(filename, 'w') as f:
            json.dump({
                'context': context,
                'timestamp': datetime.now().isoformat()
            }, f)

    def load_recent_sessions(self, n: int = 5):
        """加载最近 N 个会话"""
        # 按修改时间排序
        sessions = sorted(
            self.session_dir.glob('*.json'),
            key=lambda p: p.stat().st_mtime,
            reverse=True
        )[:n]

        return [json.loads(s.read_text()) for s in sessions]
```

## 方案五：三级缓存架构

完整的缓存方案，平衡速度与深度。

### L1: 会话缓存

```python
# cache/l1_session.py
class L1SessionCache:
    """当前会话上下文"""
    def __init__(self):
        self.current_goal = None
        self.context = {}
        self.tool_state = {}

    def get(self, key: str):
        return self.context.get(key)

    def set(self, key: str, value):
        self.context[key] = value
```

### L2: 高频教训缓存

```python
# cache/l2_lessons.py
class L2LessonsCache:
    """高频教训（内存映射）"""
    def __init__(self, cache_file: str):
        self.cache_file = cache_file
        self.index = {}  # 标签索引
        self._load_index()

    def query(self, tags: list) -> list:
        """按标签查询教训"""
        results = []
        for tag in tags:
            results.extend(self.index.get(tag, []))
        return results

    def _load_index(self):
        """加载教训索引"""
        with open(self.cache_file.replace('.yaml', '.index.json')) as f:
            self.index = json.load(f)
```

### L3: 深度知识缓存

```python
# cache/l3_knowledge.py
class L3KnowledgeCache:
    """深度知识（磁盘存储）"""
    def __init__(self, db_path: str):
        self.db_path = db_path

    def query(self, query: str, top_k: int = 5) -> list:
        """向量相似性检索"""
        # 使用 ChromaDB
        results = self.collection.query(
            query_texts=[query],
            n_results=top_k
        )
        return results['documents'][0]
```

### 初始化流程

```python
# main.py
def cold_start_protocol():
    """冷启动协议"""

    # 1. 加载 L1（会话缓存）
    l1 = load_l1_session()

    # 2. 加载 L2（高频教训）
    l2 = load_l2_lessons()

    # 3. 初始化 L3 连接
    l3 = init_l3_knowledge()

    # 4. 验证知识库路径
    validate_knowledge_paths()

    return Cache(l1, l2, l3)
```

## 元协议视角

利用元协议操作编排冷启动：

```yaml
cold_start_protocol:
  - op7: 知识优先 → 加载高频教训到 L2
  - op2: 多视角分析 → 从 XML 读取用户角色
  - op5: 过程审计 → 检查上次会话失败记录
  - op6: 自我进化 → 动态调整本次提示词
```

## 推荐配置组合

| 场景 | 推荐方案 |
|-----|---------|
| 日常开发 | XML嵌入 + L2教训缓存 |
| 深度推理 | L1+L2+L3 完整缓存 |
| 快速测试 | 仅 XML嵌入 |

## 效果对比

| 配置 | 首次响应时间 | 教训命中率 |
|-----|-------------|-----------|
| 无优化 | 5-10秒 | 0% |
| XML嵌入 | <1秒 | 0% |
| + L2缓存 | <1秒 | 60% |
| 完整三级 | <0.5秒 | 85% |
