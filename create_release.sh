#!/bin/bash

# ReDisk GitHub Release Script
# This script helps create a GitHub release with the built app

set -e

echo "🚀 ReDisk Release Script"
echo "========================"

# Check if we're in the right directory
if [ ! -f "releases/ReDisk-v1.0.0-macOS.zip" ]; then
    echo "❌ Error: Release package not found!"
    echo "Please run this script from the ReDisk project root directory."
    exit 1
fi

# Check if gh CLI is installed
if ! command -v gh &> /dev/null; then
    echo "❌ Error: GitHub CLI (gh) is not installed!"
    echo "Please install it from: https://cli.github.com/"
    exit 1
fi

# Check if user is logged in to GitHub
if ! gh auth status &> /dev/null; then
    echo "❌ Error: Not logged in to GitHub!"
    echo "Please run: gh auth login"
    exit 1
fi

echo "✅ GitHub CLI found and authenticated"

# Get release information
VERSION="v1.0.0"
TAG_NAME="v1.0.0"
RELEASE_NAME="ReDisk v1.0.0 - macOS Release"
RELEASE_NOTES_FILE="docs/releases/RELEASE_NOTES.md"

# Check if tag already exists
if gh release view "$TAG_NAME" &> /dev/null; then
    echo "⚠️  Release $TAG_NAME already exists!"
    read -p "Do you want to update it? (y/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "❌ Release creation cancelled"
        exit 1
    fi
    UPDATE_EXISTING=true
else
    UPDATE_EXISTING=false
fi

echo "📦 Creating GitHub release..."

if [ "$UPDATE_EXISTING" = true ]; then
    # Update existing release
    gh release edit "$TAG_NAME" \
        --title "$RELEASE_NAME" \
        --notes-file "$RELEASE_NOTES_FILE" \
        --latest
    echo "✅ Release updated successfully!"
else
    # Create new release
    gh release create "$TAG_NAME" \
        --title "$RELEASE_NAME" \
        --notes-file "$RELEASE_NOTES_FILE" \
        --latest \
        "releases/ReDisk-v1.0.0-macOS.zip"
    echo "✅ Release created successfully!"
fi

# Get release URL
RELEASE_URL=$(gh release view "$TAG_NAME" --json url --jq '.url')
echo ""
echo "🎉 Release is live!"
echo "📱 URL: $RELEASE_URL"
echo ""
echo "📋 Next steps:"
echo "1. Visit the release page to verify everything looks correct"
echo "2. Test the download link"
echo "3. Share the release with users"
echo "4. Update README.md with download instructions"
echo ""
echo "🔗 Quick links:"
echo "   Release: $RELEASE_URL"
echo "   Download: $RELEASE_URL/assets/ReDisk-v1.0.0-macOS.zip"
echo ""
echo "✨ Done! ReDisk v1.0.0 is now available for download!"

