#!/bin/bash

echo "Testing file access permissions..."
echo "=================================="
echo

# Test HOME directory access
echo "HOME directory: $HOME"
echo

# Test reading directories
echo "Testing directory access:"
for dir in .gradle .m2 .npm "Library/Caches/Homebrew" "Library/Android/sdk" .pub-cache; do
    if [ -d "$HOME/$dir" ]; then
        size=$(du -sh "$HOME/$dir" 2>/dev/null | cut -f1)
        if [ $? -eq 0 ]; then
            echo "✅ Can access $dir (Size: $size)"
        else
            echo "⚠️  $dir exists but cannot read size"
        fi
    else
        echo "❌ $dir does not exist"
    fi
done

echo
echo "=================================="
echo "Test complete!"

