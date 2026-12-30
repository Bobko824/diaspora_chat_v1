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
class ChatTemplates {
  static const List<String> bigEmojis = [
    '☕',
    '❤️',
    '🙏',
    '😂',
    '🇪🇹',
    '✨',
  ];

  static bool isEmojiOnly(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return false;
    final runes = trimmed.runes.toList();
    if (runes.length > 8) return false;
    final hasAsciiLetterOrDigit = RegExp(r'[A-Za-z0-9]').hasMatch(trimmed);
    if (hasAsciiLetterOrDigit) return false;
    return bigEmojis.any((e) => trimmed == e) ||
        runes.every(
          (r) => r >= 0x1F300 || r == 0x2615 || r == 0x2764 || r == 0xFE0F,
        );
  }
}