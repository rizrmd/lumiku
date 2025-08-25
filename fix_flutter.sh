#!/bin/bash

echo "🔧 Fixing Flutter Project"
echo "=========================="

# Clean all Flutter artifacts
echo "Cleaning Flutter artifacts..."
rm -rf .dart_tool/ 2>/dev/null
rm -rf .flutter-plugins 2>/dev/null
rm -rf .flutter-plugins-dependencies 2>/dev/null
rm -rf pubspec.lock 2>/dev/null
rm -rf build/ 2>/dev/null
rm -rf .idea/ 2>/dev/null
rm -rf *.iml 2>/dev/null
rm -rf ios/Pods/ 2>/dev/null
rm -rf ios/Podfile.lock 2>/dev/null
rm -rf ios/.symlinks/ 2>/dev/null
rm -rf ios/Flutter/Flutter.framework 2>/dev/null
rm -rf ios/Flutter/Flutter.podspec 2>/dev/null
rm -rf android/.gradle/ 2>/dev/null
rm -rf android/app/build/ 2>/dev/null
rm -rf .packages 2>/dev/null

echo "✅ Cleaned all cache files"

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo ""
    echo "❌ Flutter is not installed!"
    echo ""
    echo "Please install Flutter first:"
    echo "================================"
    echo "1. Download Flutter:"
    echo "   For macOS: brew install --cask flutter"
    echo "   Or manually: https://flutter.dev/docs/get-started/install"
    echo ""
    echo "2. Add Flutter to PATH in ~/.zshrc or ~/.bash_profile:"
    echo "   export PATH=\"\$PATH:\$HOME/flutter/bin\""
    echo ""
    echo "3. Verify installation:"
    echo "   flutter doctor"
    echo ""
    echo "After installing Flutter, run this script again."
    exit 1
fi

echo "✅ Flutter is installed"
echo ""

# Run Flutter doctor
echo "Checking Flutter installation..."
flutter doctor -v

echo ""
echo "Enabling web support..."
flutter config --enable-web

echo ""
echo "Creating Flutter project structure..."
flutter create . --project-name lumiku_app --org com.lumiku --platforms=web,ios,android

echo ""
echo "Getting dependencies..."
flutter pub get

echo ""
echo "✅ Flutter project fixed!"
echo ""
echo "You can now run:"
echo "=================="
echo "flutter run -d chrome    # Run in Chrome"
echo "flutter run -d edge      # Run in Edge"
echo "flutter run -d ios       # Run on iOS"
echo "flutter run -d android   # Run on Android"