#!/bin/bash

# Fastlane 安装脚本
# 自动安装 iOS/Android 自动化部署工具 fastlane

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}        Fastlane 安装工具${NC}"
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

# 检查是否已安装 fastlane
if command -v fastlane &> /dev/null; then
    current_version=$(fastlane --version | head -1)
    echo -e "${YELLOW}Fastlane 已安装${NC}"
    echo -e "${GREEN}$current_version${NC}"
    echo ""
    read -p "是否重新安装/更新? (y/n): " reinstall
    if [ "$reinstall" != "y" ]; then
        echo -e "${GREEN}取消安装${NC}"
        exit 0
    fi
    echo ""
fi

# 选择安装方式
echo -e "${CYAN}【选择安装方式】${NC}"
echo ""
echo -e "  ${BLUE}1.${NC} 使用 Homebrew 安装 (macOS 推荐)"
echo -e "  ${BLUE}2.${NC} 使用 RubyGems 安装 (通用)"
echo -e "  ${BLUE}3.${NC} 使用 Bundler 安装 (项目级)"
echo ""
read -p "请选择 [1-3]: " install_method

case $install_method in
    1)
        # Homebrew 安装
        if [ "$OS" != "macos" ]; then
            echo -e "${RED}Homebrew 方式仅支持 macOS${NC}"
            exit 1
        fi
        
        echo ""
        echo -e "${CYAN}【使用 Homebrew 安装】${NC}"
        echo ""
        
        # 检查 Homebrew
        if ! command -v brew &> /dev/null; then
            echo -e "${YELLOW}未检测到 Homebrew，正在安装...${NC}"
            /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
            
            if [ $? -ne 0 ]; then
                echo -e "${RED}Homebrew 安装失败${NC}"
                exit 1
            fi
            echo -e "${GREEN}✓ Homebrew 安装成功${NC}"
        else
            echo -e "${GREEN}✓ Homebrew 已安装${NC}"
        fi
        
        # 安装 fastlane
        echo ""
        echo -e "${YELLOW}正在安装 fastlane...${NC}"
        brew install fastlane
        
        if [ $? -eq 0 ]; then
            echo -e "${GREEN}✓ Fastlane 安装成功${NC}"
        else
            echo -e "${RED}✗ Fastlane 安装失败${NC}"
            exit 1
        fi
        ;;
        
    2)
        # RubyGems 安装
        echo ""
        echo -e "${CYAN}【使用 RubyGems 安装】${NC}"
        echo ""
        
        # 检查 Ruby
        if ! command -v ruby &> /dev/null; then
            echo -e "${RED}未找到 Ruby，请先安装 Ruby${NC}"
            
            if [ "$OS" = "macos" ]; then
                echo -e "${YELLOW}macOS 通常已预装 Ruby${NC}"
            elif [ "$OS" = "linux" ]; then
                echo -e "${YELLOW}可以使用以下命令安装：${NC}"
                echo -e "  Ubuntu/Debian: sudo apt-get install ruby-full"
                echo -e "  CentOS/RHEL: sudo yum install ruby"
            fi
            exit 1
        fi
        
        ruby_version=$(ruby --version)
        echo -e "${GREEN}✓ Ruby 已安装: $ruby_version${NC}"
        
        # 检查 gem
        if ! command -v gem &> /dev/null; then
            echo -e "${RED}未找到 gem 命令${NC}"
            exit 1
        fi
        
        # 安装 fastlane
        echo ""
        echo -e "${YELLOW}正在通过 gem 安装 fastlane...${NC}"
        echo -e "${CYAN}(这可能需要几分钟时间)${NC}"
        echo ""
        
        # 使用 --user-install 避免需要 sudo
        gem install fastlane --user-install
        
        if [ $? -eq 0 ]; then
            echo ""
            echo -e "${GREEN}✓ Fastlane 安装成功${NC}"
            
            # 添加 gem 路径到 PATH
            GEM_PATH=$(ruby -e 'puts Gem.user_dir')/bin
            
            # 检测 Shell
            if [ -n "$ZSH_VERSION" ] || [ "$SHELL" = "/bin/zsh" ]; then
                SHELL_RC="$HOME/.zshrc"
            else
                SHELL_RC="$HOME/.bashrc"
            fi
            
            if ! grep -q "$GEM_PATH" "$SHELL_RC" 2>/dev/null; then
                echo ""
                echo -e "${YELLOW}添加 gem 路径到 PATH...${NC}"
                echo "" >> "$SHELL_RC"
                echo "# Ruby Gems" >> "$SHELL_RC"
                echo "export PATH=\"\$PATH:$GEM_PATH\"" >> "$SHELL_RC"
                echo -e "${GREEN}✓ 已添加到 $SHELL_RC${NC}"
            fi
        else
            echo ""
            echo -e "${RED}✗ Fastlane 安装失败${NC}"
            exit 1
        fi
        ;;
        
    3)
        # Bundler 安装
        echo ""
        echo -e "${CYAN}【使用 Bundler 安装（项目级）】${NC}"
        echo ""
        
        # 检查 Ruby 和 Bundler
        if ! command -v ruby &> /dev/null; then
            echo -e "${RED}未找到 Ruby${NC}"
            exit 1
        fi
        
        if ! command -v bundle &> /dev/null; then
            echo -e "${YELLOW}未找到 Bundler，正在安装...${NC}"
            gem install bundler --user-install
        fi
        
        # 获取项目目录
        read -p "请输入项目目录路径 [默认: 当前目录]: " project_dir
        project_dir=${project_dir:-.}
        
        if [ ! -d "$project_dir" ]; then
            echo -e "${RED}目录不存在${NC}"
            exit 1
        fi
        
        cd "$project_dir"
        
        # 创建 Gemfile
        if [ ! -f "Gemfile" ]; then
            echo -e "${YELLOW}创建 Gemfile...${NC}"
            cat > Gemfile << 'EOF'
source "https://rubygems.org"

gem "fastlane"
EOF
            echo -e "${GREEN}✓ Gemfile 创建完成${NC}"
        else
            echo -e "${YELLOW}Gemfile 已存在${NC}"
            if ! grep -q "fastlane" Gemfile; then
                echo -e "${YELLOW}添加 fastlane 到 Gemfile...${NC}"
                echo 'gem "fastlane"' >> Gemfile
            fi
        fi
        
        # 安装依赖
        echo ""
        echo -e "${YELLOW}正在安装依赖...${NC}"
        bundle install
        
        if [ $? -eq 0 ]; then
            echo ""
            echo -e "${GREEN}✓ Fastlane 安装成功${NC}"
            echo -e "${CYAN}使用 'bundle exec fastlane' 运行${NC}"
        else
            echo ""
            echo -e "${RED}✗ 安装失败${NC}"
            exit 1
        fi
        ;;
        
    *)
        echo -e "${RED}无效选项${NC}"
        exit 1
        ;;
esac

# 显示安装结果
echo ""
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}安装完成！${NC}"
echo ""

# 验证安装
if command -v fastlane &> /dev/null; then
    fastlane_version=$(fastlane --version)
    echo -e "${GREEN}Fastlane 版本信息：${NC}"
    echo "$fastlane_version"
else
    echo -e "${YELLOW}⚠ 请重新加载 Shell 或重启终端${NC}"
fi

# 显示后续步骤
echo ""
echo -e "${CYAN}【后续步骤】${NC}"
echo ""

if [ "$install_method" = "2" ]; then
    echo -e "1. ${YELLOW}重新加载 Shell 配置:${NC}"
    echo -e "   source $SHELL_RC"
    echo ""
fi

echo -e "2. ${YELLOW}验证安装:${NC}"
if [ "$install_method" = "3" ]; then
    echo -e "   bundle exec fastlane --version"
else
    echo -e "   fastlane --version"
fi
echo ""

echo -e "3. ${YELLOW}初始化 fastlane (在项目目录中):${NC}"
if [ "$install_method" = "3" ]; then
    echo -e "   bundle exec fastlane init"
else
    echo -e "   fastlane init"
fi
echo ""

echo -e "4. ${YELLOW}查看可用操作:${NC}"
if [ "$install_method" = "3" ]; then
    echo -e "   bundle exec fastlane actions"
else
    echo -e "   fastlane actions"
fi
echo ""

echo -e "5. ${YELLOW}运行测试:${NC}"
if [ "$install_method" = "3" ]; then
    echo -e "   bundle exec fastlane test"
else
    echo -e "   fastlane test"
fi
echo ""

# 初始化项目
read -p "是否在当前项目中初始化 fastlane? (y/n): " init_fastlane

if [ "$init_fastlane" = "y" ]; then
    read -p "项目目录路径 [默认: 当前目录]: " init_dir
    init_dir=${init_dir:-.}
    
    if [ ! -d "$init_dir" ]; then
        echo -e "${RED}目录不存在${NC}"
    else
        cd "$init_dir"
        echo ""
        echo -e "${YELLOW}正在初始化 fastlane...${NC}"
        echo ""
        
        if [ "$install_method" = "3" ]; then
            bundle exec fastlane init
        else
            fastlane init
        fi
        
        if [ $? -eq 0 ]; then
            echo ""
            echo -e "${GREEN}✓ Fastlane 初始化完成${NC}"
            echo -e "${CYAN}配置文件位置: $init_dir/fastlane/${NC}"
        fi
    fi
fi

echo ""
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}感谢使用 Fastlane 安装工具！${NC}"
echo ""

echo -e "${CYAN}Fastlane 用途：${NC}"
echo -e "  • 自动化 iOS/Android 构建"
echo -e "  • 自动化应用发布"
echo -e "  • 截图和元数据管理"
echo -e "  • 证书和描述文件管理"
echo -e "  • 测试自动化"
echo ""

echo -e "${CYAN}相关资源：${NC}"
echo -e "  • 官方文档: https://docs.fastlane.tools"
echo -e "  • GitHub: https://github.com/fastlane/fastlane"
echo ""

