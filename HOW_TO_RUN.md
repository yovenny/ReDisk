# 🚀 如何运行 ReDisk

## ✅ 当前状态

- ✅ **Xcode 已安装**: Xcode 26.0.1
- ✅ **Flutter 环境正常**: 3.32.8
- ✅ **项目代码完整**: 100% 完成
- ⚠️ **CocoaPods 需要更新**: 可选，旧版本也能工作

---

## 🎯 快速运行（推荐）

### 方法 1: 使用快速脚本

```bash
cd /Volumes/tea/Document/GitHub/ReDisk
./run.sh
```

### 方法 2: 直接使用 Flutter 命令

```bash
cd /Volumes/tea/Document/GitHub/ReDisk
flutter run -d macos
```

---

## 📱 应用启动后

应用窗口应该会自动打开，显示：

```
╔══════════════════════════════════════════════════════╗
║  ReDisk - Directory Migration Tool                   ║
║                                                       ║
║  左侧: 可用目录列表（多选）                           ║
║  右侧: 已选目录和总大小                               ║
║  顶部: 选择目标磁盘                                   ║
║  底部: 开始迁移按钮                                   ║
╚══════════════════════════════════════════════════════╝
```

**窗口尺寸**: 1000x700
**最小尺寸**: 800x600

---

## 🔧 首次运行可能需要

首次运行时，Flutter 会：
1. 📦 下载和安装 CocoaPods 依赖（约 1-3 分钟）
2. 🏗️ 构建 macOS 应用（约 30秒-2分钟）
3. 🚀 启动应用

**请耐心等待，这是正常的！**

---

## 📊 运行过程中你会看到

```bash
Launching lib/main.dart on macOS in debug mode...
Building macOS application...
Running pod install...                                    # CocoaPods 安装
Running Xcode build...                                    # Xcode 构建
✓ Built build/macos/Build/Products/Debug/ReDisk.app
```

最后会显示：
```
✓ Built build/macos/Build/Products/Debug/ReDisk.app (xx.xs)
```

然后应用窗口就会打开！

---

## ⚠️ 如果遇到 CocoaPods 超时

由于网络原因，`pod install` 可能会超时。解决方法：

### 方法 1: 跳过 pod install，直接构建

```bash
# 清理项目
flutter clean

# 直接运行（Flutter 会自动处理）
flutter run -d macos
```

### 方法 2: 手动运行 pod install（多试几次）

```bash
cd /Volumes/tea/Document/GitHub/ReDisk/macos
pod install --repo-update
cd ..
flutter run -d macos
```

### 方法 3: 配置 CocoaPods 镜像（中国用户推荐）

```bash
# 添加镜像源
cd ~/.cocoapods/repos
pod repo remove trunk
pod repo add trunk https://mirrors.tuna.tsinghua.edu.cn/git/CocoaPods/Specs.git
pod repo update

# 返回项目目录
cd /Volumes/tea/Document/GitHub/ReDisk
flutter run -d macos
```

---

## 🎮 使用应用

### 步骤 1: 选择目标磁盘
点击右上角的文件夹图标 📁，选择外置硬盘位置

### 步骤 2: 选择要迁移的目录
在左侧面板勾选要迁移的目录（支持多选）

### 步骤 3: 确认并开始
点击底部的 "Start Migration" 按钮

### 步骤 4: 查看进度
- 每个目录的单独进度条
- 总体进度显示
- 实时状态更新

### 步骤 5: 完成
所有目录迁移完成后，点击 "Close" 关闭进度对话框

---

## 🐛 常见问题

### Q: 应用窗口没有出现？

**检查步骤**:
1. 查看终端是否有错误信息
2. 等待构建完成（首次运行需要时间）
3. 检查 macOS 系统偏好设置 > 隐私 > 辅助功能

### Q: 构建失败？

**解决方案**:
```bash
# 1. 清理项目
flutter clean
rm -rf macos/Pods
rm macos/Podfile.lock

# 2. 重新获取依赖
flutter pub get

# 3. 再次运行
flutter run -d macos
```

### Q: CocoaPods 报错？

**跳过它**:
```bash
flutter run -d macos --no-pub
```

### Q: 权限问题？

如果应用无法访问文件，检查：
- 系统偏好设置 > 安全性与隐私 > 文件和文件夹
- 允许 ReDisk 访问文件和文件夹

---

## 🔥 热重载和调试

应用运行后，在终端中：
- 按 `r` - 热重载
- 按 `R` - 完全重启
- 按 `h` - 显示帮助
- 按 `q` - 退出应用

---

## 🏗️ 构建 Release 版本

如果想要独立的应用包：

```bash
flutter build macos --release
```

应用位置：
```
build/macos/Build/Products/Release/ReDisk.app
```

可以复制到 Applications 文件夹：
```bash
cp -r build/macos/Build/Products/Release/ReDisk.app /Applications/
```

---

## 📊 性能提示

- **Debug 模式**: 开发时使用，包含调试信息
- **Release 模式**: 更快、更小、适合日常使用

```bash
# Debug 模式（默认）
flutter run -d macos

# Release 模式
flutter run -d macos --release
```

---

## 🎉 成功运行的标志

当你看到应用窗口时，应该显示：
- ✅ 标题栏: "ReDisk - Directory Migration Tool"
- ✅ 左侧面板: 检测到的目录列表
- ✅ 右侧面板: "No directories selected"
- ✅ 顶部: "Select Target Disk"
- ✅ 底部: "0 director(ies) selected" 和禁用的按钮

---

## 💡 开发提示

应用正在运行时，你可以：
- 修改代码后按 `r` 热重载查看更改
- 使用 VS Code 或其他 IDE 的调试功能
- 查看终端输出了解应用行为

---

**准备好释放你的 SSD 空间了吗？** 🚀

开始使用：
```bash
cd /Volumes/tea/Document/GitHub/ReDisk
./run.sh
```

