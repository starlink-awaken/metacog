# 应用层 Applications Layer

## 概述

本层包含从元协议派生的各领域特定协议，展示了元协议的跨领域普适性。

## 领域分类

### 软件工程 (software-engineering/)
- **system-programming-v1.0.yaml**: 系统编程元协议
  - 技术债务回望
  - 混沌工程测试
  - 代码审查流程

### AI Agent (ai-agent/)
- **ai-agent-dev-v1.0.yaml**: AI Agent开发工程师协议
  - 对抗性测试
  - Agent进化机制
  - 策略胶囊检索

### 家庭教育 (family-education/)
- **family-education-v1.0.yaml**: 家庭教育协议
  - 长期发展评估
  - 家庭多视角对话
  - 教育反事实模拟

- **infant-care-0-1y-v1.0.yaml**: 0-1岁宝妈育儿协议
  - 母婴共生理念
  - 发育里程碑追踪
  - 安全边界管理

### 健康管理 (health/)
- **postpartum-recovery-v1.0.yaml**: 产后康复协议
  - 分阶段康复计划
  - 身体韧性评估
  - 康复反事实模拟

### 专业领域 (professional/)
- **patent-writing-v1.0.yaml**: 专利撰写工程师协议
  - 未来专利影响评估
  - 多视角权利要求评审
  - 新颖性反事实检验

### 创意写作 (creative/)
- **cthulhu-cultivation-novel-v1.0.yaml**: 克苏鲁修仙小说创作协议
  - 情节未来回望
  - 角色多视角分析
  - 关键抉择反事实推演

## 协议结构

所有领域协议遵循统一结构（YAML格式）：

```yaml
meta_protocol:
  version: x.x
  name: "协议名称"
  core_philosophy: [...]      # 适配的哲学维度
  operations: [...]           # 领域特定操作
  default_flow: [...]         # 默认执行流程
  evolution_engine: {...}     # 演化机制
  boundary_protocols: [...]   # 边界协议
  config: {...}               # 配置项
```

## 使用方法

1. 选择相关领域协议
2. 阅读协议文档理解核心操作
3. 根据实际需求调整配置
4. 在项目中应用协议流程
5. 收集教训反馈到演化引擎

## 派生新协议

参考 [派生指南](../08-documentation/guides/derivation-guide.md)（待创建）

基本步骤：
1. 领域分析（角色、场景、实践）
2. 操作映射（命名适配、契约定义）
3. 多视角验证
4. 案例积累

## 贡献

欢迎贡献新的领域协议！请确保：
- 遵循元协议核心哲学
- 包含完整的操作定义
- 提供演化机制
- 附带使用示例

## 相关文档

- [元协议 v2.2](../01-theories/meta-protocol/meta-protocol-v2.2.md)
- [实践指南](../02-practices/personal-ai-infra/)
