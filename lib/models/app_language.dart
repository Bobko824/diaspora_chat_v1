import 'package:flutter/material.dart';

enum AppLanguage {
  english('en', 'English', 'English'),
  amharic('am', 'Amharic', 'አማርኛ'),
  tigrinya('ti', 'Tigrinya', 'ትግርኛ'),
  oromo('om', 'Afaan Oromo', 'Afaan Oromoo'),
  somali('so', 'Somali', 'Soomaali'),
  arabic('ar', 'Arabic', 'العربية', isRtl: true),
  french('fr', 'French', 'Français'),
  spanish('es', 'Spanish', 'Español'),
  german('de', 'German', 'Deutsch'),
  italian('it', 'Italian', 'Italiano'),
  portuguese('pt', 'Portuguese', 'Português'),
  russian('ru', 'Russian', 'Русский'),
  chinese('zh', 'Chinese', '中文'),
  japanese('ja', 'Japanese', '日本語'),
  korean('ko', 'Korean', '한국어'),
  hindi('hi', 'Hindi', 'हिन्दी'),
  swahili('sw', 'Swahili', 'Kiswahili'),
  turkish('tr', 'Turkish', 'Türkçe'),
  persian('fa', 'Persian', 'فارسی', isRtl: true),
  urdu('ur', 'Urdu', 'اردو', isRtl: true);

  const AppLanguage(
    this.code,
    this.label,
    this.nativeLabel, {
    this.isRtl = false,
  });
Locale get locale => Locale(code);
  final String code;
  final String label;
  final String nativeLabel;
  final bool isRtl;

  static AppLanguage fromCode(String? code) {
    if (code == null || code.isEmpty) return AppLanguage.english;
    return AppLanguage.values.firstWhere(
      (lang) => lang.code == code,
      orElse: () => AppLanguage.english,
    );
  }
}