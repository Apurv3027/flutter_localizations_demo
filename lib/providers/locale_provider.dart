import 'package:flutter/material.dart';
import '../models/language.dart';
import '../services/storage_service.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');
  bool _isLoading = true;

  final List<Language> _languages = const [
    Language(code: 'en', name: 'English', flagEmoji: '🇺🇸'),
    Language(code: 'hi', name: 'हिन्दी', flagEmoji: '🇮🇳'),
    Language(code: 'gu', name: 'ગુજરાતી', flagEmoji: '🇮🇳'),
  ];

  LocaleProvider() {
    _init();
  }

  Locale get locale => _locale;

  bool get isLoading => _isLoading;

  // Provides an immutable view of supported languages
  List<Language> get languages => List.unmodifiable(_languages);

  // Returns the currently selected language model
  Language get currentLanguage => _languages.firstWhere(
        (l) => l.code == _locale.languageCode,
        orElse: () => _languages.first,
      );

  Future<void> _init() async {
    final storage = await StorageService.getInstance();
    final saved = storage.getLanguageCode();
    if (saved != null && saved.isNotEmpty) {
      _locale = Locale(saved);
    }

    // Keep a loader visible for at least 2 seconds
    await Future.delayed(const Duration(seconds: 2));

    _isLoading = false;
    notifyListeners();
  }

  void _saveLanguageCode(String code) async {
    final storage = await StorageService.getInstance();
    await storage.saveLanguageCode(code);
  }

  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    _saveLanguageCode(locale.languageCode);
    notifyListeners();
  }

  // Convenience: set locale using language code (e.g. 'en')
  void setLocaleByCode(String code) {
    final lang = _languages.firstWhere(
      (l) => l.code == code,
      orElse: () => _languages.first,
    );
    setLocale(Locale(lang.code));
  }
}
