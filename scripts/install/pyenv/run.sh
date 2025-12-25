#!/bin/bash

# Pyenv 安装脚本
# 自动安装和配置 Python 版本管理工具 pyenv

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}        Pyenv 安装工具${NC}"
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

# 检查是否已安装 pyenv
if command -v pyenv &> /dev/null; then
    current_version=$(pyenv --version)
    echo -e "${YELLOW}Pyenv 已安装: $current_version${NC}"
    echo ""
    read -p "是否重新安装/更新? (y/n): " reinstall
    if [ "$reinstall" != "y" ]; then
        echo -e "${GREEN}取消安装${NC}"
        exit 0
    fi
    echo ""
fi

# macOS 安装
if [ "$OS" = "macos" ]; then
    echo -e "${CYAN}【macOS 安装流程】${NC}"
    echo ""
    
    # 检查 Homebrew
    if ! command -v brew &> /dev/null; then
        echo -e "${YELLOW}未检测到 Homebrew，正在安装...${NC}"
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        
        if [ $? -ne 0 ]; then
            echo -e "${RED}Homebrew 安装失败${NC}"
            exit 1
        fi
        echo -e "${GREEN}Homebrew 安装成功${NC}"
        echo ""
    else
        echo -e "${GREEN}✓ Homebrew 已安装${NC}"
    fi
    
    # 安装依赖
    echo ""
    echo -e "${YELLOW}正在安装依赖...${NC}"
    brew install openssl readline sqlite3 xz zlib tcl-tk
    
    # 安装 pyenv
    echo ""
    echo -e "${YELLOW}正在安装 pyenv...${NC}"
    brew install pyenv
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ Pyenv 安装成功${NC}"
    else
        echo -e "${RED}✗ Pyenv 安装失败${NC}"
        exit 1
    fi
    
    # 配置 Shell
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
    
    # 添加 pyenv 初始化到 shell 配置
    if ! grep -q 'pyenv init' "$SHELL_RC" 2>/dev/null; then
        echo "" >> "$SHELL_RC"
        echo "# Pyenv 配置" >> "$SHELL_RC"
        echo 'export PYENV_ROOT="$HOME/.pyenv"' >> "$SHELL_RC"
        echo 'export PATH="$PYENV_ROOT/bin:$PATH"' >> "$SHELL_RC"
        echo 'eval "$(pyenv init -)"' >> "$SHELL_RC"
        echo -e "${GREEN}✓ 已添加 pyenv 配置到 $SHELL_RC${NC}"
    else
        echo -e "${YELLOW}⚠ $SHELL_RC 中已存在 pyenv 配置${NC}"
    fi

# Linux 安装
elif [ "$OS" = "linux" ]; then
    echo -e "${CYAN}【Linux 安装流程】${NC}"
    echo ""
    
    # 检测 Linux 发行版
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        DISTRO=$ID
    else
        DISTRO="unknown"
    fi
    
    echo -e "${CYAN}检测到发行版: $DISTRO${NC}"
    echo ""
    
    # 安装依赖
    echo -e "${YELLOW}正在安装依赖...${NC}"
    
    if [ "$DISTRO" = "ubuntu" ] || [ "$DISTRO" = "debian" ]; then
        sudo apt-get update
        sudo apt-get install -y make build-essential libssl-dev zlib1g-dev \
            libbz2-dev libreadline-dev libsqlite3-dev wget curl llvm \
            libncursesw5-dev xz-utils tk-dev libxml2-dev libxmlsec1-dev \
            libffi-dev liblzma-dev git
            
    elif [ "$DISTRO" = "centos" ] || [ "$DISTRO" = "rhel" ] || [ "$DISTRO" = "fedora" ]; then
        sudo yum groupinstall -y "Development Tools"
        sudo yum install -y gcc make patch zlib-devel bzip2 bzip2-devel \
            readline-devel sqlite sqlite-devel openssl-devel tk-devel \
            libffi-devel xz-devel git
    else
        echo -e "${YELLOW}⚠ 未知发行版，请手动安装依赖${NC}"
    fi
    
    # 安装 pyenv
    echo ""
    echo -e "${YELLOW}正在安装 pyenv...${NC}"
    
    if [ -d "$HOME/.pyenv" ]; then
        echo -e "${YELLOW}更新现有的 pyenv...${NC}"
        cd "$HOME/.pyenv" && git pull
    else
        curl https://pyenv.run | bash
    fi
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ Pyenv 安装成功${NC}"
    else
        echo -e "${RED}✗ Pyenv 安装失败${NC}"
        exit 1
    fi
    
    # 配置 Shell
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
    
    # 添加 pyenv 初始化到 shell 配置
    if ! grep -q 'pyenv init' "$SHELL_RC" 2>/dev/null; then
        echo "" >> "$SHELL_RC"
        echo "# Pyenv 配置" >> "$SHELL_RC"
        echo 'export PYENV_ROOT="$HOME/.pyenv"' >> "$SHELL_RC"
        echo 'export PATH="$PYENV_ROOT/bin:$PATH"' >> "$SHELL_RC"
        echo 'eval "$(pyenv init -)"' >> "$SHELL_RC"
        echo -e "${GREEN}✓ 已添加 pyenv 配置到 $SHELL_RC${NC}"
    else
        echo -e "${YELLOW}⚠ $SHELL_RC 中已存在 pyenv 配置${NC}"
    fi
fi

# 显示安装结果
echo ""
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}安装完成！${NC}"
echo ""

# 设置环境变量以便立即使用
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"

# 尝试初始化 pyenv
if command -v pyenv &> /dev/null; then
    eval "$(pyenv init -)"
    pyenv_version=$(pyenv --version)
    echo -e "${GREEN}Pyenv 版本: $pyenv_version${NC}"
    echo ""
fi

# 显示后续步骤
echo -e "${CYAN}【后续步骤】${NC}"
echo ""
echo -e "1. ${YELLOW}重新加载 Shell 配置:${NC}"
echo -e "   source $SHELL_RC"
echo ""
echo -e "2. ${YELLOW}验证安装:${NC}"
echo -e "   pyenv --version"
echo ""
echo -e "3. ${YELLOW}查看可安装的 Python 版本:${NC}"
echo -e "   pyenv install --list"
echo ""
echo -e "4. ${YELLOW}安装 Python 版本 (例如 3.11.0):${NC}"
echo -e "   pyenv install 3.11.0"
echo ""
echo -e "5. ${YELLOW}设置全局 Python 版本:${NC}"
echo -e "   pyenv global 3.11.0"
echo ""
echo -e "6. ${YELLOW}查看已安装的版本:${NC}"
echo -e "   pyenv versions"
echo ""

# 询问是否立即安装 Python 版本
read -p "是否现在安装一个 Python 版本? (y/n): " install_python

if [ "$install_python" = "y" ]; then
    echo ""
    echo -e "${YELLOW}正在获取可用的 Python 版本...${NC}"
    echo ""
    
    # 显示最新的几个稳定版本
    echo -e "${CYAN}推荐版本:${NC}"
    pyenv install --list 2>/dev/null | grep -E "^\s*3\.(11|12|13)\.[0-9]+$" | tail -5
    
    echo ""
    read -p "请输入要安装的 Python 版本 (例如: 3.11.0): " python_version
    
    if [ ! -z "$python_version" ]; then
        echo ""
        echo -e "${YELLOW}正在安装 Python $python_version...${NC}"
        echo -e "${CYAN}(这可能需要几分钟时间)${NC}"
        echo ""
        
        pyenv install "$python_version"
        
        if [ $? -eq 0 ]; then
            echo ""
            echo -e "${GREEN}✓ Python $python_version 安装成功${NC}"
            
            read -p "是否设置为全局默认版本? (y/n): " set_global
            if [ "$set_global" = "y" ]; then
                pyenv global "$python_version"
                echo -e "${GREEN}✓ 已设置 Python $python_version 为全局版本${NC}"
            fi
        else
            echo ""
            echo -e "${RED}✗ Python $python_version 安装失败${NC}"
        fi
    fi
fi

echo ""
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}感谢使用 Pyenv 安装工具！${NC}"
echo ""
echo -e "${YELLOW}提示: 请运行以下命令使配置生效${NC}"
echo -e "  source $SHELL_RC"
echo ""

