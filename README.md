# Lumiku - Parenting Guidance App

A Flutter-based mobile and web application that provides AI-powered parenting guidance for handling child tantrums and behavioral challenges.

## Features

- 📱 **Cross-platform**: Runs on iOS, Android, and Web
- 🎯 **Scenario-based Learning**: Browse hundreds of parenting scenarios
- 🔍 **Smart Search**: Find solutions quickly with intelligent search
- ❤️ **Favorites System**: Save your most-used scenarios
- 🆘 **Emergency Support**: Quick access to 505 hotline
- 👤 **User Profiles**: Personalized experience with user preferences
- 🏷️ **Age Categories**: Content filtered by child's age (1-2, 2-3, 4+ years)
- 🎭 **Emotional Intensity**: Scenarios tagged by emotional intensity level

## Getting Started

### Prerequisites

- Flutter SDK (3.10.0 or higher)
- Dart SDK (3.0.0 or higher)
- Chrome browser (for web development)
- Android Studio / Xcode (for mobile development)

### Installation

1. **Install Flutter**
   ```bash
   # Download Flutter from https://flutter.dev/docs/get-started/install
   # Add Flutter to your PATH
   # Verify installation
   flutter doctor
   ```

2. **Clone the repository**
   ```bash
   cd /Users/riz/Developer/lumiku
   ```

3. **Run setup script**
   ```bash
   ./setup.sh
   ```

   Or manually:
   ```bash
   # Enable web support
   flutter config --enable-web
   
   # Get dependencies
   flutter pub get
   ```

### Running the App

**Web (Recommended for testing)**
```bash
flutter run -d chrome
```

**iOS Simulator**
```bash
flutter run -d ios
```

**Android Emulator**
```bash
flutter run -d android
```

## Project Structure

```
lib/
├── core/               # Core functionality
│   ├── config/        # App configuration
│   ├── theme/         # Theme and styling
│   ├── router/        # Navigation routing
│   └── di/            # Dependency injection
├── data/              # Data layer
│   └── models/        # Data models
├── presentation/      # UI layer
│   ├── bloc/          # State management
│   ├── pages/         # Screen pages
│   └── widgets/       # Reusable widgets
└── main.dart          # App entry point
```

## Key Components

### Navigation
- Bottom navigation with 4 main sections: Beranda, Skenario, Favorit, Profil
- Floating SOS button for emergency support

### State Management
- Uses Flutter Bloc for state management
- Separate blocs for Auth, Scenarios, and Favorites

### Theming
- Material Design 3
- Custom color palette matching the original design
- Responsive layouts for mobile and web

## Building for Production

**Web**
```bash
flutter build web
# Output: build/web/
```

**Android APK**
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/
```

**iOS**
```bash
flutter build ios --release
# Requires Xcode and Apple Developer account
```

## Development Commands

```bash
# Run tests
flutter test

# Analyze code
flutter analyze

# Format code
dart format .

# Generate code (models, etc)
flutter pub run build_runner build
```

## Tech Stack

- **Frontend**: Flutter, Dart
- **State Management**: Flutter Bloc
- **Navigation**: GoRouter
- **Styling**: Material Design 3
- **Local Storage**: Hive, SharedPreferences
- **HTTP Client**: Dio
- **DI**: GetIt

## License

Private - All rights reserved