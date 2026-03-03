# MCP 插件市场测试文档

## 测试环境

- 市场路径：`D:/data/claude-mcp-plugins`
- 市场名称：`my-mcp-plugins`
- 插件总数：14 个（9 个原子插件 + 5 个组合插件）

## 测试步骤

### 1. 添加本地市场

**命令：**
```
/plugin marketplace add D:/data/claude-mcp-plugins
```

**预期结果：**
- 显示：`Marketplace added successfully`
- 市场名称：`my-mcp-plugins`

**验证方法：**
```
/plugin marketplace list
```

---

### 2. 测试安装原子插件

#### 2.1 安装 claude-mcp-context7

**命令：**
```
/plugin install claude-mcp-context7@my-mcp-plugins
```

**预期结果：**
- 显示：`Plugin installed successfully`
- Context7 MCP 服务器已加载

**验证方法：**
```
/mcp
```
应该显示 `context7` 服务器

#### 2.2 安装 claude-mcp-excel

**命令：**
```
/plugin install claude-mcp-excel@my-mcp-plugins
```

**预期结果：**
- 显示：`Plugin installed successfully`
- Excel MCP 服务器已加载

---

### 3. 测试安装组合插件

#### 3.1 安装 claude-office-suite

**命令：**
```
/plugin install claude-office-suite@my-mcp-plugins
```

**预期结果：**
- 显示：`Plugin installed successfully`
- Excel 和 Word MCP 服务器同时加载

**验证方法：**
```
/mcp
```
应该显示 `excel` 和 `word` 服务器

#### 3.2 安装 claude-dev-essentials

**命令：**
```
/plugin install claude-dev-essentials@my-mcp-plugins
```

**预期结果：**
- 显示：`Plugin installed successfully`
- Context7、Codex、Sequential Thinking 三个服务器同时加载

---

### 4. 验证 MCP 服务器加载

**命令：**
```
/mcp
```

**预期结果：**
显示所有已安装插件的 MCP 服务器列表，包括：
- context7（如果安装了 claude-mcp-context7）
- excel（如果安装了 claude-mcp-excel 或 claude-office-suite）
- word（如果安装了 claude-office-suite）
- codex（如果安装了 claude-dev-essentials）
- sequential-thinking（如果安装了 claude-dev-essentials）

---

### 5. 测试插件卸载

**命令：**
```
/plugin uninstall claude-mcp-context7
```

**预期结果：**
- 显示：`Plugin uninstalled successfully`
- Context7 MCP 服务器已卸载

---

## 测试检查清单

- [ ] 成功添加本地市场
- [ ] 可以列出市场中的所有插件
- [ ] 成功安装原子插件（claude-mcp-context7）
- [ ] 成功安装原子插件（claude-mcp-excel）
- [ ] 成功安装组合插件（claude-office-suite）
- [ ] 成功安装组合插件（claude-dev-essentials）
- [ ] MCP 服务器正确加载
- [ ] 可以查看已安装的插件列表
- [ ] 可以成功卸载插件

---

## 已知问题

记录测试过程中发现的问题：

1. **问题描述：**
   -

   **解决方案：**
   -

---

## 测试结果

**测试日期：** 2026-03-03

**测试状态：** 待测试

**测试人员：**

**备注：**
- 需要用户在 Claude Code 中手动执行测试命令
- 测试完成后更新此文档

---

## 环境变量配置

测试前需要配置的环境变量（根据实际情况）：

```bash
# Context7
export CONTEXT7_API_KEY="your-api-key"

# Excel
export EXCEL_CONFIG_PATH="path/to/excel/config"

# Word
export WORD_CONFIG_PATH="path/to/word/config"

# Codex
export CODEX_API_KEY="your-api-key"

# Blender
export BLENDER_PATH="path/to/blender"

# Draw.io
export DRAWIO_CONFIG="path/to/drawio/config"

# Chrome DevTools
export CHROME_PATH="path/to/chrome"

# NotebookLM
export NOTEBOOKLM_API_KEY="your-api-key"

# Sequential Thinking
export ST_CONFIG="path/to/config"
```

**注意：** 这些是占位符配置，实际使用时需要替换为真实的值。
