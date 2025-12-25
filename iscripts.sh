#!/bin/bash

# iScripts - 脚本集合工具
# 作者: kcui
# 日期: 2025-12-25

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# 获取脚本所在目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 清屏函数
clear_screen() {
    clear
}

# 显示标题
show_header() {
    clear_screen
    echo -e "${CYAN}╔═══════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║                                                       ║${NC}"
    echo -e "${CYAN}║              ${YELLOW}iScripts - 脚本集合工具${CYAN}              ║${NC}"
    echo -e "${CYAN}║                                                       ║${NC}"
    echo -e "${CYAN}╚═══════════════════════════════════════════════════════╝${NC}"
    echo ""
}

# 暂停函数
pause() {
    echo ""
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    read -p "按回车键返回主菜单..."
}

# 主菜单
main_menu() {
    while true; do
        show_header
        echo -e "${GREEN}请选择要运行的脚本：${NC}"
        echo ""
        echo -e "${CYAN}【软件安装类】${NC}"
        echo -e "  ${BLUE}1.${NC} Pyenv 安装 - Python 版本管理工具"
        echo -e "  ${BLUE}2.${NC} NVM 安装 - Node.js 版本管理工具"
        echo -e "  ${BLUE}3.${NC} Fastlane 安装 - iOS/Android 自动化部署"
        echo ""
        echo -e "${CYAN}【工具类】${NC}"
        echo -e "  ${BLUE}4.${NC} 添加脚本工具 - 快速创建新脚本"
        echo ""
        echo -e "  ${RED}0.${NC} 退出"
        echo ""
        read -p "请输入选项: " choice
        
        case $choice in
            1)
                run_script "install/pyenv"
                ;;
            2)
                run_script "install/nvm"
                ;;
            3)
                run_script "install/fastlane"
                ;;
            4)
                run_script "tools/add-script"
                ;;
            0)
                echo ""
                echo -e "${GREEN}感谢使用 iScripts！${NC}"
                exit 0
                ;;
            *)
                echo -e "${RED}无效选项，请重新选择${NC}"
                sleep 1
                ;;
        esac
    done
}

# 运行脚本函数
run_script() {
    local script_path="$SCRIPT_DIR/scripts/$1"
    local script_file="$script_path/run.sh"
    
    if [ -f "$script_file" ]; then
        clear_screen
        bash "$script_file"
        echo ""
        echo -e "${GREEN}✓ 脚本执行完成${NC}"
        pause
    else
        clear_screen
        echo -e "${RED}错误：脚本不存在 ($script_file)${NC}"
        pause
    fi
}


# 主程序入口
main() {
    # 检查是否在正确的目录
    if [ ! -d "$SCRIPT_DIR/scripts" ]; then
        echo -e "${YELLOW}警告：scripts 目录不存在，正在创建...${NC}"
        mkdir -p "$SCRIPT_DIR/scripts"
    fi
    
    # 启动主菜单
    main_menu
}

# 运行主程序
main
