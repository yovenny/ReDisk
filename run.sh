#!/bin/bash

# ReDisk 快速启动脚本

echo "🚀 Starting ReDisk..."
echo ""

# 检查 Flutter 是否安装
if ! command -v flutter &> /dev/null
then
    echo "❌ Flutter is not installed or not in PATH"
    echo "Please install Flutter from: https://flutter.dev/docs/get-started/install"
    exit 1
fi

# 检查依赖
if [ ! -d ".dart_tool" ]; then
    echo "📦 Installing dependencies..."
    flutter pub get
    echo ""
fi

# 检查 macOS 设备
echo "🔍 Checking for macOS device..."
if ! flutter devices | grep -q "macos"; then
    echo "❌ macOS is not available as a Flutter device"
    exit 1
fi

echo "✅ All checks passed!"
echo ""
echo "🎯 Running ReDisk..."
echo ""

# 运行应用
flutter run -d macos

echo ""
echo "👋 ReDisk closed"


