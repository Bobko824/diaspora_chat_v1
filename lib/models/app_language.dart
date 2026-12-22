enum AppLanguage {
  english('en', 'English'),
  amharic('am', 'Amharic'),
  oromo('om', 'Afaan Oromo'),
  somali('so', 'Somali'),
  arabic('ar', 'Arabic');

  final String code;
  final String label;
  const AppLanguage(this.code, this.label);
}
