# 使用指南

## 安装和配置

### 1. 添加市场

在 Claude Code 中执行：

```
/plugin marketplace add D:/data/claude-mcp-plugins
```

这会将本地市场添加到 Claude Code 的插件市场列表中。

### 2. 查看可用插件

```
/plugin marketplace list
```

或者查看特定市场的插件：

```
/plugin search @my-mcp-plugins
```

### 3. 安装插件

安装原子插件：
```
/plugin install claude-mcp-context7@my-mcp-plugins
```

安装组合插件：
```
/plugin install claude-office-suite@my-mcp-plugins
```

### 4. 查看已安装插件

```
/plugin list
```

### 5. 卸载插件

```
/plugin uninstall claude-mcp-context7
```

---

## 使用场景示例

### 场景 1：办公文档处理

**需求：** 处理 Excel 数据并生成 Word 报告

**步骤：**
1. 安装 `claude-office-suite`
   ```
   /plugin install claude-office-suite@my-mcp-plugins
   ```

2. 配置环境变量
   ```bash
   export EXCEL_CONFIG_PATH="path/to/excel/config"
   export WORD_CONFIG_PATH="path/to/word/config"
   ```

3. 使用 Excel 和 Word MCP 服务器处理文档

---

### 场景 2：开发工作流

**需求：** 查询文档、执行代码、深度思考

**步骤：**
1. 安装 `claude-dev-essentials`
   ```
   /plugin install claude-dev-essentials@my-mcp-plugins
   ```

2. 配置环境变量
   ```bash
   export CONTEXT7_API_KEY="your-api-key"
   export CODEX_API_KEY="your-api-key"
   export ST_CONFIG="path/to/config"
   ```

3. 同时使用 Context7、Codex 和 Sequential Thinking

---

### 场景 3：Web 开发调试

**需求：** 浏览器调试和代码执行

**步骤：**
1. 安装 `claude-web-dev-kit`
   ```
   /plugin install claude-web-dev-kit@my-mcp-plugins
   ```

2. 配置环境变量
   ```bash
   export CHROME_PATH="path/to/chrome"
   export CODEX_API_KEY="your-api-key"
   ```

3. 使用 Chrome DevTools 和 Codex 进行开发

---

### 场景 4：创意设计

**需求：** 3D 建模和图表绘制

**步骤：**
1. 安装 `claude-creative-suite`
   ```
   /plugin install claude-creative-suite@my-mcp-plugins
   ```

2. 配置环境变量
   ```bash
   export BLENDER_PATH="path/to/blender"
   export DRAWIO_CONFIG="path/to/drawio/config"
   ```

3. 使用 Blender 和 Draw.io 进行创意工作

---

### 场景 5：AI 研究

**需求：** 文献研究和知识整理

**步骤：**
1. 安装 `claude-ai-research-kit`
   ```
   /plugin install claude-ai-research-kit@my-mcp-plugins
   ```

2. 配置环境变量
   ```bash
   export NOTEBOOKLM_API_KEY="your-api-key"
   export CONTEXT7_API_KEY="your-api-key"
   export ST_CONFIG="path/to/config"
   ```

3. 使用 NotebookLM、Context7 和 Sequential Thinking 进行研究

---

## 常见问题

### Q: 如何更新插件？

A: 重新安装插件即可：
```
/plugin install claude-mcp-context7@my-mcp-plugins
```

### Q: 如何查看插件详情？

A: 查看插件目录下的 README.md 文件：
```
D:/data/claude-mcp-plugins/plugins/claude-mcp-context7/README.md
```

### Q: 环境变量在哪里配置？

A: 在系统环境变量或 shell 配置文件（如 `.bashrc`、`.zshrc`）中配置。

### Q: 可以同时安装多个插件吗？

A: 可以。每个插件都是独立的，可以同时安装和使用。

### Q: 组合插件和原子插件有什么区别？

A:
- **原子插件**：包含单个 MCP 服务器
- **组合插件**：包含多个 MCP 服务器，适合特定场景

### Q: 如何自定义插件配置？

A: 编辑插件目录下的 `.mcp.json` 文件，修改 MCP 服务器配置。

---

## 高级用法

### 创建自定义组合插件

1. 复制现有组合插件目录
2. 修改 `plugin.json` 和 `.mcp.json`
3. 更新 `marketplace.json` 添加新插件
4. 重新添加市场

### 修改插件配置

编辑插件的 `.mcp.json` 文件，修改 MCP 服务器的配置参数。

### 添加自定义脚本

在插件的 `scripts/` 目录下添加自定义脚本，用于自动化任务。

---

## 故障排除

### 插件安装失败

1. 检查市场路径是否正确
2. 检查 `marketplace.json` 配置是否正确
3. 检查插件目录结构是否完整

### MCP 服务器无法加载

1. 检查环境变量是否配置正确
2. 检查 `.mcp.json` 配置是否正确
3. 查看 Claude Code 的错误日志

### 插件冲突

如果多个插件包含相同的 MCP 服务器，可能会发生冲突。建议：
- 使用组合插件而不是多个原子插件
- 或者只安装需要的原子插件

---

## 更多帮助

- 查看 [插件指南](./PLUGIN-GUIDE.md) 了解每个插件的详细配置
- 查看 [测试文档](../TESTING.md) 了解测试方法
- 查看各插件的 README.md 文件
