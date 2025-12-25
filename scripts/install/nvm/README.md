# NVM 安装工具

## 功能描述

自动安装和配置 Node.js 版本管理工具 nvm，支持 macOS 和 Linux 系统。

## 什么是 NVM？

NVM (Node Version Manager) 是一个 Node.js 版本管理工具，可以：
- 在系统中安装多个 Node.js 版本
- 轻松切换不同的 Node.js 版本
- 为不同项目设置不同的 Node.js 版本
- 不影响系统自带的 Node.js

## 功能特性

- ✅ 自动检测操作系统（macOS/Linux）
- ✅ 自动下载最新版 NVM
- ✅ 自动配置 Shell 环境（zsh/bash）
- ✅ 支持安装后立即安装 Node.js
- ✅ 提供 LTS、最新版、指定版本三种安装选项
- ✅ 详细的安装步骤提示

## 使用方法

### 通过主菜单运行

```bash
./iscripts.sh
# 选择: NVM 安装
```

### 直接运行

```bash
bash scripts/install/nvm/run.sh
```

## 安装流程

1. 检测操作系统
2. 检查依赖（curl/wget）
3. 下载并安装 NVM
4. 配置 Shell 环境
5. 可选：安装 Node.js 版本

## NVM 常用命令

### 版本管理

```bash
# 查看 NVM 版本
nvm --version

# 查看已安装的 Node.js 版本
nvm list

# 查看当前使用的版本
nvm current

# 查看可安装的远程版本
nvm list-remote
```

### 安装 Node.js

```bash
# 安装 LTS 版本（推荐）
nvm install --lts

# 安装最新稳定版
nvm install node

# 安装指定版本
nvm install 20.10.0

# 安装最新的某个大版本
nvm install 18
```

### 切换版本

```bash
# 使用指定版本
nvm use 20.10.0

# 使用 LTS 版本
nvm use --lts

# 设置默认版本
nvm alias default 20.10.0

# 设置 LTS 为默认
nvm alias default 'lts/*'
```

### 卸载版本

```bash
# 卸载指定版本
nvm uninstall 18.0.0

# 卸载当前版本
nvm uninstall current
```

## 使用示例

### 示例 1: 全新安装并安装 LTS 版本

```bash
$ bash scripts/install/nvm/run.sh

═══════════════════════════════════════
        NVM 安装工具
═══════════════════════════════════════

检测到系统: macOS

正在下载并安装 NVM...
✓ NVM 安装成功

正在配置 Shell 环境...
✓ 配置已添加

是否现在安装 Node.js? (y/n): y

安装选项：
  1. 安装 LTS (长期支持) 版本 - 推荐
  2. 安装最新稳定版
  3. 安装指定版本

请选择 [1-3]: 1

正在安装 Node.js LTS 版本...
✓ Node.js LTS 安装成功
✓ 已设置 LTS 为默认版本

Node.js 版本: v20.10.0
npm 版本: 10.2.3
```

### 示例 2: 为不同项目使用不同版本

```bash
# 项目 A 使用 Node 18
cd project-a
nvm use 18
echo "18" > .nvmrc  # 创建版本文件

# 项目 B 使用 Node 20
cd project-b
nvm use 20
echo "20" > .nvmrc

# 以后进入项目目录
cd project-a
nvm use  # 自动读取 .nvmrc
```

## .nvmrc 文件

在项目根目录创建 `.nvmrc` 文件指定 Node.js 版本：

```bash
# 创建 .nvmrc
echo "20.10.0" > .nvmrc

# 或指定 LTS
echo "lts/*" > .nvmrc

# 使用项目指定的版本
nvm use
```

## 环境配置

安装脚本会自动在您的 Shell 配置文件中添加：

### Zsh (~/.zshrc) 或 Bash (~/.bashrc)

```bash
# NVM 配置
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
```

## 验证安装

```bash
# 重新加载配置
source ~/.zshrc  # 或 source ~/.bashrc

# 检查 NVM
nvm --version

# 检查 Node.js
node --version
npm --version
```

## 常见问题

### Q1: nvm 命令未找到？

**A**: 
```bash
# 重新加载配置
source ~/.zshrc  # 或 source ~/.bashrc

# 或重启终端
```

### Q2: 安装 Node.js 很慢？

**A**: 
- 网络原因，请耐心等待
- 可以使用镜像加速：
  ```bash
  export NVM_NODEJS_ORG_MIRROR=https://npmmirror.com/mirrors/node
  nvm install 20
  ```

### Q3: 如何在新终端自动使用项目的 Node 版本？

**A**: 
在 Shell 配置文件中添加：
```bash
# 自动使用 .nvmrc 版本
autoload -U add-zsh-hook
load-nvmrc() {
  if [[ -f .nvmrc && -r .nvmrc ]]; then
    nvm use
  fi
}
add-zsh-hook chpwd load-nvmrc
load-nvmrc
```

### Q4: 如何卸载 NVM？

**A**:
```bash
# 删除 NVM 目录
rm -rf ~/.nvm

# 从 Shell 配置文件中删除 NVM 相关配置
vim ~/.zshrc  # 或 ~/.bashrc
```

### Q5: 安装了新版本但还是使用旧版本？

**A**:
```bash
# 切换到新版本
nvm use 20.10.0

# 设置为默认版本
nvm alias default 20.10.0
```

## 系统要求

### macOS
- macOS 10.15 或更高版本
- curl 或 wget

### Linux
- 任何主流发行版
- curl 或 wget
- bash 或 zsh

## NPM 镜像配置

安装 Node.js 后，建议配置 npm 镜像加速：

```bash
# 使用淘宝镜像
npm config set registry https://registry.npmmirror.com

# 验证配置
npm config get registry

# 安装 cnpm（可选）
npm install -g cnpm --registry=https://registry.npmmirror.com
```

## 最佳实践

1. **版本选择**
   - 生产环境使用 LTS 版本
   - 学习和测试可以使用最新版

2. **项目管理**
   - 每个项目创建 `.nvmrc` 文件
   - 团队统一 Node.js 版本

3. **定期更新**
   - 定期更新 NVM 本身
   - 关注 Node.js 新版本发布

4. **全局工具**
   - 不同版本的全局工具是独立的
   - 切换版本后需要重新安装全局工具

## 相关资源

- [NVM GitHub](https://github.com/nvm-sh/nvm)
- [Node.js 官网](https://nodejs.org/)
- [NPM 官网](https://www.npmjs.com/)

## 故障排除

如遇问题，请检查：
1. 网络连接是否正常
2. Shell 配置是否正确加载
3. 权限是否充足
4. 是否与其他 Node 安装冲突

## 更新 NVM

```bash
# 重新运行安装脚本即可更新
bash scripts/install/nvm/run.sh
```

