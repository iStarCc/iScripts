# Pyenv 安装工具

## 功能描述

自动安装和配置 Python 版本管理工具 pyenv，支持 macOS 和 Linux 系统。

## 什么是 Pyenv？

Pyenv 是一个强大的 Python 版本管理工具，可以让您：
- 在系统中安装多个 Python 版本
- 轻松切换不同的 Python 版本
- 为不同项目设置不同的 Python 版本
- 不影响系统自带的 Python

## 功能特性

- ✅ 自动检测操作系统（macOS/Linux）
- ✅ 自动安装所需依赖
- ✅ 自动配置 Shell 环境（zsh/bash）
- ✅ 支持安装后立即安装 Python 版本
- ✅ 详细的安装步骤提示
- ✅ 错误检查和提示

## 使用方法

### 通过主菜单运行

```bash
./iscripts.sh
# 选择: 软件安装类
# 选择: Pyenv 安装
```

### 直接运行

```bash
bash scripts/install/pyenv/run.sh
```

## 安装流程

### macOS

1. 检查并安装 Homebrew（如需要）
2. 安装依赖包：
   - openssl
   - readline
   - sqlite3
   - xz
   - zlib
   - tcl-tk
3. 通过 Homebrew 安装 pyenv
4. 配置 Shell 环境

### Linux

1. 检测 Linux 发行版
2. 安装编译依赖包（根据发行版）
3. 下载并安装 pyenv
4. 配置 Shell 环境

## 使用示例

### 示例 1: 全新安装

```bash
$ bash scripts/install/pyenv/run.sh

═══════════════════════════════════════
        Pyenv 安装工具
═══════════════════════════════════════

检测到系统: macOS

【macOS 安装流程】

✓ Homebrew 已安装

正在安装依赖...
✓ 依赖安装完成

正在安装 pyenv...
✓ Pyenv 安装成功

正在配置 Shell 环境...
✓ 已添加 pyenv 配置到 /Users/kcui/.zshrc

═══════════════════════════════════════
安装完成！

Pyenv 版本: pyenv 2.3.36

【后续步骤】
...
```

### 示例 2: 安装 Python 版本

安装完 pyenv 后，脚本会询问是否安装 Python 版本：

```bash
是否现在安装一个 Python 版本? (y/n): y

正在获取可用的 Python 版本...

推荐版本:
  3.11.5
  3.11.6
  3.12.0
  3.12.1

请输入要安装的 Python 版本: 3.11.6

正在安装 Python 3.11.6...
(这可能需要几分钟时间)

✓ Python 3.11.6 安装成功

是否设置为全局默认版本? (y/n): y
✓ 已设置 Python 3.11.6 为全局版本
```

## Pyenv 常用命令

### 查看版本

```bash
# 查看 pyenv 版本
pyenv --version

# 查看已安装的 Python 版本
pyenv versions

# 查看当前使用的版本
pyenv version
```

### 安装 Python

```bash
# 查看可安装的版本
pyenv install --list

# 安装指定版本
pyenv install 3.11.6

# 卸载指定版本
pyenv uninstall 3.11.6
```

### 切换版本

```bash
# 设置全局默认版本
pyenv global 3.11.6

# 设置当前目录版本
pyenv local 3.11.6

# 设置当前 Shell 会话版本
pyenv shell 3.11.6
```

### 更新 pyenv

```bash
# macOS (使用 Homebrew)
brew upgrade pyenv

# Linux
cd ~/.pyenv && git pull
```

## 环境配置

安装脚本会自动在您的 Shell 配置文件中添加：

### Zsh (~/.zshrc) 或 Bash (~/.bashrc)

```bash
# Pyenv 配置
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
```

## 验证安装

安装完成后，运行以下命令验证：

```bash
# 重新加载配置
source ~/.zshrc  # 或 source ~/.bashrc

# 检查 pyenv
pyenv --version

# 检查 Python（如果已安装）
python --version
```

## 常见问题

### Q1: 安装失败怎么办？

**A**: 
1. 检查网络连接
2. 确认有足够的磁盘空间
3. 查看错误信息，可能需要安装某些依赖
4. 尝试手动安装依赖包

### Q2: Python 安装很慢？

**A**: 
- Python 需要从源码编译，通常需要 5-10 分钟
- 可以使用镜像加速：
  ```bash
  export PYTHON_BUILD_MIRROR_URL="https://npm.taobao.org/mirrors/python/"
  ```

### Q3: 如何在项目中使用特定版本？

**A**:
```bash
cd your-project
pyenv local 3.11.6
# 这会在项目目录创建 .python-version 文件
```

### Q4: 如何卸载 pyenv？

**A**:
```bash
# macOS
brew uninstall pyenv

# Linux
rm -rf ~/.pyenv

# 然后从 Shell 配置文件中删除 pyenv 相关配置
```

### Q5: pyenv 命令未找到？

**A**:
```bash
# 重新加载配置
source ~/.zshrc  # 或 source ~/.bashrc

# 或重启终端
```

## 系统要求

### macOS
- macOS 10.15 或更高版本
- Xcode Command Line Tools
- Homebrew（脚本会自动安装）

### Linux
- Ubuntu 18.04+ / Debian 10+ / CentOS 7+ / Fedora
- sudo 权限
- 基本编译工具（脚本会自动安装）

## 依赖项

脚本会自动安装以下依赖：

### macOS
- openssl, readline, sqlite3, xz, zlib, tcl-tk

### Ubuntu/Debian
- build-essential, libssl-dev, zlib1g-dev, libbz2-dev
- libreadline-dev, libsqlite3-dev, wget, curl, llvm
- libncursesw5-dev, xz-utils, tk-dev, libxml2-dev
- libxmlsec1-dev, libffi-dev, liblzma-dev

### CentOS/RHEL/Fedora
- Development Tools, gcc, make, patch
- zlib-devel, bzip2, bzip2-devel, readline-devel
- sqlite, sqlite-devel, openssl-devel, tk-devel
- libffi-devel, xz-devel

## 最佳实践

1. **版本管理**
   - 为不同项目使用不同的 Python 版本
   - 使用 `pyenv local` 设置项目特定版本

2. **虚拟环境**
   - 结合 `pyenv-virtualenv` 插件使用
   - 每个项目创建独立的虚拟环境

3. **定期更新**
   - 定期更新 pyenv 本身
   - 关注 Python 新版本发布

## 相关资源

- [Pyenv GitHub](https://github.com/pyenv/pyenv)
- [Pyenv 官方文档](https://github.com/pyenv/pyenv#readme)
- [Python 官网](https://www.python.org/)

## 故障排除

如遇问题，请检查：
1. 系统版本是否支持
2. 网络连接是否正常
3. 是否有足够的磁盘空间
4. 依赖包是否完整安装
5. Shell 配置是否正确加载

## 技术支持

如需帮助，请：
- 查看脚本输出的错误信息
- 参考 Pyenv 官方文档
- 提交 Issue 反馈问题

