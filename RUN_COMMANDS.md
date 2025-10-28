# 🚀 ReDisk 运行命令快速参考

## 基础运行命令

### 1. 标准运行（推荐，可查看调试输出）
```bash
cd /Volumes/tea/Document/GitHub/ReDisk
flutter run -d macos
```

**优点**:
- ✅ 可以看到所有调试输出（print 语句）
- ✅ 支持热重载（按 `r`）
- ✅ 可以实时查看错误信息
- ✅ 查看目录检测过程

**调试输出示例**:
```
🏠 Home directory: /Users/username
🔍 Checking: /Users/username/.gradle
✅ Found: .gradle
📊 Size of .gradle: 2147483648 bytes
📋 Total directories found: 6
```

---

### 2. 使用快速脚本
```bash
cd /Volumes/tea/Document/GitHub/ReDisk
./run.sh
```

---

### 3. Release 模式（更快）
```bash
cd /Volumes/tea/Document/GitHub/ReDisk
flutter run -d macos --release
```

---

### 4. 直接打开已构建的应用
```bash
open /Volumes/tea/Document/GitHub/ReDisk/build/macos/Build/Products/Debug/ReDisk.app
```

**注意**: 这种方式看不到调试输出

---

## 查看调试信息

### 方法 1: 使用 flutter run（最简单）
```bash
cd /Volumes/tea/Document/GitHub/ReDisk
flutter run -d macos
```

然后查看终端输出，你会看到：
- 🏠 Home directory 路径
- 🔍 正在检查的每个目录
- ✅ 找到的目录
- ❌ 未找到的目录
- 📊 目录大小
- 📋 总共找到多少目录

### 方法 2: 查看系统日志
```bash
# 打开应用后，在另一个终端运行：
log stream --predicate 'process == "ReDisk"' --level debug
```

---

## 常用开发命令

### 构建应用
```bash
# Debug 版本
flutter build macos --debug

# Release 版本（推荐）
flutter build macos --release
```

### 清理项目
```bash
flutter clean
```

### 重新获取依赖
```bash
flutter pub get
```

### 完全清理并重建
```bash
flutter clean
rm -rf build
flutter pub get
flutter run -d macos
```

---

## 热重载

应用运行时，在终端按：
- `r` - 热重载（保持状态）
- `R` - 完全重启
- `h` - 显示帮助
- `q` - 退出应用

---

## 排查目录不显示问题

### 步骤 1: 使用 flutter run 查看调试输出
```bash
cd /Volumes/tea/Document/GitHub/ReDisk
flutter run -d macos
```

### 步骤 2: 查看终端输出
检查是否看到：
```
🔄 Loading directories...
🏠 Home directory: /Users/your-username
🔍 Checking: /Users/your-username/.gradle
```

### 步骤 3: 如果看到"❌ Not found"
说明这些目录在你的系统中不存在。这是正常的！

### 步骤 4: 如果看到权限错误
```bash
# 在应用中操作：
1. 点击右上角的刷新按钮 🔄
2. 或者重启应用
3. 检查 macOS 系统设置 > 隐私与安全性 > 文件和文件夹
```

### 步骤 5: 手动测试目录访问
```bash
# 检查目录是否存在
ls -la ~ | grep -E "^\.|^Library"

# 检查具体目录
ls -la ~/.gradle
ls -la ~/.m2
ls -la ~/.npm
ls -la ~/Library/Caches/Homebrew
```

---

## 应用界面说明

当应用运行后，你应该看到：

### 如果检测到目录
- ✅ 左侧面板显示找到的目录列表
- ✅ 每个目录显示名称、路径、大小
- ✅ 符号链接会特别标注

### 如果没有检测到目录
- ℹ️ 显示 "No directories found"
- ℹ️ 显示可能的原因：
  - 这些目录不存在
  - 文件访问权限未授予
  - 需要在系统设置中允许访问

### 顶部工具栏
- 🔄 **刷新按钮** - 重新扫描目录
- 📁 **目标磁盘选择器** - 选择迁移目标

---

## 测试目录是否存在

```bash
cd /Volumes/tea/Document/GitHub/ReDisk
chmod +x test_permissions.sh
./test_permissions.sh
```

输出示例：
```
Testing file access permissions...
==================================

HOME directory: /Users/bochengchen

Testing directory access:
✅ Can access .gradle (Size: 2.1G)
✅ Can access .m2 (Size: 1.5G)
✅ Can access .npm (Size: 500M)
❌ Library/Caches/CocoaPods does not exist
✅ Can access Library/Caches/Homebrew (Size: 3.2G)
✅ Can access Library/Android/sdk (Size: 15G)
✅ Can access .pub-cache (Size: 800M)
❌ .cargo does not exist
❌ .rustup does not exist

==================================
Test complete!
```

---

## 常见情况

### 情况 1: 系统中没有这些目录
**正常！** 这些目录只有在你使用相应工具后才会创建：
- `.gradle` - 需要构建过 Android/Java 项目
- `.m2` - 需要使用过 Maven
- `.npm` - 需要使用过 npm
- 等等

**解决方案**: 这不是问题！应用会显示提示信息。

### 情况 2: 有目录但不显示
**可能原因**: 权限问题

**解决方案**:
1. 点击应用中的刷新按钮 🔄
2. 查看终端调试输出
3. 检查系统设置 > 隐私与安全性

### 情况 3: 应用显示空白
**解决方案**:
```bash
# 查看调试输出
flutter run -d macos

# 查找错误信息
```

---

## 快速命令备忘录

```bash
# 运行（看调试输出）
flutter run -d macos

# 构建
flutter build macos --release

# 清理
flutter clean

# 打开应用
open build/macos/Build/Products/Debug/ReDisk.app

# 查看日志
log stream --predicate 'process == "ReDisk"'

# 测试权限
./test_permissions.sh
```

---

## 💡 推荐工作流

1. **首次运行**:
   ```bash
   cd /Volumes/tea/Document/GitHub/ReDisk
   flutter run -d macos
   ```
   
2. **查看终端输出** 确认检测到了哪些目录

3. **在应用中操作**:
   - 如果看到目录列表 ✅ - 可以开始使用
   - 如果没看到 ❌ - 查看终端的调试信息

4. **需要更新代码时**:
   - 修改代码
   - 在运行的应用终端按 `r` 热重载

5. **构建最终版本**:
   ```bash
   flutter build macos --release
   cp -r build/macos/Build/Products/Release/ReDisk.app /Applications/
   ```

---

**记住**: 使用 `flutter run -d macos` 运行可以看到所有调试信息！ 🎯

