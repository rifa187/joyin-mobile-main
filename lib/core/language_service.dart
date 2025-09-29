import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageService extends ChangeNotifier {
  static const String _kLanguageCode = 'language_code';
  static const String _kIndonesian = 'id';
  static const String _kEnglish = 'en';
  
  String _locale = _kIndonesian; // Default to Indonesian
  
  String get currentLocale => _locale;
  Locale get currentLocaleObject => Locale(_locale);
  
  List<Locale> get supportedLocales => const [
    Locale('id', 'ID'), // Indonesian
    Locale('en', 'US'), // English
  ];
  
  List<String> get languages => [
    'Indonesia', // Index 0
    'English',   // Index 1
  ];
  
  int get currentLanguageIndex => _locale == _kIndonesian ? 0 : 1;
  
  LanguageService() {
    _loadCurrentLanguage();
  }
  
  Future<void> _loadCurrentLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLocale = prefs.getString(_kLanguageCode) ?? _kIndonesian;
    _locale = savedLocale;
    notifyListeners();
  }
  
  Future<void> changeLanguage(String languageCode) async {
    if (languageCode != _kIndonesian && languageCode != _kEnglish) {
      return; // Invalid language code
    }
    
    _locale = languageCode;
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kLanguageCode, languageCode);
    
    notifyListeners();
  }
  
  Future<void> changeLanguageByIndex(int index) async {
    final languageCode = index == 0 ? _kIndonesian : _kEnglish;
    await changeLanguage(languageCode);
  }
  
  String getCurrentLanguageName() {
    return _locale == _kIndonesian ? 'Indonesia' : 'English';
  }
  
  String getLanguageNameByIndex(int index) {
    return index == 0 ? 'Indonesia' : 'English';
  }
  
  static LanguageService? _instance;
  static LanguageService get instance => _instance ??= LanguageService();
}

// Helper class for translation
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'id': {
      'app_title': 'Joyin - Solusi Bisnismu',
      'home': 'Beranda',
      'reports': 'Laporan',
      'my_packages': 'Paket Saya',
      'bot_settings': 'Pengaturan Bot',
      'settings': 'Pengaturan',
      'edit_profile': 'Edit Profil',
      'change_password': 'Ubah Kata Sandi',
      'notifications': 'Notifikasi',
      'dark_mode': 'Mode Gelap',
      'language': 'Bahasa',
      'app_version': 'Versi Aplikasi',
      'privacy_policy': 'Kebijakan Privasi',
      'help': 'Bantuan',
      'logout': 'Logout',
      'save_changes': 'Simpan Perubahan',
      'name': 'Nama',
      'email': 'Email',
      'phone': 'No. Telepon',
      'date_of_birth': 'Tanggal Lahir',
      'cancel': 'Batal',
      'ok': 'OK',
      'welcome': 'Selamat datang,',
      'business_helper': 'Joyin siap nemenin bisnismu.',
    },
    'en': {
      'app_title': 'Joyin - Your Business Solution',
      'home': 'Home',
      'reports': 'Reports',
      'my_packages': 'My Packages',
      'bot_settings': 'Bot Settings',
      'settings': 'Settings',
      'edit_profile': 'Edit Profile',
      'change_password': 'Change Password',
      'notifications': 'Notifications',
      'dark_mode': 'Dark Mode',
      'language': 'Language',
      'app_version': 'App Version',
      'privacy_policy': 'Privacy Policy',
      'help': 'Help',
      'logout': 'Logout',
      'save_changes': 'Save Changes',
      'name': 'Name',
      'email': 'Email',
      'phone': 'Phone Number',
      'date_of_birth': 'Date of Birth',
      'cancel': 'Cancel',
      'ok': 'OK',
      'welcome': 'Welcome,',
      'business_helper': 'Joyin is ready to support your business.',
    },
  };

  String get appTitle {
    return _localizedValues[locale.languageCode]!['app_title'] ?? 'Joyin';
  }

  String get home {
    return _localizedValues[locale.languageCode]!['home'] ?? 'Home';
  }

  String get reports {
    return _localizedValues[locale.languageCode]!['reports'] ?? 'Reports';
  }

  String get myPackages {
    return _localizedValues[locale.languageCode]!['my_packages'] ?? 'My Packages';
  }

  String get botSettings {
    return _localizedValues[locale.languageCode]!['bot_settings'] ?? 'Bot Settings';
  }

  String get settings {
    return _localizedValues[locale.languageCode]!['settings'] ?? 'Settings';
  }

  String get editProfile {
    return _localizedValues[locale.languageCode]!['edit_profile'] ?? 'Edit Profile';
  }

  String get changePassword {
    return _localizedValues[locale.languageCode]!['change_password'] ?? 'Change Password';
  }

  String get notifications {
    return _localizedValues[locale.languageCode]!['notifications'] ?? 'Notifications';
  }

  String get darkMode {
    return _localizedValues[locale.languageCode]!['dark_mode'] ?? 'Dark Mode';
  }

  String get language {
    return _localizedValues[locale.languageCode]!['language'] ?? 'Language';
  }

  String get appVersion {
    return _localizedValues[locale.languageCode]!['app_version'] ?? 'App Version';
  }

  String get privacyPolicy {
    return _localizedValues[locale.languageCode]!['privacy_policy'] ?? 'Privacy Policy';
  }

  String get help {
    return _localizedValues[locale.languageCode]!['help'] ?? 'Help';
  }

  String get logout {
    return _localizedValues[locale.languageCode]!['logout'] ?? 'Logout';
  }

  String get saveChanges {
    return _localizedValues[locale.languageCode]!['save_changes'] ?? 'Save Changes';
  }

  String get name {
    return _localizedValues[locale.languageCode]!['name'] ?? 'Name';
  }

  String get email {
    return _localizedValues[locale.languageCode]!['email'] ?? 'Email';
  }

  String get phone {
    return _localizedValues[locale.languageCode]!['phone'] ?? 'Phone Number';
  }

  String get dateOfBirth {
    return _localizedValues[locale.languageCode]!['date_of_birth'] ?? 'Date of Birth';
  }

  String get cancel {
    return _localizedValues[locale.languageCode]!['cancel'] ?? 'Cancel';
  }

  String get ok {
    return _localizedValues[locale.languageCode]!['ok'] ?? 'OK';
  }

  String get welcome {
    return _localizedValues[locale.languageCode]!['welcome'] ?? 'Welcome,';
  }

  String get businessHelper {
    return _localizedValues[locale.languageCode]!['business_helper'] ?? 'Joyin is ready to support your business.';
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['id', 'en'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}