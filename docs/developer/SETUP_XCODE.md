# 🔧 Xcode 安装指南

## 问题描述

构建 ReDisk 时出现错误：
```
xcrun: error: unable to find utility "xcodebuild", not a developer tool or in PATH
```

这是因为 **Xcode 未正确安装**。构建 macOS 应用需要完整的 Xcode 和命令行工具。

---

## 解决方案

### 方法 1: 从 App Store 安装 Xcode（推荐）

1. **打开 App Store**
   - 搜索 "Xcode"
   - 点击 "获取" 或 "下载"（约 12-15 GB）
   - 等待下载和安装完成

2. **首次运行 Xcode**
   ```bash
   open /Applications/Xcode.app
   ```
   - 同意许可协议
   - 等待组件安装完成

3. **配置命令行工具**
   ```bash
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   ```
   - 输入密码确认

4. **验证安装**
   ```bash
   xcodebuild -version
   ```
   - 应该显示 Xcode 版本信息

---

### 方法 2: 仅安装命令行工具（轻量级，但功能受限）

如果你不需要完整的 Xcode IDE，可以只安装命令行工具：

```bash
xcode-select --install
```

⚠️ **注意**：这种方法可能无法构建 macOS 应用，仅适合基本开发。

---

## 安装后检查

运行以下命令检查环境：

```bash
flutter doctor -v
```

应该看到：
```
✓ Xcode - develop for iOS and macOS (Xcode 15.x)
    • Xcode at /Applications/Xcode.app/Contents/Developer
    • Build 15Xxx
    • CocoaPods version x.x.x
```

---

## 更新 CocoaPods（可选但推荐）

Flutter doctor 提示 CocoaPods 版本过旧，建议更新：

```bash
sudo gem install cocoapods
```

验证版本：
```bash
pod --version
```

---

## 继续构建 ReDisk

安装完 Xcode 后，回到项目目录运行：

```bash
cd /Volumes/tea/Document/GitHub/ReDisk

# 清理之前的构建
flutter clean

# 重新获取依赖
flutter pub get

# 安装 CocoaPods 依赖
cd macos
pod install
cd ..

# 运行应用
flutter run -d macos
```

或使用快速脚本：
```bash
./run.sh
```

---

## 常见问题

### Q: Xcode 下载太慢怎么办？

可以从 Apple Developer 网站下载：
1. 访问 https://developer.apple.com/download/
2. 登录 Apple ID
3. 下载最新的 Xcode
4. 拖到 Applications 文件夹

### Q: 磁盘空间不足怎么办？

Xcode 完整安装需要约 40GB 空间：
- Xcode.app: ~15GB
- 模拟器和工具: ~25GB

如果空间不足：
1. 删除旧的 Xcode 版本
2. 清理系统缓存
3. 使用外置硬盘（不推荐，性能较差）

### Q: 命令行工具版本不匹配？

```bash
# 查看当前版本
xcode-select -p

# 切换到正确版本
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer

# 重置
sudo xcode-select --reset
```

---

## 时间估计

- **App Store 下载**: 30分钟 - 2小时（取决于网速）
- **首次安装**: 10-20分钟
- **配置和验证**: 5分钟
- **总计**: 约 1-3 小时

---

## 完成后

Xcode 安装配置完成后，ReDisk 就可以正常构建和运行了！🎉

返回 [README.md](README.md) 继续使用项目。


