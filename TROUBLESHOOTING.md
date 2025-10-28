# 🔧 故障排除指南

## 常见问题和解决方案

---

## 问题 1: FlutterInputs.xcfilelist 错误

### 错误信息
```
Unable to load contents of file list: '.../macos/Flutter/ephemeral/FlutterInputs.xcfilelist'
```

### 原因
Flutter 的临时构建文件损坏或缺失

### 解决方案 ✅
```bash
cd /Volumes/tea/Document/GitHub/ReDisk

# 1. 清理项目
flutter clean

# 2. 重新获取依赖
flutter pub get

# 3. 运行应用
flutter run -d macos
```

---

## 问题 2: Xcode 未安装

### 错误信息
```
xcrun: error: unable to find utility "xcodebuild"
```

### 解决方案 ✅
查看详细指南: [SETUP_XCODE.md](SETUP_XCODE.md)

简要步骤：
```bash
# 1. 从 App Store 安装 Xcode
# 2. 配置命令行工具
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
```

---

## 问题 3: CocoaPods 超时

### 错误信息
```
CDN: trunk URL couldn't be downloaded: Response: Timeout was reached
```

### 解决方案 ✅

**方法 1: 直接运行（推荐）**
```bash
flutter run -d macos
# Flutter 会自动处理依赖
```

**方法 2: 配置镜像源（中国用户）**
```bash
cd ~/.cocoapods/repos
pod repo remove trunk
pod repo add trunk https://mirrors.tuna.tsinghua.edu.cn/git/CocoaPods/Specs.git
```

**方法 3: 多试几次**
```bash
cd macos
pod install --repo-update
```

---

## 问题 4: 构建缓存问题

### 症状
构建失败或行为异常

### 解决方案 ✅
```bash
# 完全清理
flutter clean
rm -rf macos/Pods
rm macos/Podfile.lock
rm -rf ~/Library/Developer/Xcode/DerivedData/*

# 重新构建
flutter pub get
flutter run -d macos
```

---

## 问题 5: file_picker 警告

### 警告信息
```
Package file_picker:macos references file_picker:macos as the default plugin...
```

### 说明
**这不是错误！** ✅
- 可以完全忽略
- 不影响应用功能
- 这是包本身的已知问题

---

## 问题 6: 权限问题

### 症状
应用无法访问文件或目录

### 解决方案 ✅

**macOS 13+**:
1. 系统偏好设置 > 隐私与安全性
2. 文件和文件夹
3. 允许 ReDisk 访问

**或者在应用中**:
- 首次选择文件夹时会自动请求权限
- 点击"允许"即可

---

## 问题 7: AppDelegate 迁移警告

### 警告信息
```
macos/Runner/AppDelegate.swift has been modified and cannot be automatically migrated.
```

### 解决方案 ✅
已在 AppDelegate.swift 中添加推荐的函数：
```swift
override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
  return true
}
```

---

## 问题 8: 应用窗口没有出现

### 检查步骤

1. **查看终端是否有错误**
   ```bash
   # 查看完整输出
   flutter run -d macos --verbose
   ```

2. **检查进程**
   ```bash
   ps aux | grep ReDisk
   ```

3. **查看构建输出**
   应该看到:
   ```
   ✓ Built build/macos/Build/Products/Debug/ReDisk.app
   ```

---

## 问题 9: 构建速度慢

### 原因
首次构建需要下载和编译依赖

### 优化方案

**使用 Release 模式（更快）**
```bash
flutter run -d macos --release
```

**预热构建缓存**
```bash
flutter build macos --release
```

**清理旧缓存**
```bash
rm -rf ~/Library/Developer/Xcode/DerivedData/*
```

---

## 问题 10: 运行时错误

### 常见错误和解决

**错误: Cannot find Chrome**
- 忽略，ReDisk 不需要 Chrome

**错误: CocoaPods out of date**
- 可选更新: `sudo gem install cocoapods`
- 或者忽略，旧版本也能工作

**错误: License not accepted**
```bash
sudo xcodebuild -license accept
```

---

## 🔍 诊断工具

### 检查 Flutter 环境
```bash
flutter doctor -v
```

### 检查项目依赖
```bash
flutter pub get
```

### 检查 Xcode
```bash
xcodebuild -version
xcode-select -p
```

### 检查 CocoaPods
```bash
pod --version
```

---

## 🆘 完整重置流程

如果所有方法都不行，尝试完全重置：

```bash
cd /Volumes/tea/Document/GitHub/ReDisk

# 1. 清理所有缓存
flutter clean
rm -rf macos/Pods
rm -rf macos/Podfile.lock
rm -rf .dart_tool
rm -rf build
rm -rf ~/Library/Developer/Xcode/DerivedData/*

# 2. 重新创建 macOS 平台（保留自定义配置）
cp -r macos macos.backup
flutter create --platforms=macos .
cp macos.backup/Runner/AppDelegate.swift macos/Runner/
cp macos.backup/Runner/Info.plist macos/Runner/
cp macos.backup/Runner/DebugProfile.entitlements macos/Runner/
cp macos.backup/Runner/Release.entitlements macos/Runner/

# 3. 重新获取依赖
flutter pub get

# 4. 运行
flutter run -d macos
```

---

## 📊 性能优化

### Debug vs Release

| 模式 | 启动时间 | 性能 | 热重载 | 用途 |
|------|---------|------|--------|------|
| Debug | 慢 | 一般 | ✅ | 开发 |
| Release | 快 | 优秀 | ❌ | 发布 |

### 推荐使用

**开发时**:
```bash
flutter run -d macos
```

**测试性能时**:
```bash
flutter run -d macos --release
```

**构建应用**:
```bash
flutter build macos --release
```

---

## 🐛 报告 Bug

如果问题仍然存在，请提供：

1. **错误信息** (完整的终端输出)
2. **环境信息** (`flutter doctor -v`)
3. **操作步骤** (如何触发错误)
4. **系统信息** (macOS 版本、Xcode 版本)

---

## 📚 相关文档

- [README.md](README.md) - 项目说明
- [SETUP_XCODE.md](SETUP_XCODE.md) - Xcode 安装
- [HOW_TO_RUN.md](HOW_TO_RUN.md) - 运行指南
- [USAGE_GUIDE.md](USAGE_GUIDE.md) - 使用指南

---

**大多数问题可以通过 `flutter clean` + `flutter pub get` + `flutter run` 解决！** 🎉

