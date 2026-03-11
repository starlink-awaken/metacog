# 设计文档：内容标准化系统 (Content Standardization System)

## 概述

内容标准化系统是一个用于规范化元协议体系文档的自动化框架。该系统通过定义统一的文档模板、结构规则和验证算法，确保9个层次目录中的所有文档保持一致的格式、清晰的逻辑和突出的重点。系统采用模板驱动的方法，结合形式化验证和自动化修订流程，实现文档质量的持续改进。

## 主要工作流程

```mermaid
sequenceDiagram
    participant User as 用户
    participant Analyzer as 文档分析器
    participant Validator as 验证引擎
    participant Standardizer as 标准化引擎
    participant Reporter as 报告生成器
    
    User->>Analyzer: 提交文档目录
    Analyzer->>Analyzer: 扫描文档结构
    Analyzer->>Validator: 传递文档元数据
    Validator->>Validator: 应用验证规则
    Validator->>Standardizer: 返回验证结果
    Standardizer->>Standardizer: 应用标准化模板
    Standardizer->>Reporter: 生成修订建议
    Reporter->>User: 输出标准化报告
```

## 核心接口与类型

### 文档类型定义

```typescript
// 文档类型枚举
enum DocumentType {
  PROTOCOL = "protocol",           // 协议文档
  SPECIFICATION = "specification", // 规范文档
  WHITEPAPER = "whitepaper",      // 白皮书
  GUIDE = "guide",                // 指南文档
  README = "readme",              // 说明文档
  RESEARCH = "research",          // 研究文档
  CHANGELOG = "changelog",        // 变更日志
  YAML_CONFIG = "yaml_config"     // YAML配置
}

// 文档元数据
interface DocumentMetadata {
  path: string
  type: DocumentType
  layer: number              // 所属层次 (0-9)
  version?: string
  lastModified: Date
  wordCount: number
  sectionCount: number
}

// 文档结构
interface DocumentStructure {
  metadata: DocumentMetadata
  sections: Section[]
  frontmatter?: FrontMatter
  references: Reference[]
}

// 章节定义
interface Section {
  level: number              // 标题级别 (1-6)
  title: string
  content: string
  subsections: Section[]
  codeBlocks: CodeBlock[]
  diagrams: Diagram[]
}

// 前置元信息
interface FrontMatter {
  version?: string
  date?: string
  author?: string
  status?: string
  tags?: string[]
}
```

### 验证规则接口

```typescript
// 验证规则
interface ValidationRule {
  id: string
  name: string
  description: string
  severity: "error" | "warning" | "info"
  check: (doc: DocumentStructure) => ValidationResult
}

// 验证结果
interface ValidationResult {
  passed: boolean
  issues: ValidationIssue[]
  score: number              // 0-100
}

// 验证问题
interface ValidationIssue {
  ruleId: string
  severity: "error" | "warning" | "info"
  location: Location
  message: string
  suggestion?: string
}

// 位置信息
interface Location {
  section?: string
  lineStart: number
  lineEnd: number
}
```

### 标准化模板接口

```typescript
// 文档模板
interface DocumentTemplate {
  type: DocumentType
  requiredSections: SectionTemplate[]
  optionalSections: SectionTemplate[]
  frontmatterSchema: object
  styleGuide: StyleGuide
}

// 章节模板
interface SectionTemplate {
  title: string
  level: number
  description: string
  contentGuidelines: string[]
  minWords?: number
  maxWords?: number
  requiredElements?: string[]  // 如 "diagram", "code", "example"
}

// 样式指南
interface StyleGuide {
  headingStyle: "atx" | "setext"
  listStyle: "dash" | "asterisk" | "plus"
  codeBlockStyle: "fenced" | "indented"
  emphasisStyle: "asterisk" | "underscore"
  maxLineLength?: number
  requireFrontmatter: boolean
}
```

## 关键函数的形式化规范

### 函数 1: analyzeDocument()

```typescript
function analyzeDocument(filePath: string): DocumentStructure
```

**前置条件：**
- `filePath` 是有效的文件路径
- 文件存在且可读
- 文件格式为 Markdown 或 YAML

**后置条件：**
- 返回完整的 `DocumentStructure` 对象
- 所有章节被正确解析
- 元数据字段被准确提取
- 不修改原始文件内容

**循环不变式：** N/A

### 函数 2: validateDocument()

```typescript
function validateDocument(
  doc: DocumentStructure, 
  rules: ValidationRule[]
): ValidationResult
```

**前置条件：**
- `doc` 是有效的 `DocumentStructure` 对象
- `rules` 数组非空且所有规则有效

**后置条件：**
- 返回 `ValidationResult` 对象
- `result.passed` 为 `true` 当且仅当没有 error 级别的问题
- `result.score` 在 0-100 范围内
- `result.issues` 包含所有检测到的问题
- 不修改输入参数

**循环不变式：**
- 对于验证循环：所有已检查的规则结果已记录在 `issues` 数组中

### 函数 3: standardizeDocument()

```typescript
function standardizeDocument(
  doc: DocumentStructure,
  template: DocumentTemplate
): StandardizedDocument
```

**前置条件：**
- `doc` 是有效的 `DocumentStructure` 对象
- `template` 与文档类型匹配

**后置条件：**
- 返回符合模板规范的 `StandardizedDocument`
- 所有必需章节存在
- 章节顺序符合模板定义
- 样式符合 `StyleGuide` 规范
- 原始内容语义保持不变

**循环不变式：**
- 对于章节处理循环：所有已处理章节符合模板规范

## 算法伪代码

### 主处理算法

```pascal
ALGORITHM processDocumentStandardization(directoryPath)
INPUT: directoryPath of type String
OUTPUT: report of type StandardizationReport

BEGIN
  ASSERT isValidDirectory(directoryPath) = true
  
  // 步骤 1: 扫描并分类文档
  documents ← scanDirectory(directoryPath)
  classifiedDocs ← classifyDocuments(documents)
  
  // 步骤 2: 对每个文档执行验证和标准化
  results ← empty list
  FOR each doc IN classifiedDocs DO
    ASSERT doc.metadata.type IS valid DocumentType
    
    // 分析文档结构
    structure ← analyzeDocument(doc.path)
    
    // 获取对应模板
    template ← getTemplate(structure.metadata.type)
    
    // 验证文档
    validationResult ← validateDocument(structure, template.rules)
    
    // 如果验证失败，执行标准化
    IF validationResult.passed = false THEN
      standardizedDoc ← standardizeDocument(structure, template)
      results.add({
        original: doc,
        validation: validationResult,
        standardized: standardizedDoc
      })
    END IF
  END FOR
  
  // 步骤 3: 生成报告
  report ← generateReport(results)
  
  ASSERT report.isComplete() AND report.isValid()
  
  RETURN report
END
```

**前置条件：**
- directoryPath 是有效的目录路径
- 目录包含至少一个可处理的文档
- 所有必需的模板已加载

**后置条件：**
- report 包含所有文档的处理结果
- 所有验证失败的文档都有标准化建议
- 报告格式完整且可读

**循环不变式：**
- 所有已处理的文档结果已添加到 results 列表
- 处理状态保持一致

### 文档验证算法

```pascal
ALGORITHM validateDocument(structure, rules)
INPUT: structure of type DocumentStructure, rules of type ValidationRule[]
OUTPUT: result of type ValidationResult

BEGIN
  issues ← empty list
  totalScore ← 100
  
  // 验证必需章节
  FOR each requiredSection IN template.requiredSections DO
    IF NOT hasSection(structure, requiredSection.title) THEN
      issues.add({
        ruleId: "missing-section",
        severity: "error",
        message: "缺少必需章节: " + requiredSection.title
      })
      totalScore ← totalScore - 10
    END IF
  END FOR
  
  // 应用所有验证规则
  FOR each rule IN rules DO
    ASSERT rule.check IS valid function
    
    ruleResult ← rule.check(structure)
    
    IF ruleResult.passed = false THEN
      issues.addAll(ruleResult.issues)
      
      // 根据严重程度扣分
      FOR each issue IN ruleResult.issues DO
        IF issue.severity = "error" THEN
          totalScore ← totalScore - 5
        ELSE IF issue.severity = "warning" THEN
          totalScore ← totalScore - 2
        END IF
      END FOR
    END IF
  END FOR
  
  // 确保分数不低于0
  IF totalScore < 0 THEN
    totalScore ← 0
  END IF
  
  passed ← (issues.filter(i => i.severity = "error").length = 0)
  
  RETURN {
    passed: passed,
    issues: issues,
    score: totalScore
  }
END
```

**前置条件：**
- structure 是有效的 DocumentStructure 对象
- rules 数组非空
- 所有规则的 check 函数可调用

**后置条件：**
- 返回的 result.passed 正确反映验证状态
- result.score 在 0-100 范围内
- result.issues 包含所有检测到的问题
- 不修改输入参数

**循环不变式：**
- 所有已检查的规则结果已记录
- totalScore 始终 >= 0

### 文档标准化算法

```pascal
ALGORITHM standardizeDocument(structure, template)
INPUT: structure of type DocumentStructure, template of type DocumentTemplate
OUTPUT: standardized of type StandardizedDocument

BEGIN
  ASSERT structure IS valid
  ASSERT template.type = structure.metadata.type
  
  standardized ← createEmptyDocument()
  
  // 步骤 1: 添加或修正前置元信息
  IF template.styleGuide.requireFrontmatter = true THEN
    IF structure.frontmatter IS null THEN
      standardized.frontmatter ← generateFrontmatter(structure, template)
    ELSE
      standardized.frontmatter ← normalizeFrontmatter(
        structure.frontmatter, 
        template.frontmatterSchema
      )
    END IF
  END IF
  
  // 步骤 2: 重组章节结构
  FOR each requiredSection IN template.requiredSections DO
    existingSection ← findSection(structure, requiredSection.title)
    
    IF existingSection IS null THEN
      // 创建占位章节
      newSection ← createPlaceholderSection(requiredSection)
      standardized.sections.add(newSection)
    ELSE
      // 标准化现有章节
      normalizedSection ← normalizeSection(existingSection, requiredSection)
      standardized.sections.add(normalizedSection)
    END IF
  END FOR
  
  // 步骤 3: 保留可选章节
  FOR each section IN structure.sections DO
    IF NOT isRequiredSection(section, template) THEN
      IF isOptionalSection(section, template) THEN
        standardized.sections.add(section)
      END IF
    END IF
  END FOR
  
  // 步骤 4: 应用样式规范
  standardized ← applyStyleGuide(standardized, template.styleGuide)
  
  ASSERT standardized.isValid()
  ASSERT standardized.conformsTo(template)
  
  RETURN standardized
END
```

**前置条件：**
- structure 是有效的 DocumentStructure
- template 与文档类型匹配
- template 包含完整的规范定义

**后置条件：**
- 返回的文档符合模板规范
- 所有必需章节存在
- 样式符合 StyleGuide
- 原始内容语义保持不变

**循环不变式：**
- 所有已处理的必需章节已添加到 standardized
- 章节顺序符合模板定义

## 示例用法

```typescript
// 示例 1: 分析单个文档
const structure = analyzeDocument("02-core-protocol/meta-protocol-v2.2.md")
console.log(`文档包含 ${structure.sections.length} 个章节`)
console.log(`字数统计: ${structure.metadata.wordCount}`)

// 示例 2: 验证文档
const template = getTemplate(DocumentType.PROTOCOL)
const validationResult = validateDocument(structure, template.rules)

if (!validationResult.passed) {
  console.log(`发现 ${validationResult.issues.length} 个问题`)
  validationResult.issues.forEach(issue => {
    console.log(`[${issue.severity}] ${issue.message}`)
  })
}

// 示例 3: 标准化文档
if (!validationResult.passed) {
  const standardized = standardizeDocument(structure, template)
  writeDocument(standardized, "02-core-protocol/meta-protocol-v2.2.md")
  console.log("文档已标准化")
}

// 示例 4: 批量处理目录
const report = processDocumentStandardization(".")
console.log(`处理了 ${report.totalDocuments} 个文档`)
console.log(`标准化了 ${report.standardizedCount} 个文档`)
console.log(`平均质量分数: ${report.averageScore}`)
```

## 正确性属性

*属性是一个特征或行为，应该在系统的所有有效执行中保持为真——本质上是关于系统应该做什么的形式化陈述。属性作为人类可读规范和机器可验证正确性保证之间的桥梁。*

### 属性 1: 文档解析完整性

*对于任何*有效的 Markdown 或 YAML 文件，解析后应返回包含所有必需字段的完整 Document_Structure 对象，包括元数据、章节、代码块和图表。

**验证需求：需求 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7**

### 属性 2: 解析不修改原文件

*对于任何*文档，解析操作前后文件内容应保持完全相同。

**验证需求：需求 1.8**

### 属性 3: 文档类型识别准确性

*对于任何*文档，系统应根据路径、内容和元数据正确识别其类型，并将类型记录到 Document_Structure 的元数据中。

**验证需求：需求 2.1, 2.4**

### 属性 4: 验证结果完整性

*对于任何* Document_Structure 和验证规则列表，验证引擎应返回包含所有检测问题的 Validation_Result，每个问题包含规则ID、严重程度、位置、消息和修复建议。

**验证需求：需求 3.1, 3.4**

### 属性 5: 验证通过标志正确性

*对于任何*验证结果，当且仅当不存在 error 级别问题时，passed 标志应为 true。

**验证需求：需求 3.2, 3.3**

### 属性 6: 质量分数计算正确性

*对于任何*验证结果，质量分数应按照公式正确计算（初始100分，error扣5分，warning扣2分，info不扣分），且分数应在 0-100 范围内。

**验证需求：需求 3.5, 3.6**

### 属性 7: 验证不修改输入

*对于任何* Document_Structure，验证操作前后结构应保持完全相同。

**验证需求：需求 3.7**

### 属性 8: 结构验证规则正确性

*对于任何*文档，当缺少必需章节时应报告 error，当章节顺序错误时应报告 warning，当标题层级跳跃时应报告 error。

**验证需求：需求 4.1, 4.2, 4.3**

### 属性 9: 内容验证规则正确性

*对于任何*文档，当章节字数不足时应报告 warning，当字数过多时应报告 info，当代码块缺少语言标识符时应报告 warning，当 Mermaid 图表语法错误时应报告 error。

**验证需求：需求 5.1, 5.2, 5.3, 5.4**

### 属性 10: 格式验证规则正确性

*对于任何*文档，当缺少必需的前置元信息或字段时应报告 warning，当内部链接失效时应报告 warning，当行长度超限时应报告 info。

**验证需求：需求 6.1, 6.2, 6.3, 6.4**

### 属性 11: 语义验证规则正确性

*对于任何*文档，当术语使用不一致时应报告 warning 并建议统一术语，当缺少相关文档引用时应报告 info 并建议添加。

**验证需求：需求 7.1, 7.2**

### 属性 12: 标准化结构完整性

*对于任何*文档和模板，标准化后的文档应包含模板定义的所有必需章节，章节应按正确顺序排列，标题层级应正确。

**验证需求：需求 8.1, 8.2, 8.3, 8.4**

### 属性 13: 标准化内容保持

*对于任何*文档，标准化操作应保持所有原始章节内容不被删除或实质性修改。

**验证需求：需求 8.6**

### 属性 14: 格式标准化一致性

*对于任何*文档，标准化后所有标题应使用 ATX 风格，所有列表应使用短横线格式，所有代码块应使用围栏式格式，所有行尾空白应被移除，文件应以一个空行结尾。

**验证需求：需求 9.1, 9.2, 9.3, 9.5, 9.6**

### 属性 15: 代码块语言检测

*对于任何*缺少语言标识符的代码块，标准化后应自动检测并添加正确的语言标识符。

**验证需求：需求 9.4**

### 属性 16: 内容自动增强

*对于任何*缺少前置元信息的文档（当模板要求时），标准化后应生成前置元信息；对于任何字数超过1000的文档，标准化后应生成目录；对于任何有相关文档的文档，标准化后应添加相关文档章节。

**验证需求：需求 10.1, 10.2, 10.3**

### 属性 17: 批量处理完整性

*对于任何*有效目录，批量处理应扫描并处理所有可处理的文档，即使某些文档处理失败也应继续处理其他文档，最终应生成包含所有文档结果的综合报告。

**验证需求：需求 11.1, 11.2, 11.3, 11.4**

### 属性 18: 报告生成完整性

*对于任何*处理操作，生成的报告应包含处理的文档总数、标准化的文档数、平均质量分数和所有问题的汇总，报告应为有效的 Markdown 格式，问题应按严重程度和文档分组，每个问题应包含位置信息和修复建议。

**验证需求：需求 12.1, 12.2, 12.3, 12.4**

### 属性 19: 数据保护机制

*对于任何*标准化操作，执行前应创建备份，写入应使用事务性操作确保原子性，所有修改应记录审计日志，系统应提供回滚机制恢复原始状态。

**验证需求：需求 14.1, 14.2, 14.3, 14.4**

### 属性 20: 安全输入验证

*对于任何*文件路径输入，系统应验证路径防止遍历攻击；对于任何文档，系统应限制大小防止资源耗尽；对于任何 YAML 内容，系统应验证防止代码注入；系统应使用白名单验证文档类型并检查文件权限。

**验证需求：需求 15.1, 15.2, 15.3, 15.4, 15.5**

### 属性 21: 命令行退出码正确性

*对于任何*命令行操作，成功时应返回退出码 0，失败时应返回非 0 退出码。

**验证需求：需求 18.3**

### 属性 22: 模板检索正确性

*对于任何*文档类型，系统应返回对应的 Template 对象，该对象应包含必需章节列表、可选章节列表、前置元信息模式和样式指南。

**验证需求：需求 19.2, 19.3**

### 属性 23: 标准化幂等性

*对于任何*文档和模板，对同一文档执行两次标准化应产生相同的结果，对已标准化的文档执行验证应通过且分数接近 100。

**验证需求：需求 20.1, 20.2, 20.3**

## 错误处理

### 错误场景 1: 文件不存在

**条件：** 用户提供的文件路径不存在或无法访问

**响应：** 
- 抛出 `FileNotFoundError` 异常
- 错误消息包含完整路径和建议的修正方法

**恢复：**
- 跳过该文件，继续处理其他文件
- 在最终报告中记录跳过的文件

### 错误场景 2: 文档格式无效

**条件：** 文档不是有效的 Markdown 或 YAML 格式

**响应：**
- 抛出 `InvalidFormatError` 异常
- 记录解析失败的具体位置

**恢复：**
- 尝试使用宽松模式解析
- 如果仍然失败，标记为需要人工审查

### 错误场景 3: 模板不匹配

**条件：** 无法为文档类型找到合适的模板

**响应：**
- 抛出 `TemplateNotFoundError` 异常
- 列出可用的模板类型

**恢复：**
- 使用通用模板作为后备
- 在报告中标记为使用了后备模板

### 错误场景 4: 验证规则冲突

**条件：** 多个验证规则产生矛盾的建议

**响应：**
- 记录冲突的规则 ID
- 按优先级选择一个规则

**恢复：**
- 在报告中标记冲突
- 建议人工审查

## 测试策略

### 单元测试方法

**测试覆盖目标：** 90%+ 代码覆盖率

**关键测试用例：**

1. **文档分析测试**
   - 测试各种 Markdown 格式的解析
   - 测试 YAML 前置元信息的提取
   - 测试嵌套章节的正确识别
   - 测试代码块和图表的提取

2. **验证规则测试**
   - 测试每个验证规则的正确性
   - 测试规则的组合效果
   - 测试边界条件（空文档、超大文档）

3. **标准化测试**
   - 测试章节重组逻辑
   - 测试样式规范应用
   - 测试占位符生成
   - 测试幂等性

4. **错误处理测试**
   - 测试各种异常场景
   - 测试错误恢复机制
   - 测试错误消息的准确性

### 属性测试方法

**属性测试库：** fast-check (TypeScript)

**关键属性测试：**

1. **幂等性测试**
   ```typescript
   fc.assert(
     fc.property(
       arbitraryDocument(),
       arbitraryTemplate(),
       (doc, template) => {
         const once = standardizeDocument(doc, template)
         const twice = standardizeDocument(once, template)
         return deepEqual(once, twice)
       }
     )
   )
   ```

2. **结构完整性测试**
   ```typescript
   fc.assert(
     fc.property(
       arbitraryDocument(),
       arbitraryTemplate(),
       (doc, template) => {
         const standardized = standardizeDocument(doc, template)
         return template.requiredSections.every(section =>
           hasSection(standardized, section.title)
         )
       }
     )
   )
   ```

3. **验证一致性测试**
   ```typescript
   fc.assert(
     fc.property(
       arbitraryDocument(),
       arbitraryTemplate(),
       (doc, template) => {
         const standardized = standardizeDocument(doc, template)
         const validation = validateDocument(standardized, template.rules)
         return validation.passed === true
       }
     )
   )
   ```

### 集成测试方法

**测试场景：**

1. **端到端处理流程**
   - 准备包含各种文档类型的测试目录
   - 执行完整的标准化流程
   - 验证所有文档都被正确处理
   - 检查生成的报告完整性

2. **真实文档测试**
   - 使用项目中的实际文档作为测试数据
   - 验证标准化不破坏现有内容
   - 确保改进建议的合理性

3. **性能测试**
   - 测试处理大量文档的性能
   - 测试大型文档的处理时间
   - 确保内存使用在合理范围内

## 性能考虑

### 处理效率

**目标：**
- 单个文档分析时间 < 100ms
- 单个文档验证时间 < 50ms
- 单个文档标准化时间 < 200ms
- 批量处理 100 个文档 < 30s

**优化策略：**
- 使用流式解析避免加载整个文档到内存
- 并行处理独立文档
- 缓存模板和验证规则
- 使用增量验证（仅验证修改的部分）

### 内存管理

**约束：**
- 单个文档处理内存峰值 < 50MB
- 批量处理内存峰值 < 500MB

**策略：**
- 处理完一个文档后立即释放内存
- 使用生成器模式处理大型文档
- 避免在内存中保存完整的文档树

### 可扩展性

**设计考虑：**
- 支持插件式验证规则
- 支持自定义模板
- 支持增量处理（仅处理修改的文档）
- 支持分布式处理（未来扩展）

## 安全考虑

### 输入验证

**防护措施：**
- 验证所有文件路径，防止路径遍历攻击
- 限制文档大小，防止资源耗尽
- 验证 YAML 前置元信息，防止代码注入
- 使用白名单验证文档类型

### 数据保护

**措施：**
- 标准化前自动备份原始文档
- 使用事务性写入，确保原子性
- 记录所有修改操作的审计日志
- 提供回滚机制

### 权限控制

**要求：**
- 验证文件读写权限
- 限制可访问的目录范围
- 记录所有文件操作
- 支持只读模式（仅验证，不修改）

## 依赖项

### 核心依赖

- **Markdown 解析器：** unified + remark (JavaScript/TypeScript)
- **YAML 解析器：** js-yaml
- **文件系统操作：** fs-extra
- **路径处理：** path
- **属性测试：** fast-check

### 可选依赖

- **图表渲染：** mermaid (用于验证 Mermaid 图表语法)
- **代码格式化：** prettier (用于代码块格式化)
- **报告生成：** markdown-pdf (用于生成 PDF 报告)

### 开发依赖

- **测试框架：** Jest 或 Vitest
- **类型检查：** TypeScript
- **代码检查：** ESLint
- **代码覆盖：** c8 或 Istanbul

---

**文档版本：** 1.0  
**创建日期：** 2026-03-10  
**状态：** 设计阶段


## 附录 A: 文档类型模板规范

### A.1 协议文档模板 (Protocol Document)

**适用范围：** 02-core-protocol/, 05-advanced-theory/

**必需章节：**

1. **标题与版本信息**
   - 格式：`# [协议名称] v[版本号]`
   - 必须包含版本号、兼容性说明、维护者、最后更新日期

2. **前言/概述**
   - 最少 200 字
   - 说明协议的目的、适用范围、核心思想
   - 可包含历史背景和设计动机

3. **核心哲学/原则**
   - 列举协议的基础原则（通常 3-8 条）
   - 每条原则包含：ID、名称、陈述、解释
   - 使用结构化格式（列表或表格）

4. **操作集/核心机制**
   - 定义协议的操作原子
   - 每个操作包含：ID、名称、意图、输入/输出、触发条件、示例
   - 使用表格或结构化列表

5. **工作流程**
   - 描述默认执行流程
   - 可使用 Mermaid 流程图
   - 说明各操作之间的依赖关系

6. **边界与约束**
   - 定义协议的边界条件
   - 说明异常处理机制
   - 包含熔断、降级策略

7. **版本管理**
   - 说明版本号规则
   - 定义向后兼容性策略
   - 包含升级指南

**可选章节：**
- 示例应用
- 常见问题
- 参考文献
- 术语表

**样式规范：**
- 使用 ATX 风格标题 (`#`)
- 代码块使用围栏式 (```)
- 列表使用短横线 (`-`)
- 最大行长度：100 字符

### A.2 白皮书模板 (Whitepaper)

**适用范围：** 08-documentation/

**必需章节：**

1. **标题页**
   - 标题、版本、发布日期、作者、状态

2. **摘要**
   - 200-500 字
   - 概括整个体系的核心内容
   - 突出创新点和价值主张

3. **引言**
   - 问题背景
   - 研究动机
   - 文档结构说明

4. **核心概念/哲学**
   - 详细阐述理论基础
   - 包含多维度分析
   - 使用图表辅助说明

5. **体系架构**
   - 整体架构图
   - 各层次说明
   - 组件关系

6. **关键技术/机制**
   - 详细技术说明
   - 算法描述
   - 实现要点

7. **应用场景**
   - 典型用例
   - 成功案例
   - 效果评估

8. **总结与展望**
   - 总结核心贡献
   - 未来发展方向
   - 开放问题

**可选章节：**
- 相关工作
- 技术细节附录
- 参考文献
- 致谢

**样式规范：**
- 使用 ATX 风格标题
- 图表必须有标题和编号
- 引用使用脚注或参考文献列表
- 专业术语首次出现时加粗并解释

### A.3 README 模板

**适用范围：** 所有目录的 README.md

**必需章节：**

1. **标题**
   - 清晰的模块/目录名称
   - 一句话描述

2. **概述**
   - 100-300 字
   - 说明该模块的目的和内容

3. **目录结构**
   - 列出主要文件和子目录
   - 简要说明每个项目的作用

4. **快速开始**
   - 如何使用该模块
   - 关键文档链接
   - 入门步骤

5. **相关链接**
   - 链接到相关文档
   - 链接到依赖模块
   - 外部资源

**可选章节：**
- 贡献指南
- 版本历史
- 许可证信息

**样式规范：**
- 简洁明了
- 使用相对链接
- 代码示例使用语法高亮

### A.4 研究文档模板 (Research Document)

**适用范围：** 09-research/

**必需章节：**

1. **研究标题与元信息**
   - 标题、日期、研究者、状态（进行中/已完成）

2. **研究问题**
   - 明确的研究问题陈述
   - 研究动机
   - 预期贡献

3. **方法论**
   - 研究方法
   - 实验设计
   - 数据来源

4. **发现/结果**
   - 主要发现
   - 数据分析
   - 可视化图表

5. **讨论**
   - 结果解释
   - 与现有理论的关系
   - 局限性

6. **结论**
   - 总结发现
   - 实践意义
   - 未来研究方向

**可选章节：**
- 文献综述
- 详细数据附录
- 代码实现
- 参考文献

**样式规范：**
- 学术写作风格
- 数据和图表必须有标题
- 引用规范
- 结论基于证据

### A.5 YAML 配置模板

**适用范围：** 所有 .yaml 文件

**必需字段：**

```yaml
# 元信息
meta_protocol:
  version: "x.y"
  compatible_with: ["x.y"]
  name: "协议名称"
  
# 核心内容（根据具体协议类型定义）
core_philosophy: []
operations: []
# ... 其他字段

# 元数据
metadata:
  created: "YYYY-MM-DD"
  last_modified: "YYYY-MM-DD"
  author: "作者名"
  status: "draft | stable | deprecated"
```

**样式规范：**
- 使用 2 空格缩进
- 字符串使用双引号
- 列表使用短横线格式
- 添加适当的注释
- 保持键的字母顺序（同级别内）

### A.6 变更日志模板 (Changelog)

**适用范围：** CHANGELOG.md

**必需章节：**

1. **标题**
   - `# 变更日志` 或 `# Changelog`

2. **版本条目**
   - 格式：`## [版本号] - YYYY-MM-DD`
   - 按时间倒序排列（最新在前）

3. **变更分类**
   - `### 新增 (Added)` - 新功能
   - `### 变更 (Changed)` - 现有功能的变更
   - `### 废弃 (Deprecated)` - 即将移除的功能
   - `### 移除 (Removed)` - 已移除的功能
   - `### 修复 (Fixed)` - 错误修复
   - `### 安全 (Security)` - 安全相关更新

**样式规范：**
- 遵循 [Keep a Changelog](https://keepachangelog.com/) 规范
- 每个变更项使用短横线列表
- 简洁描述，必要时添加链接
- 包含破坏性变更警告

## 附录 B: 验证规则详细定义

### B.1 结构验证规则

#### 规则 S1: 必需章节检查
```typescript
{
  id: "S1-required-sections",
  name: "必需章节完整性",
  description: "检查文档是否包含模板定义的所有必需章节",
  severity: "error",
  check: (doc) => {
    const template = getTemplate(doc.metadata.type)
    const missingSections = template.requiredSections.filter(
      req => !hasSection(doc, req.title)
    )
    return {
      passed: missingSections.length === 0,
      issues: missingSections.map(section => ({
        ruleId: "S1",
        severity: "error",
        message: `缺少必需章节: ${section.title}`,
        suggestion: `添加章节 "${section.title}"`
      }))
    }
  }
}
```

#### 规则 S2: 章节顺序检查
```typescript
{
  id: "S2-section-order",
  name: "章节顺序规范",
  description: "检查章节顺序是否符合模板定义",
  severity: "warning",
  check: (doc) => {
    const template = getTemplate(doc.metadata.type)
    const expectedOrder = template.requiredSections.map(s => s.title)
    const actualOrder = doc.sections
      .filter(s => expectedOrder.includes(s.title))
      .map(s => s.title)
    
    const orderCorrect = expectedOrder.every(
      (title, index) => actualOrder[index] === title
    )
    
    return {
      passed: orderCorrect,
      issues: orderCorrect ? [] : [{
        ruleId: "S2",
        severity: "warning",
        message: "章节顺序与模板不一致",
        suggestion: `建议顺序: ${expectedOrder.join(" → ")}`
      }]
    }
  }
}
```

#### 规则 S3: 标题层级检查
```typescript
{
  id: "S3-heading-hierarchy",
  name: "标题层级规范",
  description: "检查标题层级是否正确（不跳级）",
  severity: "error",
  check: (doc) => {
    const issues = []
    let prevLevel = 0
    
    for (const section of doc.sections) {
      if (section.level > prevLevel + 1) {
        issues.push({
          ruleId: "S3",
          severity: "error",
          location: { section: section.title, lineStart: 0, lineEnd: 0 },
          message: `标题层级跳跃: 从 h${prevLevel} 跳到 h${section.level}`,
          suggestion: `使用 h${prevLevel + 1} 而不是 h${section.level}`
        })
      }
      prevLevel = section.level
    }
    
    return {
      passed: issues.length === 0,
      issues
    }
  }
}
```

### B.2 内容验证规则

#### 规则 C1: 章节长度检查
```typescript
{
  id: "C1-section-length",
  name: "章节长度规范",
  description: "检查章节内容是否满足最小/最大字数要求",
  severity: "warning",
  check: (doc) => {
    const template = getTemplate(doc.metadata.type)
    const issues = []
    
    for (const section of doc.sections) {
      const sectionTemplate = template.requiredSections.find(
        t => t.title === section.title
      )
      
      if (sectionTemplate) {
        const wordCount = countWords(section.content)
        
        if (sectionTemplate.minWords && wordCount < sectionTemplate.minWords) {
          issues.push({
            ruleId: "C1",
            severity: "warning",
            location: { section: section.title, lineStart: 0, lineEnd: 0 },
            message: `章节 "${section.title}" 内容过短 (${wordCount} 字，最少 ${sectionTemplate.minWords} 字)`,
            suggestion: `扩充内容至至少 ${sectionTemplate.minWords} 字`
          })
        }
        
        if (sectionTemplate.maxWords && wordCount > sectionTemplate.maxWords) {
          issues.push({
            ruleId: "C1",
            severity: "info",
            location: { section: section.title, lineStart: 0, lineEnd: 0 },
            message: `章节 "${section.title}" 内容过长 (${wordCount} 字，建议不超过 ${sectionTemplate.maxWords} 字)`,
            suggestion: `考虑精简内容或拆分章节`
          })
        }
      }
    }
    
    return {
      passed: issues.filter(i => i.severity === "error").length === 0,
      issues
    }
  }
}
```

#### 规则 C2: 代码块语法检查
```typescript
{
  id: "C2-code-block-syntax",
  name: "代码块语法规范",
  description: "检查代码块是否指定了语言标识符",
  severity: "warning",
  check: (doc) => {
    const issues = []
    
    for (const section of doc.sections) {
      for (const codeBlock of section.codeBlocks) {
        if (!codeBlock.language || codeBlock.language === "") {
          issues.push({
            ruleId: "C2",
            severity: "warning",
            location: { 
              section: section.title, 
              lineStart: codeBlock.lineStart, 
              lineEnd: codeBlock.lineEnd 
            },
            message: "代码块未指定语言标识符",
            suggestion: "在代码块开头添加语言标识符，如 ```typescript"
          })
        }
      }
    }
    
    return {
      passed: issues.length === 0,
      issues
    }
  }
}
```

#### 规则 C3: 图表有效性检查
```typescript
{
  id: "C3-diagram-validity",
  name: "图表有效性",
  description: "检查 Mermaid 图表语法是否正确",
  severity: "error",
  check: (doc) => {
    const issues = []
    
    for (const section of doc.sections) {
      for (const diagram of section.diagrams) {
        if (diagram.type === "mermaid") {
          try {
            validateMermaidSyntax(diagram.content)
          } catch (error) {
            issues.push({
              ruleId: "C3",
              severity: "error",
              location: { 
                section: section.title, 
                lineStart: diagram.lineStart, 
                lineEnd: diagram.lineEnd 
              },
              message: `Mermaid 图表语法错误: ${error.message}`,
              suggestion: "检查图表语法，参考 Mermaid 文档"
            })
          }
        }
      }
    }
    
    return {
      passed: issues.length === 0,
      issues
    }
  }
}
```

### B.3 格式验证规则

#### 规则 F1: 前置元信息检查
```typescript
{
  id: "F1-frontmatter",
  name: "前置元信息规范",
  description: "检查文档是否包含必需的前置元信息",
  severity: "warning",
  check: (doc) => {
    const template = getTemplate(doc.metadata.type)
    
    if (!template.styleGuide.requireFrontmatter) {
      return { passed: true, issues: [] }
    }
    
    if (!doc.frontmatter) {
      return {
        passed: false,
        issues: [{
          ruleId: "F1",
          severity: "warning",
          message: "缺少前置元信息",
          suggestion: "在文档开头添加 YAML 前置元信息"
        }]
      }
    }
    
    const requiredFields = ["version", "date", "status"]
    const missingFields = requiredFields.filter(
      field => !doc.frontmatter[field]
    )
    
    return {
      passed: missingFields.length === 0,
      issues: missingFields.map(field => ({
        ruleId: "F1",
        severity: "warning",
        message: `前置元信息缺少必需字段: ${field}`,
        suggestion: `添加 ${field} 字段`
      }))
    }
  }
}
```

#### 规则 F2: 链接有效性检查
```typescript
{
  id: "F2-link-validity",
  name: "链接有效性",
  description: "检查文档中的内部链接是否有效",
  severity: "warning",
  check: (doc) => {
    const issues = []
    const links = extractLinks(doc)
    
    for (const link of links) {
      if (link.type === "internal") {
        const targetExists = checkFileExists(link.target)
        if (!targetExists) {
          issues.push({
            ruleId: "F2",
            severity: "warning",
            location: link.location,
            message: `内部链接指向不存在的文件: ${link.target}`,
            suggestion: "检查链接路径或创建目标文件"
          })
        }
      }
    }
    
    return {
      passed: issues.length === 0,
      issues
    }
  }
}
```

#### 规则 F3: 行长度检查
```typescript
{
  id: "F3-line-length",
  name: "行长度规范",
  description: "检查行长度是否超过限制",
  severity: "info",
  check: (doc) => {
    const template = getTemplate(doc.metadata.type)
    const maxLength = template.styleGuide.maxLineLength || 100
    const issues = []
    
    const lines = doc.content.split("\n")
    lines.forEach((line, index) => {
      // 跳过代码块和链接
      if (!isInCodeBlock(index) && !isLink(line)) {
        if (line.length > maxLength) {
          issues.push({
            ruleId: "F3",
            severity: "info",
            location: { lineStart: index + 1, lineEnd: index + 1 },
            message: `行长度超过 ${maxLength} 字符 (${line.length} 字符)`,
            suggestion: "考虑换行或精简表达"
          })
        }
      }
    })
    
    return {
      passed: true, // info 级别不影响通过状态
      issues
    }
  }
}
```

### B.4 语义验证规则

#### 规则 M1: 术语一致性检查
```typescript
{
  id: "M1-terminology-consistency",
  name: "术语一致性",
  description: "检查关键术语使用是否一致",
  severity: "warning",
  check: (doc) => {
    const issues = []
    const terminology = loadTerminologyDict()
    
    for (const [term, variants] of Object.entries(terminology)) {
      const usedVariants = new Set()
      
      for (const variant of variants) {
        if (doc.content.includes(variant)) {
          usedVariants.add(variant)
        }
      }
      
      if (usedVariants.size > 1) {
        issues.push({
          ruleId: "M1",
          severity: "warning",
          message: `术语 "${term}" 使用不一致: ${Array.from(usedVariants).join(", ")}`,
          suggestion: `统一使用 "${variants[0]}"`
        })
      }
    }
    
    return {
      passed: issues.length === 0,
      issues
    }
  }
}
```

#### 规则 M2: 交叉引用检查
```typescript
{
  id: "M2-cross-reference",
  name: "交叉引用完整性",
  description: "检查文档间的交叉引用是否完整",
  severity: "info",
  check: (doc) => {
    const issues = []
    const relatedDocs = findRelatedDocuments(doc)
    
    for (const relatedDoc of relatedDocs) {
      if (!hasReferenceToDoc(doc, relatedDoc)) {
        issues.push({
          ruleId: "M2",
          severity: "info",
          message: `建议添加到相关文档的引用: ${relatedDoc.path}`,
          suggestion: `在适当位置添加链接: [${relatedDoc.title}](${relatedDoc.path})`
        })
      }
    }
    
    return {
      passed: true,
      issues
    }
  }
}
```

## 附录 C: 标准化转换规则

### C.1 章节重组规则

**规则 T1: 缺失章节补充**
- 当检测到缺失必需章节时，在正确位置插入占位符章节
- 占位符格式：
  ```markdown
  ## [章节标题]
  
  > **待补充**: 本章节内容需要补充。
  > 
  > **指导**: [从模板复制的内容指导]
  ```

**规则 T2: 章节顺序调整**
- 按照模板定义的顺序重新排列章节
- 保持章节内容不变
- 在调整后的文档顶部添加注释说明顺序已调整

**规则 T3: 章节层级修正**
- 修正跳级的标题层级
- 自动调整子章节的层级
- 保持相对层级关系不变

### C.2 格式标准化规则

**规则 T4: 标题格式统一**
- 将所有标题转换为 ATX 风格 (`#`)
- 标题与内容之间保持一个空行
- 标题文本首字母大写（中文除外）

**规则 T5: 列表格式统一**
- 将所有无序列表转换为短横线格式 (`-`)
- 列表项之间不留空行（除非包含多段落）
- 嵌套列表使用 2 空格缩进

**规则 T6: 代码块格式统一**
- 将所有代码块转换为围栏式 (```)
- 自动检测并添加语言标识符
- 代码块前后各保持一个空行

**规则 T7: 行长度调整**
- 对超长行进行智能换行
- 保持代码块和链接不换行
- 在标点符号或空格处换行

### C.3 内容增强规则

**规则 T8: 前置元信息生成**
- 根据文档内容自动生成前置元信息
- 提取版本号、日期、作者等信息
- 使用 YAML 格式

**规则 T9: 目录生成**
- 为长文档（>1000 字）自动生成目录
- 目录包含 2-3 级标题
- 插入在概述章节之后

**规则 T10: 交叉引用补充**
- 自动识别相关文档
- 在适当位置添加"相关文档"章节
- 使用相对路径链接

### C.4 质量提升规则

**规则 T11: 空白规范化**
- 移除行尾空白
- 统一使用 LF 换行符
- 文件末尾保留一个空行

**规则 T12: 标点符号规范化**
- 中文使用中文标点
- 英文使用英文标点
- 修正常见标点错误（如中英文混用）

**规则 T13: 术语标准化**
- 根据术语字典统一术语表达
- 首次出现的术语添加解释
- 关键术语使用一致的大小写

## 附录 D: 实现路线图

### 阶段 1: 核心功能 (v0.1)

**目标：** 实现基本的文档分析和验证功能

**任务：**
1. 实现 Markdown 解析器集成
2. 实现文档结构分析
3. 实现基础验证规则（S1-S3, C1-C2, F1）
4. 实现命令行接口
5. 编写单元测试

**交付物：**
- 可运行的 CLI 工具
- 支持单文档验证
- 生成文本格式报告

### 阶段 2: 标准化功能 (v0.2)

**目标：** 实现文档标准化和批量处理

**任务：**
1. 实现标准化引擎
2. 实现转换规则（T1-T7）
3. 实现批量处理
4. 实现备份和回滚机制
5. 编写集成测试

**交付物：**
- 支持文档自动标准化
- 支持目录批量处理
- 生成 Markdown 格式报告

### 阶段 3: 高级功能 (v0.3)

**目标：** 实现高级验证和内容增强

**任务：**
1. 实现语义验证规则（M1-M2）
2. 实现内容增强规则（T8-T10）
3. 实现术语字典管理
4. 实现交互式修订模式
5. 编写属性测试

**交付物：**
- 支持术语一致性检查
- 支持自动内容增强
- 支持交互式确认

### 阶段 4: 优化与扩展 (v1.0)

**目标：** 性能优化和功能扩展

**任务：**
1. 性能优化（并行处理、缓存）
2. 实现增量处理
3. 实现自定义模板支持
4. 实现插件系统
5. 完善文档和示例

**交付物：**
- 生产就绪的工具
- 完整的文档
- 示例和最佳实践

### 阶段 5: 集成与自动化 (v1.1)

**目标：** 与开发工作流集成

**任务：**
1. 实现 Git hooks 集成
2. 实现 CI/CD 集成
3. 实现 VS Code 扩展
4. 实现 Web 界面
5. 实现自动化报告

**交付物：**
- Git pre-commit hook
- GitHub Actions workflow
- VS Code 扩展
- Web 可视化界面

---

**附录版本：** 1.0  
**最后更新：** 2026-03-10
