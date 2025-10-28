# ReDisk 使用指南

## 🚀 快速开始

### 1. 安装依赖

首次运行前，需要安装 Flutter 依赖：

```bash
cd /Volumes/tea/Document/GitHub/ReDisk
flutter pub get
```

### 2. 运行应用

开发模式运行：

```bash
flutter run -d macos
```

或者使用 release 模式获得更好的性能：

```bash
flutter run -d macos --release
```

### 3. 构建独立应用

构建可分发的 macOS 应用：

```bash
flutter build macos --release
```

构建完成后，应用位于：
```
build/macos/Build/Products/Release/ReDisk.app
```

## 📖 使用步骤

### 步骤 1: 选择目标磁盘

1. 点击右上角的文件夹图标 📁
2. 选择外置硬盘或其他目标位置（例如 `/Volumes/tea`）

### 步骤 2: 选择要迁移的目录

- 左侧面板显示在用户目录下找到的所有支持的开发缓存目录
- 点击复选框选择要迁移的目录
- 已选择的目录会显示在右侧面板
- 右侧面板显示总大小

### 步骤 3: 开始迁移

1. 点击底部的 "Start Migration" 按钮
2. 确认迁移对话框中的信息
3. 查看迁移进度：
   - 每个目录的单独进度条
   - 总体进度显示
   - 状态指示（移动中、创建链接、完成、失败）

### 步骤 4: 完成

- 所有目录迁移完成后，点击 "Close" 关闭进度对话框
- 原始位置现在是指向外置硬盘的符号链接
- 应用程序会像之前一样正常工作

## 🎯 支持的目录

ReDisk 自动检测以下常见开发目录：

| 目录 | 用途 | 典型大小 |
|------|------|---------|
| `.gradle` | Gradle 构建缓存 | 2-10 GB |
| `.m2` | Maven 仓库 | 1-5 GB |
| `.npm` | Node.js 包缓存 | 0.5-3 GB |
| `Library/Caches/CocoaPods` | iOS 依赖缓存 | 0.5-2 GB |
| `Library/Caches/Homebrew` | Homebrew 包 | 1-5 GB |
| `Library/Android/sdk` | Android SDK | 5-20 GB |
| `.pub-cache` | Dart/Flutter 包 | 0.5-2 GB |
| `.cargo` | Rust 包管理器 | 1-10 GB |
| `.rustup` | Rust 工具链 | 1-5 GB |

## ⚙️ 工作原理

ReDisk 执行以下操作：

1. **停止相关进程**
   - 自动停止可能正在使用目录的进程（如 Gradle daemon）

2. **移动目录**
   - 使用高效的 `mv` 命令将整个目录移到外置硬盘
   - 显示实时进度

3. **创建符号链接**
   - 在原始位置创建符号链接（symlink）
   - 应用程序会透明地访问外置硬盘上的文件

4. **验证**
   - 确认符号链接正确创建
   - 验证指向正确的目标位置

## ⚠️ 重要提示

### 必须理解的概念

- **符号链接 vs Alias**：
  - ✅ 符号链接（Symlink）：命令行和所有程序都支持
  - ❌ macOS 替身（Alias）：只在 Finder 中有效，不适用于开发工具

- **外置硬盘依赖**：
  - 迁移后，外置硬盘**必须始终挂载**才能使用这些目录
  - 硬盘断开后，相关应用（如 Gradle、npm）将无法工作
  - 重新连接硬盘后会自动恢复正常

### 安全建议

1. **备份数据**
   - 迁移前请确保重要数据已备份
   - 虽然迁移过程安全，但始终建议备份

2. **测试小目录**
   - 首次使用时，建议先迁移一个较小的目录进行测试

3. **保持硬盘连接**
   - 建议将外置硬盘设置为开机自动挂载
   - 系统偏好设置 > 用户与群组 > 登录项

## 🔄 恢复目录

如果需要将目录移回本地磁盘：

### 方法 1: 手动恢复

```bash
# 1. 停止相关进程
pkill -f gradle  # 如果是 gradle

# 2. 删除符号链接
rm ~/.gradle

# 3. 移回本地
mv /Volumes/tea/.gradle ~/.gradle

# 4. 验证
ls -la ~/.gradle
```

### 方法 2: 使用脚本

创建恢复脚本 `restore.sh`：

```bash
#!/bin/bash

SOURCE_DIR="$HOME/.gradle"
TARGET_DIR="/Volumes/tea/.gradle"

# 删除符号链接
if [ -L "$SOURCE_DIR" ]; then
    rm "$SOURCE_DIR"
fi

# 移回
if [ -d "$TARGET_DIR" ]; then
    mv "$TARGET_DIR" "$SOURCE_DIR"
    echo "✅ Restored: $SOURCE_DIR"
else
    echo "❌ Target not found: $TARGET_DIR"
fi
```

## 🐛 故障排除

### 问题 1: 无法找到目录

**症状**：左侧面板显示 "No directories found"

**解决方案**：
- 这些目录可能还未创建
- 安装相关工具后会自动创建（如安装 Gradle、npm 等）

### 问题 2: 迁移失败

**症状**：进度对话框显示错误

**可能原因**：
1. 目标磁盘空间不足
2. 文件权限问题
3. 目录正在被使用

**解决方案**：
1. 检查目标磁盘空间
2. 确保有读写权限
3. 手动停止相关进程：
   ```bash
   pkill -f gradle
   pkill -f node
   ```

### 问题 3: 符号链接损坏

**症状**：应用报告找不到目录

**解决方案**：
```bash
# 检查符号链接
file ~/.gradle

# 如果是 "broken symbolic link"
# 重新创建：
rm ~/.gradle
ln -s /Volumes/tea/.gradle ~/.gradle
```

### 问题 4: 外置硬盘断开

**症状**：构建失败，找不到依赖

**解决方案**：
1. 重新连接外置硬盘
2. 检查挂载点是否相同
3. 如果挂载点变化，需要重新创建符号链接

## 💡 最佳实践

1. **选择合适的目录**
   - 优先迁移最大的缓存目录
   - 保留小型配置文件在本地

2. **定期清理**
   - 即使在外置硬盘，也要定期清理不需要的缓存
   - Gradle: `./gradlew clean`
   - npm: `npm cache clean --force`

3. **硬盘管理**
   - 使用可靠的外置硬盘
   - 定期备份重要数据
   - 监控硬盘健康状态

4. **性能考虑**
   - USB 3.0+ 或 Thunderbolt 硬盘性能更好
   - SSD 外置硬盘比 HDD 快得多

## 🔗 相关资源

- [Flutter 官方文档](https://flutter.dev/docs)
- [macOS 符号链接说明](https://ss64.com/osx/ln.html)
- [Gradle 用户手册](https://docs.gradle.org/)

## 📧 获取帮助

如遇到问题：
1. 查看本指南的故障排除部分
2. 在 GitHub 提交 Issue
3. 检查 README.md 了解更多信息

---

**祝你使用愉快！释放你的 SSD 空间！** 🎉


