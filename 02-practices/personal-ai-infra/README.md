# 个人AI基础设施

搭建指南——如何构建自己完全掌握的智能体系统。

## 概述

基于你的硬件配置（联想Y7000P 48GB+8G显存、Mac mini、MacBook Pro）和元协议框架，本指南提供从零搭建个人AI基础设施的完整路径。

## 为什么现在

1. **硬件就绪**：已有足够运行本地模型的设备
2. **技术成熟**：开源模型和框架已足够完善
3. **竞争壁垒**：个人知识库+定制智能体 = 数字分身
4. **学习曲线**：现在是掌握智能体设计的最佳时机

## 核心理念

> **AI负责"如何做"，你负责"为何做"**

智能体是能力的放大器，而非体验的替代品。

## 阶段划分

### 第一阶段：基础环境搭建（1-2周）
详见 [硬件配置](./hardware-setup.md)

### 第二阶段：软件栈安装（1周）
详见 [软件栈](./software-stack.md)

### 第三阶段：目录结构初始化（1天）
详见 [目录结构](./directory-structure.md)

### 第四阶段：核心能力构建（1个月）
详见 [冷启动方案](./cold-start-solution.md)

## 与项目的关联

- 本模块是元协议的具体**实现指南**
- 利用 [核心抽象](../01-theories/cognitive-cell/) 设计智能体架构
- 遵循 [个人本体论](../01-theories/personal-ontology/) 构建知识系统

## 快速开始

```bash
# 今晚：在Y7000P上安装Ollama
brew install ollama
ollama run qwen2.5-coder:7b

# 明天：创建目录结构
mkdir -p ~/ai/{models,agents,knowledge/{lessons,patterns},tools,data}
touch ~/ai/knowledge/lessons/_index.md

# 本周：用Dify搭建最简单的智能体
# 参考 software-stack.md
```

## 硬件资源规划

| 设备 | 角色 | 运行模型 |
|-----|------|---------|
| Y7000P | 重计算节点 | Qwen3-Coder-Next, DeepSeek-R1 |
| Mac mini | 日常服务节点 | GLM-4.7-Flash |
| MacBook Pro | 移动客户端 | 轻量Agent |
