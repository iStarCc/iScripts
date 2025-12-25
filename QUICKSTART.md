# iScripts 快速开始

## 🚀 立即使用

```bash
cd /Users/kcui/iScripts
./iscripts.sh
```

您将看到简洁的主菜单，直接显示所有可用脚本：

```
╔═══════════════════════════════════════════════════════╗
║                                                       ║
║              iScripts - 脚本集合工具                  ║
║                                                       ║
╚═══════════════════════════════════════════════════════╝

请选择要运行的脚本：

【软件安装类】
  1. Pyenv 安装 - Python 版本管理工具

【更多功能】
  a. 添加自定义脚本

  0. 退出

请输入选项:
```

## 📦 当前可用脚本

### 1. Pyenv 安装

自动安装和配置 Python 版本管理工具 pyenv

**使用方法**:
```bash
./iscripts.sh
# 输入: 1
```

**功能**:
- ✅ 自动检测系统类型（macOS/Linux）
- ✅ 自动安装所有依赖
- ✅ 配置 Shell 环境
- ✅ 可选择安装 Python 版本
- ✅ 详细的操作提示

**详细文档**: [scripts/install/pyenv/README.md](scripts/install/pyenv/README.md)

## 💡 使用技巧

### 创建别名（推荐）

```bash
# 添加到 ~/.zshrc 或 ~/.bashrc
echo 'alias iscripts="/Users/kcui/iScripts/iscripts.sh"' >> ~/.zshrc
source ~/.zshrc

# 现在可以在任何地方运行
iscripts
```

### 直接运行脚本

如果您知道脚本路径，可以直接运行：

```bash
bash scripts/install/pyenv/run.sh
```

## 🔧 添加新脚本

1. **创建脚本目录**
```bash
mkdir -p scripts/分类/脚本名
```

2. **创建执行脚本**
```bash
# 创建 run.sh
vim scripts/分类/脚本名/run.sh
chmod +x scripts/分类/脚本名/run.sh
```

3. **创建说明文档**
```bash
# 创建 README.md
vim scripts/分类/脚本名/README.md
```

4. **添加到主菜单**
```bash
# 编辑 iscripts.sh
vim iscripts.sh
# 在 main_menu() 函数中添加新选项
```

## 📖 查看文档

每个脚本都有详细的 README 文档：

```bash
# 查看 pyenv 安装脚本文档
cat scripts/install/pyenv/README.md

# 或在浏览器中查看（如果使用 GitHub）
```

## ❓ 常见问题

### Q: 脚本无法执行？
```bash
chmod +x iscripts.sh
chmod +x scripts/*/*/run.sh
```

### Q: 如何卸载 iScripts？
```bash
rm -rf /Users/kcui/iScripts
# 从 Shell 配置文件中删除别名
```

## 📞 需要帮助？

- 查看项目 [README.md](README.md)
- 查看具体脚本的 README
- 提交 Issue 反馈问题

---

**开始使用**: `./iscripts.sh`
