# Claude MCP 插件市场

本地 MCP 插件市场，提供原子插件和组合插件的快速复用。

## 架构

**双层插件架构：**
- **原子插件层**：单个 MCP 服务器，提供专注的功能
- **组合插件层**：场景化套装，组合多个 MCP 服务器

## 插件列表

### 原子插件（9 个）

1. **claude-mcp-context7** - Context7 文档查询
2. **claude-mcp-excel** - Excel 自动化
3. **claude-mcp-word** - Word 文档处理
4. **claude-mcp-codex** - Codex 代码执行
5. **claude-mcp-blender** - Blender 3D 建模
6. **claude-mcp-drawio** - Draw.io 图表绘制
7. **claude-mcp-chrome-devtools** - Chrome 开发者工具
8. **claude-mcp-notebooklm** - NotebookLM 研究助手
9. **claude-mcp-sequential-thinking** - 顺序思维推理

### 组合插件（5 个）

1. **claude-office-suite** - 办公套件（Excel + Word）
2. **claude-dev-essentials** - 开发必备（Context7 + Codex + Sequential Thinking）
3. **claude-web-dev-kit** - Web 开发工具包（Chrome DevTools + Codex）
4. **claude-creative-suite** - 创意套件（Blender + Draw.io）
5. **claude-ai-research-kit** - AI 研究工具包（NotebookLM + Context7 + Sequential Thinking）

## 快速开始

### 添加市场

```bash
/plugin marketplace add D:/data/claude-mcp-plugins
```

### 安装插件

安装原子插件：
```bash
/plugin install claude-mcp-context7@my-mcp-plugins
```

安装组合插件：
```bash
/plugin install claude-office-suite@my-mcp-plugins
```

### 查看已安装插件

```bash
/plugin list
```

## 特性

- ✅ 完全独立的插件结构
- ✅ 上下文隔离
- ✅ 快速复用
- ✅ 场景化组合
- ✅ 占位符配置模板

## 使用场景

### 办公自动化
使用 `claude-office-suite` 处理 Excel 数据分析和 Word 文档生成。

### 开发工作流
使用 `claude-dev-essentials` 获取文档、执行代码和深度思考。

### Web 开发
使用 `claude-web-dev-kit` 进行浏览器调试和代码执行。

### 创意设计
使用 `claude-creative-suite` 进行 3D 建模和图表绘制。

### AI 研究
使用 `claude-ai-research-kit` 进行文献研究和知识整理。

## 目录结构

```
claude-mcp-plugins/
├── .claude-plugin/
│   └── marketplace.json          # 市场配置文件
├── plugins/                       # 插件目录
│   ├── claude-mcp-context7/      # 原子插件
│   ├── claude-mcp-excel/
│   ├── claude-mcp-word/
│   ├── ...
│   ├── claude-office-suite/      # 组合插件
│   ├── claude-dev-essentials/
│   └── ...
├── scripts/                       # 工具脚本
│   ├── create-plugins.sh
│   └── create-combo-plugins.sh
├── docs/                          # 详细文档
│   ├── USAGE.md
│   └── PLUGIN-GUIDE.md
├── README.md                      # 本文件
├── CHANGELOG.md                   # 版本历史
└── TESTING.md                     # 测试文档
```

## 环境变量配置

部分插件需要配置环境变量，详见各插件的 README.md 文件。

示例：
```bash
export CONTEXT7_API_KEY="your-api-key"
export EXCEL_CONFIG_PATH="path/to/excel/config"
```

## 文档

- [使用指南](./docs/USAGE.md) - 详细的使用说明
- [插件指南](./docs/PLUGIN-GUIDE.md) - 每个插件的详细配置
- [测试文档](./TESTING.md) - 测试步骤和验证方法

## 贡献

欢迎贡献新的插件或改进现有插件。

## 许可证

MIT License - 详见各插件的 LICENSE 文件

## 版本

当前版本：v1.0.0

查看更新历史：[CHANGELOG.md](./CHANGELOG.md)
