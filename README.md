# ReDisk - Directory Migration Tool

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.0+-blue.svg" alt="Flutter">
  <img src="https://img.shields.io/badge/Platform-macOS-lightgrey.svg" alt="macOS">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
</p>

A modern macOS application for migrating directories to external disks with automatic symbolic link management.

## 📋 Features

- **🎯 User-Friendly Interface**: Beautiful Material Design 3 UI
- **📁 Smart Directory Detection**: Automatically finds common development cache directories
- **✅ Multi-Selection**: Select multiple directories to migrate at once
- **📊 Progress Tracking**: Real-time progress for each directory and overall migration
- **🔗 Automatic Symlinks**: Creates symbolic links to maintain compatibility
- **💾 Space Saving**: Free up valuable SSD space by moving large cache directories
- **⚡ Fast Operation**: Efficient file operations using native macOS commands

## 🎯 Supported Directories

The app automatically detects and supports migration of:

- `.gradle` - Gradle build cache
- `.m2` - Maven repository
- `.npm` - Node.js package cache
- `Library/Caches/CocoaPods` - iOS dependency cache
- `Library/Caches/Homebrew` - Homebrew package cache
- `Library/Android/sdk` - Android SDK
- `.pub-cache` - Dart/Flutter package cache
- `.cargo` - Rust package manager
- `.rustup` - Rust toolchain

## 🚀 Getting Started

### 📦 Download (Recommended)

**Latest Release**: [ReDisk v1.0.0](https://github.com/yovenny/ReDisk/releases/latest)

1. **Download** `ReDisk-v1.0.0-macOS.zip` (49 MB)
2. **Extract** the zip file
3. **Move** `ReDisk.app` to Applications folder
4. **Launch** ReDisk from Applications or Spotlight

### 🔧 Build from Source

#### Prerequisites

- **macOS 13.0 or later**
- **Flutter 3.0 or later**
- **Xcode** (完整安装) - [安装指南](docs/developer/SETUP_XCODE.md)
- **CocoaPods** (推荐)
- **External disk or separate volume** (for migration target)

#### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/ReDisk.git
cd ReDisk
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run -d macos
```

#### Building for Release

```bash
flutter build macos --release
```

The app will be available in `build/macos/Build/Products/Release/ReDisk.app`

## 💡 How It Works

ReDisk follows a safe three-step process:

1. **Move**: Copies your selected directories to the external disk
2. **Link**: Creates symbolic links at the original locations
3. **Verify**: Ensures everything works correctly

This approach ensures:
- ✅ Applications continue to work without configuration changes
- ✅ Data is safely stored on your external disk
- ✅ Your system disk space is freed up
- ✅ Easy restoration if needed

## 📖 Usage

1. **Launch ReDisk**
2. **Select Target Disk**: Click the folder icon in the top-right to choose where to migrate directories
3. **Choose Directories**: Check the directories you want to migrate from the left panel
4. **Review Selection**: Selected directories appear in the right panel with size information
5. **Start Migration**: Click "Start Migration" and confirm
6. **Monitor Progress**: Watch real-time progress for each directory
7. **Done!** Your directories are now on the external disk with symlinks in place

## ⚠️ Important Notes

- **Backup First**: Always backup important data before migrating
- **External Disk Required**: The target disk must be mounted for applications to work
- **Process Termination**: The app will attempt to stop related processes (e.g., Gradle daemon)
- **Symbolic Links Only**: This app creates symlinks, NOT macOS aliases (which don't work with CLI tools)

## 🔄 Restoring Directories

If you need to move directories back to their original location:

1. Stop related processes
2. Delete the symbolic link: `rm ~/.gradle`
3. Move back: `mv /Volumes/YourDisk/.gradle ~/.gradle`

Or use the command line script provided in the reference guide.

## 🛠 Technical Details

### Architecture

- **Frontend**: Flutter with Material Design 3
- **File Operations**: Native macOS commands via `process_run`
- **State Management**: Built-in Flutter state management
- **Permissions**: Sandboxed with necessary file access entitlements

### Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── directory_item.dart      # Data models
├── screens/
│   └── home_screen.dart         # Main screen
├── services/
│   └── file_service.dart        # File operations
└── widgets/
    ├── directory_list_panel.dart
    ├── selected_directories_panel.dart
    └── progress_dialog.dart
```

## 📚 Documentation

**[📖 Documentation Index](docs/README.md)** - Complete documentation overview

### 👥 User Documentation
- [Quick Start Guide](docs/user/QUICK_START.md) - Get up and running quickly
- [Usage Guide](docs/user/USAGE_GUIDE.md) - Detailed usage instructions
- [Troubleshooting](docs/user/TROUBLESHOOTING.md) - Common issues and solutions

### 👨‍💻 Developer Documentation
- [Project Checklist](docs/developer/PROJECT_CHECKLIST.md) - Development checklist
- [Current Status](docs/developer/CURRENT_STATUS.md) - Project status and progress
- [New Features](docs/developer/NEW_FEATURES.md) - Recently implemented features
- [Release Checklist](docs/developer/RELEASE_CHECKLIST.md) - Release process checklist
- [Run Commands](docs/developer/RUN_COMMANDS.md) - Development commands reference

### 📦 Release Documentation
- [Release Notes](docs/releases/RELEASE_NOTES.md) - Detailed release information
- [Package Info](docs/releases/PACKAGE_INFO.md) - Technical package details

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- Inspired by the need to manage development cache directories on limited SSD space
- Based on common practices in the macOS development community
- UI design follows Material Design 3 guidelines

## 📧 Support

If you encounter any issues or have suggestions, please open an issue on GitHub.

---

**Made with ❤️ and Flutter**

