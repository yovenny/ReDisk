# 🚀 ReDisk 快速开始

## ⚠️ 前置要求

在开始之前，请确保已安装：
- ✅ **Xcode** (必需) - [安装指南](SETUP_XCODE.md)
- ✅ **Flutter 3.0+**
- ✅ **CocoaPods** (推荐)

如果 Xcode 未安装，请先查看 [SETUP_XCODE.md](SETUP_XCODE.md)

---

## 三步快速运行

### 1️⃣ 安装依赖
```bash
cd /Volumes/tea/Document/GitHub/ReDisk
flutter pub get
```

### 2️⃣ 运行应用
```bash
# 使用快速启动脚本
./run.sh

# 或者直接使用 Flutter 命令
flutter run -d macos
```

### 3️⃣ 开始使用
1. 选择目标磁盘 📁
2. 勾选要迁移的目录 ✅
3. 点击 "Start Migration" 🚀
4. 等待完成 ⏳
5. 完成！🎉

---

## 📋 项目结构

```
ReDisk/
├── lib/                          # 源代码
│   ├── main.dart                 # 应用入口
│   ├── models/                   # 数据模型
│   ├── screens/                  # 界面
│   ├── services/                 # 业务逻辑
│   └── widgets/                  # UI 组件
├── macos/                        # macOS 平台配置
├── pubspec.yaml                  # 依赖配置
├── README.md                     # 项目说明
├── USAGE_GUIDE.md                # 详细使用指南
└── run.sh                        # 快速启动脚本
```

---

## 🛠 开发命令

| 命令 | 说明 |
|------|------|
| `./run.sh` | 快速启动应用 |
| `flutter run -d macos` | 运行应用（调试模式） |
| `flutter run -d macos --release` | 运行应用（发布模式） |
| `flutter build macos` | 构建独立应用 |
| `flutter pub get` | 安装依赖 |
| `flutter clean` | 清理构建缓存 |
| `flutter doctor` | 检查开发环境 |

---

## ⚙️ 核心功能

✅ **智能目录检测** - 自动发现常见开发缓存目录  
✅ **多选支持** - 一次性迁移多个目录  
✅ **实时进度** - 每个目录和总体进度显示  
✅ **自动符号链接** - 保持应用兼容性  
✅ **安全操作** - 验证每一步操作  
✅ **现代 UI** - Material Design 3 设计  

---

## 🎯 支持的目录（自动检测）

- `.gradle` - Gradle 缓存
- `.m2` - Maven 仓库
- `.npm` - Node.js 包
- `Library/Caches/CocoaPods` - iOS 依赖
- `Library/Caches/Homebrew` - Homebrew 包
- `Library/Android/sdk` - Android SDK
- `.pub-cache` - Dart/Flutter 包
- `.cargo` - Rust 包
- `.rustup` - Rust 工具链

---

## ⚠️ 重要提示

> **外置硬盘必须始终连接**  
> 迁移后，相关应用需要外置硬盘挂载才能正常工作

> **备份数据**  
> 迁移前请确保重要数据已备份

> **符号链接 vs Alias**  
> 本应用使用符号链接（Symlink），适用于所有命令行工具  
> 不要使用 Finder 的"制作替身"功能

---

## 📖 获取更多帮助

- **详细使用指南**: 查看 `USAGE_GUIDE.md`
- **项目说明**: 查看 `README.md`
- **问题反馈**: 在 GitHub 提交 Issue

---

**让我们开始释放你的 SSD 空间！** 💪

