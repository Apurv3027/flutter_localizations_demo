# 🌍 Flutter Localization Demo

A complete, production-ready Flutter localization implementation supporting multiple languages with dynamic switching capabilities.

## 🌟 Overview

This repository demonstrates a complete Flutter localization setup using ARB-based localization and Provider state management. The project showcases how to build a scalable, maintainable multi-language application with clean architecture principles.

### Supported Languages

- 🇬🇧 **English (en)** - Default language
- 🇮🇳 **Hindi (hi)** - Indian Hindi
- 🇮🇳 **Gujarati (gu)** - Indian Gujarati

## ✨ Features

- 🌐 **ARB-based localization** - Industry-standard localization format
- ⚡ **Provider state management** - Efficient language switching
- 🔄 **Dynamic language switching** - Change language without app restart
- 🎨 **Clean UI examples** - Practical implementation examples
- 📦 **Easy to integrate** - Copy-paste into your project

## 📂 Project Structure

```
lib/
├── l10n/
│   ├── app_en.arb           # English translations
│   ├── app_hi.arb           # Hindi translations
│   └── app_gu.arb           # Gujarati translations
├── providers/
│   └── locale_provider.dart  # Language state management
├── screens/
│   └── home_screen.dart      # Example implementation
└── main.dart                 # App entry point
```

## 🚀 Getting Started

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/flutter-localization-demo.git
   cd flutter-localization-demo
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📝 Configuration

### 1. pubspec.yaml Setup

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  intl: any
  provider: ^6.1.1

flutter:
  generate: true
```

### 2. l10n.yaml Setup

```yaml
arb-dir: lib/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
```

### 3. Adding New Languages

1. Create a new ARB file: `lib/l10n/app_[locale].arb`
2. Copy translations from `app_en.arb`
3. Translate the values
4. Add the locale to `LocaleProvider.supportedLocales`
5. Run `flutter pub get`

## 💡 Usage Examples

### Accessing Translations

```dart
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// In your widget
Text(AppLocalizations.of(context)!.welcome)
```

### Changing Language

```dart
Provider.of<LocaleProvider>(context, listen: false)
    .setLocale(const Locale('hi'));
```

### Adding New Translation Keys

In `app_en.arb`:

```json
{
  "appTitle": "Flutter Localizations Demo",
  "appDescription": "This app shows a short description in English.",
  "@appDescription": {
    "description": "Short description about the app to display on screen"
  }
}
```

## 🎯 Key Concepts

### ARB Files
Application Resource Bundle (ARB) files are JSON-based files that store translations. Each key represents a translatable string, and metadata can be added using the `@` prefix.

### Provider Pattern
The `LocaleProvider` manages the current locale state and notifies listeners when the language changes, triggering UI updates across the app.

### Flutter Localization
Flutter's built-in localization system generates type-safe translation classes from ARB files, providing compile-time checks for missing translations.

## 📖 Related Resources

- 📝 Medium Article: [Flutter Localization Step-by-Step Guide - Real-World Implementation](https://medium.com/@apurvp002/flutter-localization-step-by-step-guide-real-world-implementation-929b5fb3d4f3)
- 📚 Official Flutter Docs: [Internationalizing Flutter apps](https://docs.flutter.dev/ui/accessibility-and-internationalization/internationalization)

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Adding New Languages
We welcome translations for additional languages! Please follow the existing ARB file structure and submit a PR.

## ⭐ Support This Project

If this project helps you, please consider:

- ⭐ Star this repository
- 🍴 Fork it for your own projects
- 🐦 Share it with the Flutter community
- 💬 Provide feedback through issues

## 📧 Contact

- **GitHub**: [@Apurv3027](https://github.com/Apurv3027)
- **Email**: apurvp002@gmail.com
- **LinkedIn**: [Apurv Patel](https://linkedin.com/in/apurv30/)

---

<div align="center">

Made with ❤️ by Flutter developers, for Flutter developers

**Don't forget to ⭐ this repo if you found it helpful!**

</div>