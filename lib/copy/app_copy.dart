import '../models/app_language.dart';

class AppCopy {
  // Bottom Navigation
  static const navDiscover = 'Discover';
  static const navMatches = 'Matches';
  static const navChats = 'Chats';
  static const navProfile = 'Profile';

  // Discover & Profile
  static const discoverTitle = 'Discover';
  static const discoverSubtitle = 'Ethiopia • Diaspora (US, Canada & Europe)';
  static const connectAction = 'Connect';
  static const passAction = 'Pass';

  // Settings Sections (Familiar grouped layout)
  static const settingsTitle = 'Settings';
  static const secAccount = 'Account & Profile';
  static const secPrivacy = 'Privacy & Safety';
  static const secChats = 'Chats & Appearance';
  static const secNotifications = 'Notifications';
  static const secStorage = 'Storage & Data';

  // Low-Bandwidth & Safety Copy
  static const editProfileTitle = 'Edit profile & photos';
  static const editProfileSubtitle =
      'City, languages (Amharic, Tigrinya, Oromo, English), prompts';
  static const locationTitle = 'Diaspora or home location';
  static const locationSubtitle = 'Set current city & time zone context';
  static const visibilityTitle = 'Last seen & profile photo visibility';
  static const visibilityMatchesOnly = 'Matches only';
  static const blockedProfilesTitle = 'Blocked profiles';
  static const wifiOnlyTitle = 'Auto-download photos on Wi-Fi only';
  static const wifiOnlySubtitle = 'Saves mobile data on 2G/3G connections';
  static const clearCacheTitle = 'Clear cached media';
// Home & Bottom Navigation
  static const appTitle = 'Habesha Gold';
  static const goLive = 'Go Live';
  static const goldLabel = 'Gold';
  static const searchHint = 'Search name, city, or vibe';
  static const filterAll = 'All';
  static const navHome = 'Home';
  static const navCalls = 'Calls';
  static const navChat = 'Chat';
  static const navFavorites = 'Favorites';
  static const navSettings = 'Settings';
   static String of(AppLanguage language, String key) {
    final en = _localized[AppLanguage.english] ?? _en;
    final map = _localized[language] ?? en;
    return map[key] ?? en[key] ?? _en[key] ?? key;
  }
    static String t(AppLanguage language, String key, [String? fallback]) {
      final en = _localized[AppLanguage.english] ?? _en;
      final map = _localized[language] ?? en;
      return map[key] ?? en[key] ?? _en[key] ?? fallback ?? key;
    }
}
  const Map<String, String> _en = {
    'settings_title': 'Settings',
    'settings_summary': 'Account, discovery, chat, and language',
    'section_dating_discovery': 'Discovery',
    'discovery_mode': 'Discovery mode',
    'discovery_mode_subtitle': 'Show your profile in search and explore',
    'region_diaspora_filter': 'Diaspora region',
    'region_filter_all': 'All regions',
    'who_can_message_me': 'Who can message me',
    'message_permission_everyone': 'Everyone',
    'section_chat_calls_media': 'Chat, calls & media',
    'read_receipts': 'Read receipts',
    'typing_indicators': 'Typing indicators',
    'audio_only_calls_first': 'Start with audio calls',
    'voice_note_codec': 'Voice note quality',
    'voice_note_codec_opus': 'Opus (HD)',
    'language': 'Language',
  };
  const Map<AppLanguage, Map<String, String>> _localized = {
    AppLanguage.amharic: {
      'settings_title': 'ቅንብሮች',
      'language': 'ቋንቋ',
      'discovery_mode': 'የፍለጋ ሁነታ',
      'read_receipts': 'የተነበበ ማረጋገጫ',
      'typing_indicators': 'የመተየብ ምልክት',
    },
    AppLanguage.tigrinya: {
      'settings_title': 'ቅጥዕታት',
      'language': 'ቋንቋ',
    },
    AppLanguage.oromo: {
      'settings_title': 'Qindaa’ina',
      'language': 'Afaan',
    },
    AppLanguage.somali: {
      'settings_title': 'Dejinta',
      'language': 'Luqadda',
    },
    AppLanguage.arabic: {
      'settings_title': 'الإعدادات',
      'language': 'اللغة',
    },
  };
