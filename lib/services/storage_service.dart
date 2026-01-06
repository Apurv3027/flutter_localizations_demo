import 'package:shared_preferences/shared_preferences.dart';

class StorageKeys {
  static const String languageCode = 'selected_language_code';
}

class StorageService {
  final SharedPreferences _prefs;

  StorageService._(this._prefs);

  /// Returns an instance of StorageService
  static Future<StorageService> getInstance() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService._(prefs);
  }

  Future<void> saveLanguageCode(String code) async {
    await _prefs.setString(StorageKeys.languageCode, code);
  }

  String? getLanguageCode() {
    return _prefs.getString(StorageKeys.languageCode);
  }
}