# 插件详细指南

本文档提供每个插件的详细说明和配置示例。

---

## 原子插件

### 1. claude-mcp-context7

**功能：** Context7 文档查询 MCP 服务器

**配置：**
```json
{
  "mcpServers": {
    "context7": {
      "type": "http",
      "url": "https://api.context7.com/mcp",
      "headers": {
        "Authorization": "Bearer ${CONTEXT7_API_KEY}"
      }
    }
  }
}
```

**环境变量：**
```bash
export CONTEXT7_API_KEY="your-api-key"
```

**使用场景：**
- 实时文档检索
- API 文档查询
- 技术文档搜索

---

### 2. claude-mcp-excel

**功能：** Excel 自动化 MCP 服务器

**配置：**
```json
{
  "mcpServers": {
    "excel": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@microsoft/excel-mcp-server"],
      "env": {
        "EXCEL_CONFIG": "${EXCEL_CONFIG}"
      }
    }
  }
}
```

**环境变量：**
```bash
export EXCEL_CONFIG="path/to/excel/config"
```

**使用场景：**
- 数据分析
- 报表生成
- Excel 自动化

---

### 3. claude-mcp-word

**功能：** Word 文档处理 MCP 服务器

**配置：**
```json
{
  "mcpServers": {
    "word": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@microsoft/word-mcp-server"],
      "env": {
        "WORD_CONFIG": "${WORD_CONFIG}"
      }
    }
  }
}
```

**环境变量：**
```bash
export WORD_CONFIG="path/to/word/config"
```

**使用场景：**
- 文档生成
- 报告撰写
- 文档格式化

---

### 4. claude-mcp-codex

**功能：** Codex 代码执行 MCP 服务器

**配置：**
```json
{
  "mcpServers": {
    "codex": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@codex/mcp-server"],
      "env": {
        "CODEX_API_KEY": "${CODEX_API_KEY}"
      }
    }
  }
}
```

**环境变量：**
```bash
export CODEX_API_KEY="your-api-key"
```

**使用场景：**
- 代码执行
- 脚本运行
- 开发调试

---

### 5. claude-mcp-blender

**功能：** Blender 3D 建模 MCP 服务器

**配置：**
```json
{
  "mcpServers": {
    "blender": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@blender/mcp-server"],
      "env": {
        "BLENDER_PATH": "${BLENDER_PATH}"
      }
    }
  }
}
```

**环境变量：**
```bash
export BLENDER_PATH="path/to/blender"
```

**使用场景：**
- 3D 建模
- 渲染
- 动画制作

---

### 6. claude-mcp-drawio

**功能：** Draw.io 图表绘制 MCP 服务器

**配置：**
```json
{
  "mcpServers": {
    "drawio": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@drawio/mcp-server"],
      "env": {
        "DRAWIO_CONFIG": "${DRAWIO_CONFIG}"
      }
    }
  }
}
```

**环境变量：**
```bash
export DRAWIO_CONFIG="path/to/drawio/config"
```

**使用场景：**
- 流程图绘制
- 架构图设计
- UML 图表

---

### 7. claude-mcp-chrome-devtools

**功能：** Chrome 开发者工具 MCP 服务器

**配置：**
```json
{
  "mcpServers": {
    "chrome-devtools": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@chrome/devtools-mcp-server"],
      "env": {
        "CHROME_PATH": "${CHROME_PATH}"
      }
    }
  }
}
```

**环境变量：**
```bash
export CHROME_PATH="path/to/chrome"
```

**使用场景：**
- 浏览器调试
- 性能分析
- 网络监控

---

### 8. claude-mcp-notebooklm

**功能：** NotebookLM 研究助手 MCP 服务器

**配置：**
```json
{
  "mcpServers": {
    "notebooklm": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@notebooklm/mcp-server"],
      "env": {
        "NOTEBOOKLM_API_KEY": "${NOTEBOOKLM_API_KEY}"
      }
    }
  }
}
```

**环境变量：**
```bash
export NOTEBOOKLM_API_KEY="your-api-key"
```

**使用场景：**
- 文献研究
- 知识整理
- 笔记管理

---

### 9. claude-mcp-sequential-thinking

**功能：** 顺序思维推理 MCP 服务器

**配置：**
```json
{
  "mcpServers": {
    "sequential-thinking": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@sequential-thinking/mcp-server"],
      "env": {
        "ST_CONFIG": "${ST_CONFIG}"
      }
    }
  }
}
```

**环境变量：**
```bash
export ST_CONFIG="path/to/config"
```

**使用场景：**
- 复杂问题分析
- 逻辑推理
- 决策支持

---

## 组合插件

### 1. claude-office-suite

**包含服务：**
- Excel MCP Server
- Word MCP Server

**适用场景：**
- 办公文档处理
- 数据分析和报表生成
- 文档自动化工作流

**配置示例：**
```bash
export EXCEL_CONFIG_PATH="path/to/excel/config"
export WORD_CONFIG_PATH="path/to/word/config"
```

---

### 2. claude-dev-essentials

**包含服务：**
- Context7 MCP Server
- Codex MCP Server
- Sequential Thinking MCP Server

**适用场景：**
- 开发工作流
- 文档查询 + 代码执行
- 深度思考和问题分析

**配置示例：**
```bash
export CONTEXT7_API_KEY="your-api-key"
export CODEX_API_KEY="your-api-key"
export ST_CONFIG="path/to/config"
```

---

### 3. claude-web-dev-kit

**包含服务：**
- Chrome DevTools MCP Server
- Codex MCP Server

**适用场景：**
- Web 开发
- 浏览器调试 + 代码执行
- 前端开发工作流

**配置示例：**
```bash
export CHROME_PATH="path/to/chrome"
export CODEX_API_KEY="your-api-key"
```

---

### 4. claude-creative-suite

**包含服务：**
- Blender MCP Server
- Draw.io MCP Server

**适用场景：**
- 创意设计
- 3D 建模 + 图表绘制
- 视觉设计工作流

**配置示例：**
```bash
export BLENDER_PATH="path/to/blender"
export DRAWIO_CONFIG="path/to/drawio/config"
```

---

### 5. claude-ai-research-kit

**包含服务：**
- NotebookLM MCP Server
- Context7 MCP Server
- Sequential Thinking MCP Server

**适用场景：**
- AI 研究
- 文献研究 + 文档查询 + 深度思考
- 学术研究工作流

**配置示例：**
```bash
export NOTEBOOKLM_API_KEY="your-api-key"
export CONTEXT7_API_KEY="your-api-key"
export ST_CONFIG="path/to/config"
```

---

## 自定义配置

### 修改 MCP 服务器配置

编辑插件目录下的 `.mcp.json` 文件：

```json
{
  "mcpServers": {
    "server-name": {
      "type": "stdio",
      "command": "your-command",
      "args": ["arg1", "arg2"],
      "env": {
        "ENV_VAR": "${ENV_VAR}"
      }
    }
  }
}
```

### 添加新的 MCP 服务器

在组合插件的 `.mcp.json` 中添加新的服务器配置：

```json
{
  "mcpServers": {
    "existing-server": { ... },
    "new-server": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@new/mcp-server"]
    }
  }
}
```

---

## 故障排除

### 服务器无法启动

1. 检查环境变量是否正确配置
2. 检查命令路径是否正确
3. 查看 Claude Code 错误日志

### 配置不生效

1. 重新安装插件
2. 检查 `.mcp.json` 语法是否正确
3. 重启 Claude Code

### 性能问题

1. 减少同时运行的 MCP 服务器数量
2. 使用原子插件而不是组合插件
3. 优化环境变量配置
