# Quote App

A beautiful, modern Flutter application that fetches and displays inspiring random quotes. Built with clean architecture principles and BLoC state management for optimal performance and maintainability.

[![Flutter](https://img.shields.io/badge/Flutter-3.8+-blue.svg)](https://flutter.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## Features

- **Random Quote Generator** - Fetch inspiring quotes with a single tap
- **Cross-Platform Support** - Works seamlessly on Android, iOS, Web, Windows, Linux, and macOS
- **Clean Architecture** - Built with BLoC pattern for scalable state management
- **Real-time Data** - Integrated with DummyJSON API for fresh quotes
- **Optimized Performance** - Efficient data fetching and state handling
- **Intuitive UI** - Simple and elegant user interface

## Prerequisites

Before you begin, ensure you have the following installed:

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.8.1 or later)
- [Dart SDK](https://dart.dev/get-dart) (comes with Flutter)
- A code editor (VS Code, Android Studio, or IntelliJ IDEA recommended)
- For iOS development: macOS and Xcode
- For Android development: Android Studio or Android SDK

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/SamaAshrafAhmed/quote_app.git
cd quote_app
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Run the App

```bash
# For development
flutter run

# For specific platform
flutter run -d android    # Android
flutter run -d ios        # iOS
flutter run -d chrome     # Web
flutter run -d windows    # Windows
flutter run -d linux      # Linux
flutter run -d macos      # macOS
```

### 4. Build for Release

```bash
# Android
flutter build apk --release
flutter build appbundle --release

# iOS
flutter build ios --release

# Web
flutter build web --release

# Windows
flutter build windows --release

# Linux
flutter build linux --release

# macOS
flutter build macos --release
```

## Project Architecture

This project follows clean architecture principles with the following structure:

```
lib/
├── main.dart                 # App entry point
├── cubits/
│   └── quote_cubit/          # BLoC state management
│       ├── quote_cubit.dart
│       └── quote_states.dart
├── models/
│   └── quote_model.dart      # Data models
├── services/
│   └── quote_service.dart    # API service layer
├── views/
│   └── home_view.dart        # Main screen
└── widgets/
    ├── bloc_builder.dart     # Custom bloc widgets
    ├── home_quote.dart       # Quote display widget
    └── new_quote_button.dart # Action button
```

### Technology Stack

- **State Management**: [Flutter BLoC](https://bloclibrary.dev) (v9.1.1)
- **HTTP Client**: [Dio](https://pub.dev/packages/dio) (v5.9.0)
- **API**: [DummyJSON](https://dummyjson.com) - Random Quotes Endpoint

## Dependencies

Key dependencies used in this project:

| Package         | Version | Purpose                |
| --------------- | ------- | ---------------------- |
| flutter         | SDK     | Core Flutter framework |
| flutter_bloc    | ^9.1.1  | State management       |
| dio             | ^5.9.0  | HTTP requests          |
| cupertino_icons | ^1.0.8  | iOS-style icons        |

## API Integration

The app fetches quotes from the [DummyJSON Quotes API](https://dummyjson.com/docs/quotes):

**Endpoint:** `https://dummyjson.com/quotes/random`

**Response Example:**

```json
{
  "id": 1,
  "quote": "Life is what happens to you while you're busy making other plans.",
  "author": "John Lennon"
}
```

## Development

### Running Tests

```bash
flutter test
```

### Code Analysis

```bash
flutter analyze
```

### Code Formatting

```bash
dart format lib/
```

### Linting

The project uses `flutter_lints` (v5.0.0) for code quality enforcement. Check the `analysis_options.yaml` file for configuration details.

## Project Structure Explanation

- **cubits/**: Contains BLoC logic using the Cubit pattern for state management
- **models/**: Defines data structures (QuoteModel) for type safety
- **services/**: Handles API calls and external integrations (QuoteService)
- **views/**: Full screen widgets (HomeView)
- **widgets/**: Reusable UI components

## Troubleshooting

### Common Issues

**Issue: `flutter pub get` fails**

- Solution: Run `flutter clean` followed by `flutter pub get`

**Issue: App won't build for Android**

- Solution: Ensure Android SDK is properly installed and environment variables are set

**Issue: iOS build fails**

- Solution: Run `flutter clean && pod install` in the ios directory

**Issue: API errors**

- Solution: Check internet connection and verify the DummyJSON API is accessible


##  Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request


## Acknowledgments

- [Flutter Documentation](https://flutter.dev/docs)
- [BLoC Pattern](https://bloclibrary.dev)
- [DummyJSON API](https://dummyjson.com)
- [Dio HTTP Client](https://github.com/flutterchina/dio)

