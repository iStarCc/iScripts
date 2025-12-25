#!/bin/bash

# 添加脚本工具
# 自动创建新脚本并添加到主菜单

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# 获取脚本根目录
ISCRIPTS_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}        脚本添加工具${NC}"
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo ""

echo -e "${CYAN}此工具将帮助您快速创建新脚本并添加到主菜单${NC}"
echo ""

# 输入脚本信息
read -p "脚本类别 (如: install, tools, utils): " category
if [ -z "$category" ]; then
    echo -e "${RED}类别不能为空${NC}"
    exit 1
fi

read -p "脚本名称 (如: docker, nodejs): " script_name
if [ -z "$script_name" ]; then
    echo -e "${RED}脚本名称不能为空${NC}"
    exit 1
fi

read -p "脚本显示名称 (如: Docker 安装): " display_name
if [ -z "$display_name" ]; then
    echo -e "${RED}显示名称不能为空${NC}"
    exit 1
fi

read -p "脚本简短描述: " description

# 创建脚本目录
script_dir="$ISCRIPTS_ROOT/scripts/$category/$script_name"
echo ""
echo -e "${YELLOW}创建目录: $script_dir${NC}"

if [ -d "$script_dir" ]; then
    echo -e "${RED}目录已存在，是否覆盖? (y/n)${NC}"
    read -p "> " overwrite
    if [ "$overwrite" != "y" ]; then
        echo -e "${YELLOW}取消创建${NC}"
        exit 0
    fi
fi

mkdir -p "$script_dir"

# 创建 run.sh
echo -e "${YELLOW}创建 run.sh...${NC}"
cat > "$script_dir/run.sh" << 'EOFSCRIPT'
#!/bin/bash

# SCRIPT_DISPLAY_NAME
# SCRIPT_DESCRIPTION

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}        SCRIPT_DISPLAY_NAME${NC}"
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

# TODO: 在此处添加您的安装/配置逻辑

echo -e "${GREEN}脚本执行完成！${NC}"
echo ""
EOFSCRIPT

# 替换占位符
sed -i '' "s/SCRIPT_DISPLAY_NAME/$display_name/g" "$script_dir/run.sh"
sed -i '' "s/SCRIPT_DESCRIPTION/$description/g" "$script_dir/run.sh"

chmod +x "$script_dir/run.sh"
echo -e "${GREEN}✓ run.sh 创建完成${NC}"

# 创建 README.md
echo -e "${YELLOW}创建 README.md...${NC}"
cat > "$script_dir/README.md" << EOFREADME
# $display_name

## 功能描述

$description

## 功能特性

- ✅ 自动检测操作系统（macOS/Linux）
- ✅ 自动安装所需依赖
- ✅ 自动配置环境
- ✅ 详细的操作提示

## 使用方法

### 通过主菜单运行

\`\`\`bash
./iscripts.sh
# 选择对应选项
\`\`\`

### 直接运行

\`\`\`bash
bash scripts/$category/$script_name/run.sh
\`\`\`

## 安装流程

### macOS

1. 检查依赖
2. 安装软件
3. 配置环境

### Linux

1. 检测发行版
2. 安装依赖
3. 安装软件
4. 配置环境

## 依赖

### macOS
- Homebrew（如需要）

### Linux
- 根据发行版自动安装

## 注意事项

- 需要网络连接
- 某些操作可能需要 sudo 权限

## 常见问题

### Q1: 安装失败？
检查网络连接和系统权限

### Q2: 如何卸载？
参考官方文档进行卸载

## 相关资源

- [官方网站](https://example.com)
- [官方文档](https://docs.example.com)
EOFREADME

echo -e "${GREEN}✓ README.md 创建完成${NC}"

# 获取下一个可用的菜单编号
echo ""
echo -e "${YELLOW}分析主菜单...${NC}"

main_script="$ISCRIPTS_ROOT/iscripts.sh"

# 查找当前最大的数字编号
max_num=$(grep -E "echo -e.*\\\${BLUE}[0-9]+\." "$main_script" | sed -E 's/.*\$\{BLUE\}([0-9]+)\..*/\1/' | sort -n | tail -1)
next_num=$((max_num + 1))

echo -e "${CYAN}建议使用编号: $next_num${NC}"
echo ""

# 生成要添加的菜单代码
category_upper=$(echo "$category" | tr '[:lower:]' '[:upper:]')
category_display="${category_upper:0:1}${category:1}"

echo -e "${GREEN}请在主菜单中添加以下内容：${NC}"
echo ""
echo -e "${YELLOW}1. 在菜单显示部分添加：${NC}"
echo -e "${BLUE}════════════════════════════════════════${NC}"
cat << EOFMENU
echo -e "  \\\${BLUE}$next_num.\\\${NC} $display_name - $description"
EOFMENU
echo -e "${BLUE}════════════════════════════════════════${NC}"
echo ""

echo -e "${YELLOW}2. 在 case 语句中添加：${NC}"
echo -e "${BLUE}════════════════════════════════════════${NC}"
cat << EOFCASE
            $next_num)
                run_script "$category/$script_name"
                ;;
EOFCASE
echo -e "${BLUE}════════════════════════════════════════${NC}"
echo ""

# 询问是否自动添加到主菜单
read -p "是否自动添加到主菜单？(y/n): " auto_add

if [ "$auto_add" = "y" ]; then
    echo ""
    echo -e "${YELLOW}正在修改主菜单...${NC}"
    
    # 备份原文件
    cp "$main_script" "$main_script.backup"
    
    # 在菜单显示部分添加（在【更多功能】之前）
    sed -i '' "/echo -e \"\${CYAN}【更多功能】\${NC}\"/i\\
        echo -e \"  \\\${BLUE}$next_num.\\\${NC} $display_name - $description\"\\
" "$main_script"
    
    # 在 case 语句中添加（在 a|A) 之前）
    sed -i '' "/a|A)/i\\
            $next_num)\\
                run_script \"$category/$script_name\"\\
                ;;\\
" "$main_script"
    
    echo -e "${GREEN}✓ 主菜单已更新${NC}"
    echo -e "${CYAN}备份文件: $main_script.backup${NC}"
else
    echo -e "${YELLOW}请手动编辑 iscripts.sh 添加菜单项${NC}"
fi

echo ""
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}脚本创建完成！${NC}"
echo ""
echo -e "${CYAN}脚本位置：${NC}"
echo -e "  $script_dir/run.sh"
echo -e "  $script_dir/README.md"
echo ""
echo -e "${CYAN}下一步：${NC}"
echo -e "  1. 编辑 $script_dir/run.sh 实现具体功能"
echo -e "  2. 完善 $script_dir/README.md 文档"
echo -e "  3. 测试脚本: bash $script_dir/run.sh"
echo ""

