#!/bin/bash

echo "🚀 Setting up Lumiku Flutter App"
echo "================================"

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed!"
    echo "Please install Flutter first:"
    echo "1. Download Flutter from: https://flutter.dev/docs/get-started/install"
    echo "2. Add Flutter to your PATH"
    echo "3. Run: flutter doctor"
    exit 1
fi

echo "✅ Flutter is installed"

# Flutter doctor check
echo "Running Flutter doctor..."
flutter doctor

# Enable web support
echo "Enabling Flutter web support..."
flutter config --enable-web

# Get dependencies
echo "Installing dependencies..."
flutter pub get

# Create necessary directories
mkdir -p assets/images
mkdir -p assets/icons
mkdir -p assets/fonts

echo "✅ Setup complete!"
echo ""
echo "To run the app:"
echo "---------------"
echo "For Web:     flutter run -d chrome"
echo "For iOS:     flutter run -d ios"
echo "For Android: flutter run -d android"
echo ""
echo "To build for production:"
echo "------------------------"
echo "Web:     flutter build web"
echo "iOS:     flutter build ios"
echo "Android: flutter build apk"