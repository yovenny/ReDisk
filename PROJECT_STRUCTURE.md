# 📁 ReDisk Project Structure

This document provides an overview of the ReDisk project structure and organization.

## 🏗️ Root Directory

```
ReDisk/
├── 📱 Application Files
│   ├── lib/                    # Flutter source code
│   ├── macos/                  # macOS platform files
│   ├── test/                   # Test files
│   ├── pubspec.yaml           # Flutter dependencies
│   └── analysis_options.yaml  # Dart linting rules
├── 📚 Documentation
│   ├── docs/                   # Organized documentation
│   ├── README.md              # Main project readme
│   └── LICENSE                 # MIT license
├── 🚀 Release & Build
│   ├── releases/               # Release packages
│   ├── build/                  # Build output
│   └── create_release.sh       # Release script
└── 🔧 Development
    ├── .gitignore             # Git ignore rules
    ├── run.sh                 # Quick run script
    └── test_permissions.sh    # Permission testing
```

---

## 📱 Application Structure (`lib/`)

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── directory_item.dart      # Data models
├── screens/
│   └── home_screen.dart         # Main application screen
├── services/
│   └── file_service.dart        # File system operations
└── widgets/
    ├── directory_list_panel.dart      # Left panel widget
    ├── selected_directories_panel.dart # Right panel widget
    └── progress_dialog.dart           # Progress dialog widget
```

### 📋 File Descriptions

- **`main.dart`** - Application entry point, sets up MaterialApp
- **`models/directory_item.dart`** - Data model for directory items
- **`screens/home_screen.dart`** - Main UI screen with layout and logic
- **`services/file_service.dart`** - File system operations and directory scanning
- **`widgets/`** - Reusable UI components

---

## 📚 Documentation Structure (`docs/`)

```
docs/
├── README.md                    # Documentation index
├── user/                        # User-facing documentation
│   ├── QUICK_START.md          # Quick setup guide
│   ├── USAGE_GUIDE.md          # Detailed usage instructions
│   └── TROUBLESHOOTING.md      # Common issues and solutions
├── developer/                   # Developer documentation
│   ├── PROJECT_CHECKLIST.md    # Development checklist
│   ├── CURRENT_STATUS.md        # Project status and progress
│   ├── NEW_FEATURES.md         # Recently implemented features
│   ├── RELEASE_CHECKLIST.md    # Release process checklist
│   ├── RUN_COMMANDS.md         # Development commands reference
│   └── SETUP_XCODE.md          # Xcode setup guide
└── releases/                    # Release documentation
    ├── RELEASE_NOTES.md        # Detailed release information
    └── PACKAGE_INFO.md         # Technical package details
```

### 📖 Documentation Categories

#### 👥 User Documentation (`docs/user/`)
- **Quick Start** - Get up and running in 5 minutes
- **Usage Guide** - Complete step-by-step instructions
- **Troubleshooting** - Fix common issues and problems

#### 👨‍💻 Developer Documentation (`docs/developer/`)
- **Project Checklist** - Development tasks and requirements
- **Current Status** - Project status and known issues
- **New Features** - Recently implemented functionality
- **Release Checklist** - Release preparation steps
- **Run Commands** - Development and testing commands
- **Setup Xcode** - Xcode installation and configuration

#### 📦 Release Documentation (`docs/releases/`)
- **Release Notes** - Detailed release information for users
- **Package Info** - Technical details for developers

---

## 🚀 Release Structure (`releases/`)

```
releases/
├── ReDisk-v1.0.0-macOS.zip     # Main release package
└── ReDisk.app/                  # Unpacked application
    ├── Contents/
    │   ├── MacOS/ReDisk        # Main executable
    │   ├── Resources/          # App icons and assets
    │   ├── Frameworks/         # Flutter and dependencies
    │   └── Info.plist         # App metadata
    └── ...
```

### 📦 Release Contents

- **`ReDisk-v1.0.0-macOS.zip`** - Compressed release package (49 MB)
- **`ReDisk.app`** - macOS application bundle (48 MB)
- **Code signed** - Properly signed for macOS security
- **Universal binary** - Works on Apple Silicon and Intel Macs

---

## 🔧 Development Files

### 📋 Configuration Files
- **`pubspec.yaml`** - Flutter dependencies and project metadata
- **`analysis_options.yaml`** - Dart linting rules and analysis
- **`.gitignore`** - Git ignore patterns
- **`LICENSE`** - MIT license

### 🚀 Scripts
- **`run.sh`** - Quick script to run the Flutter app
- **`create_release.sh`** - Automated GitHub release creation
- **`test_permissions.sh`** - Test file access permissions

### 🏗️ Build Files
- **`build/`** - Flutter build output directory
- **`macos/`** - macOS platform-specific files
- **`.dart_tool/`** - Dart tooling cache

---

## 🎯 Key Directories by Purpose

### 🎨 UI & Logic (`lib/`)
Contains all Flutter application code:
- **Screens** - Main application screens
- **Widgets** - Reusable UI components
- **Services** - Business logic and file operations
- **Models** - Data structures

### 📚 Documentation (`docs/`)
Organized documentation by audience:
- **User docs** - End-user guides and help
- **Developer docs** - Technical documentation
- **Release docs** - Release information

### 🚀 Releases (`releases/`)
Release packages and distribution:
- **ZIP packages** - Compressed release files
- **App bundles** - Unpacked applications
- **Release notes** - Version information

### 🔧 Development (`root/`)
Development tools and configuration:
- **Scripts** - Automation and helper scripts
- **Config** - Project configuration files
- **Build** - Build output and cache

---

## 📋 File Naming Conventions

### 📱 Application Files
- **Snake case** for Dart files (`directory_item.dart`)
- **Descriptive names** that indicate purpose
- **Consistent prefixes** for related files

### 📚 Documentation Files
- **UPPERCASE** for important docs (`README.md`)
- **Descriptive names** with underscores (`QUICK_START.md`)
- **Consistent categories** by directory

### 🚀 Release Files
- **Version numbers** in filenames (`ReDisk-v1.0.0-macOS.zip`)
- **Platform indicators** (`macOS`, `Windows`, etc.)
- **Clear naming** for easy identification

---

## 🔄 Maintenance Guidelines

### 📅 Regular Updates
- **User docs** - Update with each release
- **Developer docs** - Update with code changes
- **Release docs** - Create for each release

### 🧹 Cleanup Tasks
- **Remove old builds** - Clean build directory regularly
- **Update dependencies** - Keep packages current
- **Archive old releases** - Move old releases to archive

### 📋 Organization Rules
- **Keep related files together** - Group by functionality
- **Use consistent naming** - Follow established patterns
- **Document structure changes** - Update this file when reorganizing

---

## 🎉 Benefits of This Structure

### 👥 For Users
- **Easy to find** - Clear documentation organization
- **Quick start** - Simple installation process
- **Help available** - Comprehensive troubleshooting guides

### 👨‍💻 For Developers
- **Clear separation** - Code, docs, and releases separated
- **Easy navigation** - Logical file organization
- **Consistent patterns** - Predictable structure

### 🚀 For Releases
- **Organized packages** - Clear release structure
- **Complete documentation** - All info in one place
- **Easy distribution** - Simple download process

---

**This structure makes ReDisk easy to use, develop, and maintain!** 🎯✨

