#!/bin/bash

# 批量创建原子插件脚本

PLUGINS_DIR="D:/data/claude-mcp-plugins/plugins"

# 插件配置数组
declare -A PLUGINS=(
  ["claude-mcp-excel"]="Excel 自动化 MCP 服务器|npx|-y|@microsoft/excel-mcp-server|EXCEL_CONFIG"
  ["claude-mcp-word"]="Word 文档处理 MCP 服务器|npx|-y|@microsoft/word-mcp-server|WORD_CONFIG"
  ["claude-mcp-codex"]="Codex 代码执行 MCP 服务器|npx|-y|@codex/mcp-server|CODEX_API_KEY"
  ["claude-mcp-blender"]="Blender 3D 建模 MCP 服务器|npx|-y|@blender/mcp-server|BLENDER_PATH"
  ["claude-mcp-drawio"]="Draw.io 图表绘制 MCP 服务器|npx|-y|@drawio/mcp-server|DRAWIO_CONFIG"
  ["claude-mcp-chrome-devtools"]="Chrome 开发者工具 MCP 服务器|npx|-y|@chrome/devtools-mcp-server|CHROME_PATH"
  ["claude-mcp-notebooklm"]="NotebookLM 研究助手 MCP 服务器|npx|-y|@notebooklm/mcp-server|NOTEBOOKLM_API_KEY"
  ["claude-mcp-sequential-thinking"]="顺序思维推理 MCP 服务器|npx|-y|@sequential-thinking/mcp-server|ST_CONFIG"
)

for plugin_name in "${!PLUGINS[@]}"; do
  echo "Creating plugin: $plugin_name"

  # 解析配置
  IFS='|' read -r description command arg1 arg2 env_var <<< "${PLUGINS[$plugin_name]}"

  # 创建目录结构
  mkdir -p "$PLUGINS_DIR/$plugin_name/.claude-plugin"
  mkdir -p "$PLUGINS_DIR/$plugin_name/commands"
  mkdir -p "$PLUGINS_DIR/$plugin_name/agents"
  mkdir -p "$PLUGINS_DIR/$plugin_name/skills"
  mkdir -p "$PLUGINS_DIR/$plugin_name/hooks/scripts"
  mkdir -p "$PLUGINS_DIR/$plugin_name/scripts"

  # 创建 plugin.json
  cat > "$PLUGINS_DIR/$plugin_name/.claude-plugin/plugin.json" <<EOF
{
  "name": "$plugin_name",
  "version": "1.0.0",
  "description": "$description",
  "author": {
    "name": "Your Name",
    "email": "your.email@example.com"
  },
  "license": "MIT",
  "keywords": ["mcp", "${plugin_name#claude-mcp-}"]
}
EOF

  # 创建 .mcp.json
  server_name="${plugin_name#claude-mcp-}"
  cat > "$PLUGINS_DIR/$plugin_name/.mcp.json" <<EOF
{
  "mcpServers": {
    "$server_name": {
      "type": "stdio",
      "command": "$command",
      "args": ["$arg1", "$arg2"],
      "env": {
        "${env_var}": "\${${env_var}}"
      }
    }
  }
}
EOF

  # 创建占位符文件
  touch "$PLUGINS_DIR/$plugin_name/commands/.gitkeep"
  touch "$PLUGINS_DIR/$plugin_name/agents/.gitkeep"
  touch "$PLUGINS_DIR/$plugin_name/skills/.gitkeep"
  touch "$PLUGINS_DIR/$plugin_name/hooks/scripts/.gitkeep"
  touch "$PLUGINS_DIR/$plugin_name/scripts/.gitkeep"
  echo '{"hooks":{}}' > "$PLUGINS_DIR/$plugin_name/hooks/hooks.json"
  echo '{}' > "$PLUGINS_DIR/$plugin_name/.lsp.json"
  echo '{}' > "$PLUGINS_DIR/$plugin_name/settings.json"

  # 创建 README.md
  cat > "$PLUGINS_DIR/$plugin_name/README.md" <<EOF
# $plugin_name

$description

## 功能

提供 ${plugin_name#claude-mcp-} 相关功能。

## 配置

需要设置环境变量：
\`\`\`bash
export ${env_var}="your-value"
\`\`\`

## 安装

\`\`\`bash
/plugin install $plugin_name@my-mcp-plugins
\`\`\`

## 版本

- 当前版本：1.0.0
- 许可证：MIT
EOF

  # 创建 CHANGELOG.md
  cat > "$PLUGINS_DIR/$plugin_name/CHANGELOG.md" <<EOF
# Changelog

## [1.0.0] - 2026-03-03

### Added
- 初始版本
- ${plugin_name#claude-mcp-} MCP 服务器配置
- 完整插件结构模板
EOF

  # 创建 LICENSE
  cat > "$PLUGINS_DIR/$plugin_name/LICENSE" <<EOF
MIT License

Copyright (c) 2026 Your Name

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
EOF

  echo "✓ Created $plugin_name"
done

echo "All plugins created successfully!"
