enum AppChatLanguage {
  oromo('om', 'Oromo (Afaan Oromoo)'),
  amharic('am', 'Amharic'),
  tigrinya('ti', 'Tigrinya'),
  english('en', 'English'),
  somali('so', 'Somali (Af-Soomaali)');

  const AppChatLanguage(this.code, this.label);
  final String code;
  final String label;
}

class ChatTemplateChoice {
  const ChatTemplateChoice({
    required this.chipLabel,
    required this.messageText,
  });

  final String chipLabel;
  final String messageText;
}

const List<ChatTemplateChoice> kEthiopianQuickTemplates = [
  ChatTemplateChoice(
    chipLabel: 'Buna coffee',
    messageText: 'Shall we drink coffee?',
  ),
  ChatTemplateChoice(
    chipLabel: 'Shaah tea',
    messageText: 'Shall we drink tea?',
  ),
];

String templatesHeadingFor(AppChatLanguage lang) {
  switch (lang) {
    case AppChatLanguage.oromo:
    case AppChatLanguage.amharic:
    case AppChatLanguage.tigrinya:
    case AppChatLanguage.somali:
    case AppChatLanguage.english:
      return 'Quick templates';
  }
}
