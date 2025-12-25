# Fastlane 安装工具

## 功能描述

自动安装 iOS/Android 自动化部署工具 fastlane，支持多种安装方式。

## 什么是 Fastlane？

Fastlane 是最简单的方式来自动化 iOS 和 Android 应用的构建和发布流程，可以：
- 自动化截图生成
- 自动化 beta 测试发布
- 自动化应用商店部署
- 管理证书和描述文件
- 运行测试

## 功能特性

- ✅ 支持三种安装方式（Homebrew / RubyGems / Bundler）
- ✅ 自动检测系统环境
- ✅ 自动配置 PATH 环境变量
- ✅ 支持项目初始化
- ✅ 详细的使用指南

## 使用方法

### 通过主菜单运行

```bash
./iscripts.sh
# 选择: Fastlane 安装
```

### 直接运行

```bash
bash scripts/install/fastlane/run.sh
```

## 安装方式

### 1. Homebrew 安装（macOS 推荐）

**优点**：
- 简单快速
- 自动管理依赖
- 易于更新

**使用场景**：
- macOS 系统
- 全局使用

```bash
# 安装
brew install fastlane

# 更新
brew upgrade fastlane
```

### 2. RubyGems 安装（通用）

**优点**：
- 跨平台
- 获取最新版本

**使用场景**：
- Linux 系统
- 需要最新版本

```bash
# 安装
gem install fastlane --user-install

# 更新
gem update fastlane
```

### 3. Bundler 安装（项目级）

**优点**：
- 项目隔离
- 版本锁定
- 团队协作

**使用场景**：
- 多人协作项目
- 需要固定版本

```bash
# Gemfile
source "https://rubygems.org"
gem "fastlane"

# 安装
bundle install

# 使用
bundle exec fastlane
```

## 快速开始

### 1. 初始化项目

```bash
# 进入项目目录
cd your-project

# 初始化 fastlane
fastlane init

# 或使用 bundle
bundle exec fastlane init
```

### 2. 选择项目类型

初始化时会询问项目类型：
- **iOS**: 自动化 iOS 应用发布
- **Android**: 自动化 Android 应用发布
- **Manual**: 手动配置

### 3. 配置 Fastfile

编辑 `fastlane/Fastfile` 配置自动化流程：

```ruby
default_platform(:ios)

platform :ios do
  desc "运行测试"
  lane :test do
    scan
  end

  desc "构建应用"
  lane :beta do
    build_app
    upload_to_testflight
  end

  desc "发布到 App Store"
  lane :release do
    build_app
    upload_to_app_store
  end
end
```

## Fastlane 常用命令

### 基本命令

```bash
# 查看版本
fastlane --version

# 查看可用操作
fastlane actions

# 查看可用 lane
fastlane lanes

# 运行指定 lane
fastlane ios test
fastlane ios beta
```

### iOS 相关

```bash
# 初始化 iOS 项目
fastlane init

# 截图
fastlane snapshot

# 上传到 TestFlight
fastlane pilot upload

# 管理证书
fastlane match
```

### Android 相关

```bash
# 初始化 Android 项目
fastlane init

# 构建
fastlane build

# 上传到 Google Play
fastlane supply
```

## 目录结构

初始化后的项目结构：

```
your-project/
├── fastlane/
│   ├── Fastfile          # 主配置文件
│   ├── Appfile           # 应用信息配置
│   ├── Matchfile         # 证书管理配置（可选）
│   └── README.md         # 文档
├── Gemfile               # Ruby 依赖（使用 Bundler 时）
└── Gemfile.lock          # 依赖锁定文件
```

## 使用示例

### 示例 1: iOS 自动化测试和发布

```ruby
# fastlane/Fastfile
platform :ios do
  desc "运行所有测试"
  lane :test do
    scan(scheme: "YourApp")
  end

  desc "发布到 TestFlight"
  lane :beta do
    increment_build_number
    build_app(scheme: "YourApp")
    upload_to_testflight
    slack(message: "新版本已上传到 TestFlight")
  end

  desc "发布到 App Store"
  lane :release do
    capture_screenshots
    build_app(scheme: "YourApp")
    upload_to_app_store
    slack(message: "新版本已发布")
  end
end
```

运行：
```bash
fastlane ios test
fastlane ios beta
fastlane ios release
```

### 示例 2: Android 自动化发布

```ruby
# fastlane/Fastfile
platform :android do
  desc "运行测试"
  lane :test do
    gradle(task: "test")
  end

  desc "构建并发布到内部测试"
  lane :beta do
    gradle(task: "bundle")
    upload_to_play_store(track: "internal")
  end

  desc "发布到生产环境"
  lane :release do
    gradle(task: "bundle")
    upload_to_play_store(track: "production")
  end
end
```

## 常用插件

```bash
# 安装插件
fastlane add_plugin version_icon
fastlane add_plugin slack

# 使用插件
lane :beta do
  version_icon
  build_app
  slack(message: "构建完成")
end
```

## 环境变量

Fastlane 支持使用环境变量：

```bash
# .env 文件
FASTLANE_USER="your@email.com"
FASTLANE_PASSWORD="your_password"
SLACK_URL="your_slack_webhook"

# 使用
fastlane beta --env production
```

## 常见问题

### Q1: fastlane 命令未找到？

**A**: 
```bash
# 重新加载配置
source ~/.zshrc  # 或 ~/.bashrc

# 检查 PATH
echo $PATH

# 使用完整路径
/path/to/fastlane --version
```

### Q2: 权限问题？

**A**: 
```bash
# 使用 --user-install 安装到用户目录
gem install fastlane --user-install

# 或使用 sudo（不推荐）
sudo gem install fastlane
```

### Q3: 如何更新 fastlane？

**A**: 
```bash
# Homebrew
brew upgrade fastlane

# RubyGems
gem update fastlane

# Bundler
bundle update fastlane
```

### Q4: iOS 证书管理？

**A**: 
使用 fastlane match：
```bash
fastlane match init
fastlane match development
fastlane match appstore
```

### Q5: 如何在 CI/CD 中使用？

**A**: 
```yaml
# GitHub Actions 示例
- name: Install fastlane
  run: gem install fastlane

- name: Run tests
  run: fastlane test

- name: Deploy to TestFlight
  run: fastlane beta
  env:
    FASTLANE_USER: ${{ secrets.FASTLANE_USER }}
    FASTLANE_PASSWORD: ${{ secrets.FASTLANE_PASSWORD }}
```

## 系统要求

### macOS
- macOS 10.15 或更高版本
- Xcode（iOS 开发）
- Ruby 2.5 或更高版本

### Linux
- Ruby 2.5 或更高版本
- Android SDK（Android 开发）

## 最佳实践

1. **使用 Bundler**
   - 项目级依赖管理
   - 版本锁定
   - 团队协作一致性

2. **环境变量管理**
   - 不要提交敏感信息
   - 使用 .env 文件
   - 配置 .gitignore

3. **Lane 组织**
   - 单一职责原则
   - 可复用的 lane
   - 清晰的命名

4. **错误处理**
   - 使用 error 块
   - 通知机制
   - 失败回滚

5. **文档维护**
   - 更新 README
   - 注释 lane 用途
   - 记录配置变更

## 相关资源

- [Fastlane 官方文档](https://docs.fastlane.tools)
- [Fastlane GitHub](https://github.com/fastlane/fastlane)
- [插件列表](https://docs.fastlane.tools/plugins/available-plugins/)
- [Actions 文档](https://docs.fastlane.tools/actions/)

## 故障排除

如遇问题，请检查：
1. Ruby 版本是否满足要求
2. Xcode/Android SDK 是否正确安装
3. 证书和描述文件是否有效
4. 网络连接是否正常
5. 权限配置是否正确

## 社区支持

- [Fastlane Forum](https://github.com/fastlane/fastlane/discussions)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/fastlane)
- [Slack Community](https://fastlane-slackin.herokuapp.com/)

