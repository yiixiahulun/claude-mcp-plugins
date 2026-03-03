# claude-office-suite

办公套件组合插件 - 包含 Excel 和 Word MCP 服务器。

## 包含的服务

- **Excel MCP Server** - Excel 自动化
- **Word MCP Server** - Word 文档处理

## 适用场景

- 办公文档处理
- 数据分析和报表生成
- 文档自动化工作流

## 配置

需要设置环境变量：
```bash
export EXCEL_CONFIG_PATH="path/to/excel/config"
export WORD_CONFIG_PATH="path/to/word/config"
```

## 安装

```bash
/plugin install claude-office-suite@my-mcp-plugins
```

## 使用

安装后，Excel 和 Word MCP 服务器会同时加载，可以在同一个会话中处理 Excel 和 Word 文档。

## 版本

- 当前版本：1.0.0
- 许可证：MIT
