# iScripts - 脚本集合工具

<div align="center">

**一个简洁高效的 Shell 脚本集合工具**

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Shell](https://img.shields.io/badge/shell-bash-green.svg)](https://www.gnu.org/software/bash/)
[![Platform](https://img.shields.io/badge/platform-macOS%20%7C%20Linux-lightgrey.svg)](https://github.com)

</div>

## 📖 简介

iScripts 是一个简洁的 Shell 脚本集合工具，通过清晰的菜单快速访问各类实用脚本。

## ✨ 特性

- 🎯 **直观菜单** - 主菜单直接显示所有可用脚本
- 📁 **独立目录** - 每个脚本独立存放，易于管理
- 📚 **详细文档** - 每个脚本都有完整的 README 说明
- 🎨 **彩色界面** - 美观的彩色输出
- 🔧 **易于扩展** - 模块化设计，轻松添加新脚本
- 💻 **跨平台** - 支持 macOS 和 Linux 系统

## 🚀 快速开始

### 安装

```bash
# 克隆仓库
git clone https://github.com/yourusername/iScripts.git
cd iScripts

# 添加可执行权限
chmod +x iscripts.sh

# 运行主菜单
./iscripts.sh
```

### 可选：添加到系统路径

```bash
# 添加到 ~/.bashrc 或 ~/.zshrc
echo 'alias iscripts="/path/to/iScripts/iscripts.sh"' >> ~/.zshrc
source ~/.zshrc

# 现在可以在任何地方运行
iscripts
```

## 📋 可用脚本

### 软件安装类

| 脚本 | 功能描述 |
|------|----------|
| **Pyenv 安装** | 自动安装和配置 Python 版本管理工具 pyenv |
| **NVM 安装** | 自动安装和配置 Node.js 版本管理工具 nvm |
| **Fastlane 安装** | 自动安装 iOS/Android 自动化部署工具 fastlane |

### 工具类

| 脚本 | 功能描述 |
|------|----------|
| **添加脚本工具** | 快速创建新脚本并自动添加到主菜单 |

## 📁 目录结构

```
iScripts/
├── iscripts.sh              # 主菜单脚本
├── README.md                # 项目说明文档
├── QUICKSTART.md            # 快速开始指南
└── scripts/                 # 脚本目录
    ├── install/             # 软件安装类
    │   ├── pyenv/          # Python 版本管理
    │   ├── nvm/            # Node.js 版本管理
    │   └── fastlane/       # iOS/Android 自动化
    └── tools/               # 工具类
        └── add-script/      # 添加脚本工具
```

## 🔧 添加自定义脚本

### 1. 创建脚本目录

```bash
mkdir -p scripts/category/script-name
```

### 2. 创建运行脚本

```bash
cat > scripts/category/script-name/run.sh << 'EOF'
#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}        脚本标题${NC}"
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo ""

# 脚本逻辑
echo "Hello World!"

echo ""
EOF

chmod +x scripts/category/script-name/run.sh
```

### 3. 创建 README

```bash
cat > scripts/category/script-name/README.md << 'EOF'
# 脚本名称

## 功能描述
详细描述脚本的功能

## 使用方法
\`\`\`bash
bash scripts/category/script-name/run.sh
\`\`\`

## 功能特性
- 特性 1
- 特性 2
EOF
```

### 4. 添加到主菜单

编辑 `iscripts.sh`，在 `main_menu()` 函数中添加：

```bash
echo -e "${CYAN}【类别名】${NC}"
echo -e "  ${BLUE}X.${NC} 脚本名称 - 简短描述"

# 在 case 语句中添加
X) run_script "category/script-name" ;;
```

## 📖 使用示例

### 示例 1: 安装 Pyenv

```bash
./iscripts.sh
# 输入: 1

# 自动完成：
# • 检测系统类型
# • 安装所有依赖
# • 配置 Shell 环境
# • 可选安装 Python 版本
```

### 示例 2: 安装 NVM

```bash
./iscripts.sh
# 输入: 2

# 自动完成：
# • 下载并安装 NVM
# • 配置环境变量
# • 可选安装 Node.js LTS
```

### 示例 3: 添加新脚本

```bash
./iscripts.sh
# 输入: 4

# 交互式创建：
# • 输入脚本信息
# • 自动创建文件
# • 自动添加到菜单
```

## 🛠️ 依赖要求

### 基础依赖
- bash (>= 4.0)
- coreutils (基本命令行工具)

### 特定脚本依赖
请查看各脚本的 README 了解具体依赖

## 🤝 贡献

欢迎贡献新的脚本或改进现有脚本！

### 贡献步骤

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingScript`)
3. 提交更改 (`git commit -m 'Add some AmazingScript'`)
4. 推送到分支 (`git push origin feature/AmazingScript`)
5. 创建 Pull Request

### 贡献指南

- 遵循现有的代码风格
- 为新脚本提供完整的 README
- 确保脚本在 macOS 和 Linux 上都能运行
- 添加适当的错误处理
- 使用彩色输出提升用户体验

## 📝 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

## 👨‍💻 作者

**kcui**

## 📮 反馈

如有问题或建议，请：
- 提交 [Issue](https://github.com/yourusername/iScripts/issues)
- 发送邮件至 your.email@example.com

---

<div align="center">
Made with ❤️ by kcui
</div>
