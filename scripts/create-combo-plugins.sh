#!/bin/bash

# 批量创建组合插件脚本

PLUGINS_DIR="D:/data/claude-mcp-plugins/plugins"

# 组合插件配置
declare -A COMBO_PLUGINS=(
  ["claude-dev-essentials"]="开发必备工具包|context7,codex,sequential-thinking"
  ["claude-web-dev-kit"]="Web 开发工具包|chrome-devtools,codex"
  ["claude-creative-suite"]="创意套件|blender,drawio"
  ["claude-ai-research-kit"]="AI 研究工具包|notebooklm,context7,sequential-thinking"
)

# MCP 服务器配置模板
declare -A MCP_CONFIGS=(
  ["context7"]='    "context7": {
      "type": "http",
      "url": "https://api.context7.com/mcp",
      "headers": {
        "Authorization": "Bearer ${CONTEXT7_API_KEY}"
      }
    }'
  ["codex"]='    "codex": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@codex/mcp-server"],
      "env": {
        "CODEX_API_KEY": "${CODEX_API_KEY}"
      }
    }'
  ["sequential-thinking"]='    "sequential-thinking": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@sequential-thinking/mcp-server"],
      "env": {
        "ST_CONFIG": "${ST_CONFIG}"
      }
    }'
  ["chrome-devtools"]='    "chrome-devtools": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@chrome/devtools-mcp-server"],
      "env": {
        "CHROME_PATH": "${CHROME_PATH}"
      }
    }'
  ["blender"]='    "blender": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@blender/mcp-server"],
      "env": {
        "BLENDER_PATH": "${BLENDER_PATH}"
      }
    }'
  ["drawio"]='    "drawio": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@drawio/mcp-server"],
      "env": {
        "DRAWIO_CONFIG": "${DRAWIO_CONFIG}"
      }
    }'
  ["notebooklm"]='    "notebooklm": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@notebooklm/mcp-server"],
      "env": {
        "NOTEBOOKLM_API_KEY": "${NOTEBOOKLM_API_KEY}"
      }
    }'
)

for plugin_name in "${!COMBO_PLUGINS[@]}"; do
  echo "Creating combo plugin: $plugin_name"

  # 解析配置
  IFS='|' read -r description servers <<< "${COMBO_PLUGINS[$plugin_name]}"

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
  "keywords": ["mcp", "combo", "${plugin_name#claude-}"]
}
EOF

  # 构建 .mcp.json
  echo "{" > "$PLUGINS_DIR/$plugin_name/.mcp.json"
  echo '  "mcpServers": {' >> "$PLUGINS_DIR/$plugin_name/.mcp.json"

  IFS=',' read -ra SERVER_ARRAY <<< "$servers"
  for i in "${!SERVER_ARRAY[@]}"; do
    server="${SERVER_ARRAY[$i]}"
    echo "${MCP_CONFIGS[$server]}" >> "$PLUGINS_DIR/$plugin_name/.mcp.json"
    if [ $i -lt $((${#SERVER_ARRAY[@]} - 1)) ]; then
      echo "," >> "$PLUGINS_DIR/$plugin_name/.mcp.json"
    fi
  done

  echo "" >> "$PLUGINS_DIR/$plugin_name/.mcp.json"
  echo "  }" >> "$PLUGINS_DIR/$plugin_name/.mcp.json"
  echo "}" >> "$PLUGINS_DIR/$plugin_name/.mcp.json"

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

## 包含的服务

EOF

  IFS=',' read -ra SERVER_ARRAY <<< "$servers"
  for server in "${SERVER_ARRAY[@]}"; do
    echo "- **${server} MCP Server**" >> "$PLUGINS_DIR/$plugin_name/README.md"
  done

  cat >> "$PLUGINS_DIR/$plugin_name/README.md" <<EOF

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
- 组合插件结构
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

echo "All combo plugins created successfully!"
