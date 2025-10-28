# 🚀 ReDisk v1.0.0 - macOS Release

## 📦 Download

**ReDisk-v1.0.0-macOS.zip** (49 MB)

[Download Now](ReDisk-v1.0.0-macOS.zip)

---

## 📋 System Requirements

- **macOS**: 13.0 or later
- **Architecture**: Apple Silicon (M1/M2/M3) or Intel x64
- **Disk Space**: 50 MB for installation
- **External Storage**: Required for migration target

---

## 🎯 What's New in v1.0.0

### ✨ Core Features
- **🎯 Smart Directory Detection** - Automatically scans all directories in your home folder
- **🔗 Symbolic Link Recognition** - Detects already migrated directories and marks them as unavailable
- **📊 Real-time Progress** - Shows individual and overall migration progress
- **🎨 Modern UI** - Material Design 3 with light/dark theme support
- **⚡ Efficient Operations** - Uses native macOS commands for fast file operations

### 🛠 Technical Features
- **Sandbox-aware** - Automatically detects and bypasses macOS sandbox restrictions
- **Alphabetical Sorting** - Directories sorted alphabetically for easy browsing
- **Size Display** - Shows directory sizes prominently on the right
- **Error Handling** - Comprehensive error handling and user feedback
- **Process Management** - Automatically stops related processes (e.g., Gradle daemon)

---

## 📖 Installation Guide

### Method 1: Direct Installation (Recommended)

1. **Download** the `ReDisk-v1.0.0-macOS.zip` file
2. **Extract** the zip file (double-click or use Archive Utility)
3. **Move** `ReDisk.app` to your Applications folder:
   ```bash
   # Option A: Drag and drop in Finder
   # Option B: Use Terminal
   cp -r ~/Downloads/ReDisk.app /Applications/
   ```
4. **Launch** ReDisk from Applications or Spotlight

### Method 2: From Terminal

```bash
# Download and install
curl -L -o ReDisk.zip "https://github.com/yourusername/ReDisk/releases/download/v1.0.0/ReDisk-v1.0.0-macOS.zip"
unzip ReDisk.zip
sudo cp -r ReDisk.app /Applications/
rm ReDisk.zip ReDisk.app
```

---

## 🔐 Security & Permissions

### First Launch
When you first launch ReDisk, macOS may show security warnings:

1. **"ReDisk cannot be opened because it is from an unidentified developer"**
   - Go to **System Settings > Privacy & Security**
   - Click **"Open Anyway"** next to ReDisk

2. **File Access Permissions**
   - macOS will prompt for file access permissions
   - Click **"Allow"** to grant access to your home directory

### Manual Permission Setup
If permissions don't work automatically:

1. **System Settings > Privacy & Security > Files and Folders**
2. **Find ReDisk** in the list
3. **Enable** access to:
   - Documents Folder
   - Downloads Folder
   - Full Disk Access (if needed)

---

## 🎮 How to Use

### Step 1: Launch ReDisk
- Open Applications folder
- Double-click **ReDisk**
- Or use Spotlight: `Cmd + Space`, type "ReDisk"

### Step 2: Select Target Disk
- Click the **folder icon** in the top-right
- Choose your external disk or target location
- Example: `/Volumes/MyExternalDrive`

### Step 3: Choose Directories
- **Left panel**: Browse available directories
- **Check boxes**: Select directories to migrate
- **Right panel**: Review selected directories and total size

### Step 4: Start Migration
- Click **"Start Migration"** button
- **Confirm** the operation in the dialog
- **Monitor progress** in real-time
- **Wait** for completion

### Step 5: Verify
- Check that directories are now symbolic links
- Verify applications still work normally
- Ensure external disk is accessible

---

## 🔍 Directory Detection

ReDisk automatically detects these common development directories:

| Directory | Purpose | Typical Size |
|-----------|---------|--------------|
| `.gradle` | Gradle build cache | 2-10 GB |
| `.m2` | Maven repository | 1-5 GB |
| `.npm` | Node.js packages | 0.5-3 GB |
| `Library/Caches/Homebrew` | Homebrew packages | 1-5 GB |
| `Library/Android/sdk` | Android SDK | 5-20 GB |
| `.pub-cache` | Dart/Flutter packages | 0.5-2 GB |
| `.cargo` | Rust packages | 1-10 GB |
| `.rustup` | Rust toolchain | 1-5 GB |

**Plus any other directories** in your home folder!

---

## ⚠️ Important Notes

### Before Migration
- **Backup important data** - Always backup before making changes
- **Ensure external disk is mounted** - The target disk must be accessible
- **Close related applications** - Stop any development tools that might be using the directories

### After Migration
- **Keep external disk connected** - Applications need the disk to be mounted
- **Symbolic links are transparent** - Applications work normally without configuration changes
- **Easy to reverse** - You can always move directories back if needed

### Symbolic Links vs Aliases
- ✅ **ReDisk uses symbolic links** - Compatible with all applications and command-line tools
- ❌ **Not macOS Aliases** - Aliases only work in Finder, not with development tools

---

## 🐛 Troubleshooting

### App Won't Launch
```bash
# Check if app is quarantined
xattr -d com.apple.quarantine /Applications/ReDisk.app

# Or allow in System Settings > Privacy & Security
```

### No Directories Found
1. **Check permissions** in System Settings
2. **Restart the app** after granting permissions
3. **Use refresh button** (🔄) in the app

### Migration Fails
1. **Check disk space** on target drive
2. **Ensure target disk is writable**
3. **Close applications** that might be using the directories
4. **Check system logs** for detailed error messages

### External Disk Disconnected
- **Reconnect the disk** - Applications will work again automatically
- **Check mount point** - Ensure it's mounted at the same location
- **Recreate symlinks** if mount point changed

---

## 📊 Performance

### Migration Speed
- **Small directories** (< 1 GB): 10-30 seconds
- **Medium directories** (1-5 GB): 1-5 minutes  
- **Large directories** (> 5 GB): 5-30 minutes

### Space Savings
Typical space savings after migration:
- **Gradle cache**: 2-10 GB
- **Maven repository**: 1-5 GB
- **npm cache**: 0.5-3 GB
- **Homebrew cache**: 1-5 GB
- **Total**: 5-25 GB freed up

---

## 🔄 Reverting Migration

If you need to move directories back:

```bash
# Example: Restore .gradle
rm ~/.gradle
mv /Volumes/YourDisk/.gradle ~/.gradle
```

Or use the command-line script provided in the documentation.

---

## 📞 Support

### Getting Help
- **Documentation**: Check the README.md and USAGE_GUIDE.md
- **Issues**: Report bugs on GitHub Issues
- **Discussions**: Ask questions in GitHub Discussions

### System Information
When reporting issues, please include:
- macOS version (`sw_vers`)
- ReDisk version (shown in app)
- Error messages from the app
- Steps to reproduce the issue

---

## 📄 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- Built with **Flutter** and **Material Design 3**
- Inspired by the need to manage development cache directories
- Thanks to the macOS development community for best practices

---

## 🎉 Enjoy!

**ReDisk helps you reclaim valuable SSD space while keeping your development environment fully functional!**

---

**Download**: [ReDisk-v1.0.0-macOS.zip](ReDisk-v1.0.0-macOS.zip) (49 MB)

**Version**: 1.0.0  
**Release Date**: October 28, 2025  
**Platform**: macOS 13.0+  
**Architecture**: Universal (Apple Silicon + Intel)

