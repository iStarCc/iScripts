#!/bin/bash

# NVM 安装脚本
# 自动安装和配置 Node.js 版本管理工具 nvm

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}        NVM 安装工具${NC}"
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo ""

# 检测操作系统
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macos"
    echo -e "${CYAN}检测到系统: macOS${NC}"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS="linux"
    echo -e "${CYAN}检测到系统: Linux${NC}"
else
    echo -e "${RED}不支持的操作系统${NC}"
    exit 1
fi

echo ""

# 检查是否已安装 nvm
if [ -d "$HOME/.nvm" ]; then
    echo -e "${YELLOW}NVM 已安装${NC}"
    if [ -s "$HOME/.nvm/nvm.sh" ]; then
        source "$HOME/.nvm/nvm.sh"
        current_version=$(nvm --version 2>/dev/null)
        if [ ! -z "$current_version" ]; then
            echo -e "${GREEN}当前版本: $current_version${NC}"
        fi
    fi
    echo ""
    read -p "是否重新安装/更新? (y/n): " reinstall
    if [ "$reinstall" != "y" ]; then
        echo -e "${GREEN}取消安装${NC}"
        exit 0
    fi
    echo ""
fi

# 安装 NVM
echo -e "${CYAN}【开始安装 NVM】${NC}"
echo ""

# 检查依赖
echo -e "${YELLOW}检查依赖...${NC}"
if ! command -v curl &> /dev/null && ! command -v wget &> /dev/null; then
    echo -e "${RED}需要 curl 或 wget${NC}"
    
    if [ "$OS" = "macos" ]; then
        echo -e "${YELLOW}macOS 通常已预装 curl${NC}"
    elif [ "$OS" = "linux" ]; then
        echo -e "${YELLOW}正在安装 curl...${NC}"
        if command -v apt-get &> /dev/null; then
            sudo apt-get update && sudo apt-get install -y curl
        elif command -v yum &> /dev/null; then
            sudo yum install -y curl
        fi
    fi
fi

# 下载并安装 NVM
echo ""
echo -e "${YELLOW}正在下载并安装 NVM...${NC}"
echo ""

NVM_VERSION="v0.39.7"
NVM_INSTALL_SCRIPT="https://raw.githubusercontent.com/nvm-sh/nvm/$NVM_VERSION/install.sh"

if command -v curl &> /dev/null; then
    curl -o- "$NVM_INSTALL_SCRIPT" | bash
else
    wget -qO- "$NVM_INSTALL_SCRIPT" | bash
fi

if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}✓ NVM 安装成功${NC}"
else
    echo ""
    echo -e "${RED}✗ NVM 安装失败${NC}"
    exit 1
fi

# 配置 Shell 环境
echo ""
echo -e "${YELLOW}正在配置 Shell 环境...${NC}"

# 检测使用的 Shell
if [ -n "$ZSH_VERSION" ] || [ "$SHELL" = "/bin/zsh" ]; then
    SHELL_RC="$HOME/.zshrc"
    SHELL_NAME="zsh"
else
    SHELL_RC="$HOME/.bashrc"
    SHELL_NAME="bash"
fi

# NVM 安装脚本通常会自动添加配置，检查是否已存在
if grep -q 'NVM_DIR' "$SHELL_RC" 2>/dev/null; then
    echo -e "${GREEN}✓ Shell 配置已存在${NC}"
else
    echo -e "${YELLOW}添加 NVM 配置到 $SHELL_RC${NC}"
    cat >> "$SHELL_RC" << 'EOF'

# NVM 配置
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
EOF
    echo -e "${GREEN}✓ 配置已添加${NC}"
fi

# 加载 NVM
echo ""
echo -e "${YELLOW}加载 NVM...${NC}"
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# 验证安装
if command -v nvm &> /dev/null; then
    nvm_version=$(nvm --version)
    echo -e "${GREEN}✓ NVM 版本: $nvm_version${NC}"
else
    echo -e "${YELLOW}⚠ 请重新加载 Shell 后再使用 NVM${NC}"
fi

# 显示安装结果
echo ""
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}安装完成！${NC}"
echo ""

# 显示后续步骤
echo -e "${CYAN}【后续步骤】${NC}"
echo ""
echo -e "1. ${YELLOW}重新加载 Shell 配置:${NC}"
echo -e "   source $SHELL_RC"
echo ""
echo -e "2. ${YELLOW}验证安装:${NC}"
echo -e "   nvm --version"
echo ""
echo -e "3. ${YELLOW}查看可安装的 Node.js 版本:${NC}"
echo -e "   nvm list-remote"
echo ""
echo -e "4. ${YELLOW}安装 Node.js LTS 版本:${NC}"
echo -e "   nvm install --lts"
echo ""
echo -e "5. ${YELLOW}安装指定版本 (例如 20.10.0):${NC}"
echo -e "   nvm install 20.10.0"
echo ""
echo -e "6. ${YELLOW}设置默认版本:${NC}"
echo -e "   nvm alias default 20.10.0"
echo ""
echo -e "7. ${YELLOW}查看已安装的版本:${NC}"
echo -e "   nvm list"
echo ""
echo -e "8. ${YELLOW}切换版本:${NC}"
echo -e "   nvm use 20.10.0"
echo ""

# 询问是否立即安装 Node.js
read -p "是否现在安装 Node.js? (y/n): " install_node

if [ "$install_node" = "y" ]; then
    echo ""
    echo -e "${YELLOW}安装选项：${NC}"
    echo -e "  ${BLUE}1.${NC} 安装 LTS (长期支持) 版本 - 推荐"
    echo -e "  ${BLUE}2.${NC} 安装最新稳定版"
    echo -e "  ${BLUE}3.${NC} 安装指定版本"
    echo ""
    read -p "请选择 [1-3]: " install_choice
    
    case $install_choice in
        1)
            echo ""
            echo -e "${YELLOW}正在安装 Node.js LTS 版本...${NC}"
            echo -e "${CYAN}(这可能需要几分钟时间)${NC}"
            echo ""
            nvm install --lts
            if [ $? -eq 0 ]; then
                echo ""
                echo -e "${GREEN}✓ Node.js LTS 安装成功${NC}"
                nvm alias default 'lts/*'
                echo -e "${GREEN}✓ 已设置 LTS 为默认版本${NC}"
                echo ""
                echo -e "${CYAN}Node.js 版本: $(node --version)${NC}"
                echo -e "${CYAN}npm 版本: $(npm --version)${NC}"
            else
                echo ""
                echo -e "${RED}✗ Node.js 安装失败${NC}"
            fi
            ;;
        2)
            echo ""
            echo -e "${YELLOW}正在安装最新稳定版...${NC}"
            echo ""
            nvm install node
            if [ $? -eq 0 ]; then
                echo ""
                echo -e "${GREEN}✓ Node.js 最新版安装成功${NC}"
                nvm alias default node
                echo -e "${GREEN}✓ 已设置为默认版本${NC}"
            fi
            ;;
        3)
            echo ""
            read -p "请输入要安装的版本号 (如: 20.10.0): " node_version
            if [ ! -z "$node_version" ]; then
                echo ""
                echo -e "${YELLOW}正在安装 Node.js $node_version...${NC}"
                echo ""
                nvm install "$node_version"
                if [ $? -eq 0 ]; then
                    echo ""
                    echo -e "${GREEN}✓ Node.js $node_version 安装成功${NC}"
                    read -p "是否设置为默认版本? (y/n): " set_default
                    if [ "$set_default" = "y" ]; then
                        nvm alias default "$node_version"
                        echo -e "${GREEN}✓ 已设置为默认版本${NC}"
                    fi
                fi
            fi
            ;;
    esac
fi

echo ""
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}感谢使用 NVM 安装工具！${NC}"
echo ""
echo -e "${YELLOW}提示: 请运行以下命令使配置生效${NC}"
echo -e "  source $SHELL_RC"
echo ""
echo -e "${CYAN}NVM 常用命令：${NC}"
echo -e "  nvm install <version>  - 安装指定版本"
echo -e "  nvm use <version>      - 使用指定版本"
echo -e "  nvm list               - 查看已安装版本"
echo -e "  nvm current            - 查看当前版本"
echo ""

