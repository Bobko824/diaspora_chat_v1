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
  static const Map<String, String> _uiEn = {
    // Core Shell & Nav
    'appTitle': 'Habesha Gold', 'goLive': 'Go Live', 'goldLabel': 'Gold',
    'searchHint': 'Search name, city, or vibe', 'clearSearch': 'Clear search',
    'filterAll': 'All', 'filterEthiopia': 'Ethiopia', 'filterCanada': 'Canada', 'filterUSA': 'USA', 'filterLive': 'Live',
    'navHome': 'Home', 'navCalls': 'Calls', 'navChat': 'Chat', 'navChats': 'Chats',
    'navDiscover': 'Discover', 'navFavorites': 'Favorites', 'navMatches': 'Matches',
    'navProfile': 'Profile', 'navSettings': 'Settings',
    // Profile Sheet & Overflow Menu
    'gift': 'Gift', 'call': 'Call', 'live_badge': 'LIVE', 'view_my_profile': 'View My Profile', 'edit_photos_bio': 'Edit Photos or Bio', 'gold_wallet': 'Gold Wallet', 'logout': 'Logout', 'edit_my_profile': 'Edit My Profile', 'my_profile': 'My Profile', 'action_message': 'Message', 'voice_call': 'Voice Call', 'video_call': 'Video Call', 'take_photo': 'Take photo', 'choose_from_gallery': 'Choose from gallery', 'upload_hd': 'Upload in High Quality (HD)', 'auto_chat_suggestions': 'Auto-chat suggestions', 'confirm_account_prefix': 'Confirm account', 'is_active_account': 'Is this your active account?', 'likes': 'Likes', 'dislikes': 'Dislikes', 'no_gallery_photos': 'No gallery photos posted yet.', 'add_photo': 'Add Photo', 'set_profile_photo': 'Set Profile Photo', 'local_contact_photo': 'Local Contact Photo', 'no_new_notifications': 'No new notifications', 'qr_copied': 'QR share payload copied.', 'share_qr': 'Share QR', 'edit_profile': 'Edit Profile', 'change_profile_color': 'Change profile color', 'edit_username': 'Edit username', 'yes': 'Yes', 'no': 'No', 'label_name': 'Name', 'label_bio': 'Bio', 'label_avatar_path': 'Avatar asset path (optional)',
    'menu_save': 'Save', 'menu_unsave': 'Unsave',
    'menu_add_contact': 'Add Contact', 'menu_in_contacts': 'In Contacts',
    'menu_follow': 'Follow', 'menu_following': 'Following',
    'menu_mute': 'Mute', 'menu_unmute': 'Unmute',
    'menu_about': 'About', 'menu_gallery': 'Gallery', 'menu_copy_link': 'Copy Link',
    'menu_create_group': 'Create Group', 'menu_search_city': 'Search City',
    'menu_report': 'Report', 'menu_block': 'Block', 'menu_unblock': 'Unblock', 'menu_delete': 'Delete',
    // Chat Screen
    'online_now': 'online now',
    'chat_settings_wallpaper': 'Chat Settings / Wallpaper & Media',
    'chat_settings_short': 'Chat Settings',
    'search_in_chat': 'Search in Chat',
    'mute_notifications': 'Mute Notifications', 'unmute_notifications': 'Unmute Notifications',
    'clear_chat': 'Clear Chat', 'block_or_report': 'Block or Report',
    // Settings Sections & Rows
    'settings_title': 'Settings', 'language': 'Language', 'search_language': 'Search language...',
    'section_dating_discovery': 'Dating & Discovery',
    'section_chat_calls_media': 'Chat, Calls & Media',
    'section_network_light_mode': 'Network & Africa Light Mode',
    'section_language_accessibility': 'Language & Accessibility',
    'section_gold_gifts_billing': 'Gold, Gifts & Billing',
    'section_privacy_safety_support': 'Privacy, Safety & Support',
    'discovery_mode': 'Discovery mode',
    'discovery_mode_subtitle': 'Show your profile in discovery feeds',
    'region_diaspora_filter': 'Region & diaspora filter',
    'who_can_message_me': 'Who can message me',
    'msg_perm_everyone': 'Everyone', 'msg_perm_matchesOnly': 'Matches only', 'msg_perm_nobody': 'Nobody',
    'read_receipts': 'Read receipts', 'typing_indicators': 'Typing indicators',
    'audio_only_calls_first': 'Audio-only calls first',
    'voice_note_codec': 'Voice note codec',
    'media_cache_subtitle': 'Cached voice notes and photos', 'media_cache_cleared': 'Media cache cleared',
    'light_mode_2g': '2G Light Mode',
    'light_mode_2g_subtitle': 'Optimize media and calls for low-bandwidth networks.',
    'server_region': 'Server region',
    'server_region_auto': 'Auto', 'server_region_euCentral': 'EU Central',
    'server_region_usEast': 'US East', 'server_region_meSouth': 'ME South',
    'retry_sync': 'Retry sync', 'syncing': 'Syncing...',
    'no_queued_items': 'No queued items to retry.', 'synced_queue_items': 'Synced {count} queued item(s).',
    'auto_translate_chats': 'Auto-translate chats', 'high_contrast_text': 'High contrast text',
    'top_up_gold': '+50 gold', 'confirm_before_gold_gifts': 'Confirm before sending gold gifts',
    'hide_online_status': 'Hide online status', 'hide_last_seen': 'Hide last seen', 'hide_city_location': 'Hide city location',
    'safety_tips_gold_receipts': 'Safety tips and gold receipts',
    'privacy_and_safety': 'Privacy & Safety', 'privacy_body': 'Manage your privacy and safety settings.',
    'help_and_support': 'Help & Support', 'help_body': 'Get help or contact support.',
    'sign_out': 'Sign out', 'sign_out_title': 'Sign out',
    'sign_out_body': 'Sign out of your account on this device?', 'signed_out_locally': 'Signed out locally.',
    'cancel': 'Cancel', 'clear': 'Clear', 'ok': 'OK',
  };

  static const Map<String, String> _en = {
    'settings_summary': 'Account, discovery, chat, and language',
    'region_filter_all': 'All regions',
    'message_permission_everyone': 'Everyone',
    'voice_note_codec_opus': 'Opus (HD)',
    ..._uiEn,
  };

  static const Map<AppLanguage, Map<String, String>> _localized = {
    AppLanguage.english: { ..._en },
    AppLanguage.amharic: {
      'appTitle': '\u1210\u1260\u123B \u12C8\u122D\u1245', 'goLive': '\u1240\u1325\u1273 \u130D\u1261', 'goldLabel': '\u12C8\u122D\u1245',
      'searchHint': '\u1235\u121D\u1363 \u12A8\u1270\u121B \u12C8\u12ED\u121D \u134D\u120B\u130E\u1275 \u12ED\u1348\u120D\u1309', 'clearSearch': '\u134D\u1208\u130B \u12A0\u133D\u12F3',
      'filterAll': '\u1201\u1209\u121D', 'filterEthiopia': '\u12A2\u1275\u12EE\u1335\u12EB', 'filterCanada': '\u12AB\u1293\u12F3', 'filterUSA': '\u12A0\u121C\u122A\u12AB', 'filterLive': '\u1240\u1325\u1273',
      'navHome': '\u1218\u1290\u123B', 'navCalls': '\u1325\u122A\u12CE\u127D', 'navChat': '\u12CD\u12ED\u12ED\u1275', 'navChats': '\u12CD\u12ED\u12ED\u1276\u127D',
      'navDiscover': '\u12EB\u1235\u1231', 'navFavorites': '\u1270\u12C8\u12F3\u1306\u127D', 'navMatches': '\u1270\u12DB\u121B\u1306\u127D',
      'navProfile': '\u1218\u1308\u1208\u132B', 'navSettings': '\u1245\u1295\u1265\u122E\u127D',
      'gift': '\u1235\u1326\u1273', 'call': '\u12ED\u12F0\u12CD\u1209', 'live_badge': '\u1240\u1325\u1273', 'view_my_profile': '\u1218\u1308\u1208\u132B\u12EC\u1295 \u12A5\u12ED', 'edit_photos_bio': '\u134E\u1276 \u12C8\u12ED\u121D \u1218\u1308\u1208\u132B \u12A0\u1235\u1270\u12AB\u12AD\u120D', 'gold_wallet': '\u12E8\u12C8\u122D\u1245 \u1266\u122D\u1233', 'logout': '\u12CD\u1323', 'edit_my_profile': '\u1218\u1308\u1208\u132B\u12EC\u1295 \u12A0\u1235\u1270\u12AB\u12AD\u120D', 'my_profile': '\u12E8\u12A5\u1294 \u1218\u1308\u1208\u132B', 'action_message': '\u1218\u120D\u12A5\u12AD\u1275', 'voice_call': '\u12E8\u12F5\u121D\u133D \u1325\u122A', 'video_call': '\u12E8\u126A\u12F2\u12EE \u1325\u122A', 'take_photo': '\u134E\u1276 \u12A0\u1295\u1233', 'choose_from_gallery': '\u12A8\u134E\u1276\u12CE\u127D \u121D\u1228\u1325', 'upload_hd': '\u1260\u12A8\u134D\u1270\u129B \u1325\u122B\u1275 (HD) \u1235\u1240\u120D', 'auto_chat_suggestions': '\u12E8\u12CD\u12ED\u12ED\u1275 \u1210\u1233\u1265 \u1325\u1246\u121B\u12CE\u127D', 'confirm_account_prefix': '\u1218\u1208\u12EB \u12A0\u1228\u130B\u130D\u1325', 'is_active_account': '\u12ED\u1205 \u12E8\u12A5\u122D\u1235\u12CE \u1295\u1241 \u1218\u1208\u12EB \u1290\u12CD?', 'likes': '\u12E8\u121A\u12C8\u12F7\u1278\u12CD', 'dislikes': '\u12E8\u121B\u12ED\u12C8\u12F7\u1278\u12CD', 'no_gallery_photos': '\u12A5\u1235\u12AB\u1201\u1295 \u121D\u1295\u121D \u134E\u1276\u12CE\u127D \u12A0\u120D\u1270\u1208\u1320\u1349\u121D\u1362', 'add_photo': '\u134E\u1276 \u1328\u121D\u122D', 'set_profile_photo': '\u12E8\u1218\u1308\u1208\u132B \u134E\u1276 \u12A0\u12F5\u122D\u130D', 'local_contact_photo': '\u12E8\u12CD\u12AD\u120D \u134E\u1276', 'no_new_notifications': '\u12A0\u12F2\u1235 \u121B\u1233\u12C8\u1242\u12EB \u12E8\u1208\u121D', 'qr_copied': '\u12E8QR \u1218\u1228\u1303 \u1270\u1240\u12F5\u1277\u120D\u1362', 'share_qr': 'QR \u12A0\u130B\u122B', 'edit_profile': '\u1218\u1308\u1208\u132B \u12A0\u1235\u1270\u12AB\u12AD\u120D', 'change_profile_color': '\u12E8\u1218\u1308\u1208\u132B \u1240\u1208\u121D \u1240\u12ED\u122D', 'edit_username': '\u12E8\u1270\u1320\u1243\u121A \u1235\u121D \u12A0\u1235\u1270\u12AB\u12AD\u120D', 'yes': '\u12A0\u12CE', 'no': '\u12A0\u12ED', 'label_name': '\u1235\u121D', 'label_bio': '\u1235\u1208 \u12A5\u1294 (Bio)', 'label_avatar_path': '\u12E8\u134E\u1276 \u134B\u12ED\u120D \u12A0\u12F5\u122B\u123B (\u12A0\u121B\u122B\u132D)',
      'menu_save': '\u12A0\u1235\u1240\u121D\u1325', 'menu_unsave': '\u12A8\u1270\u1240\u1218\u1320 \u12A0\u12CD\u1323',
      'menu_add_contact': '\u12CD\u12AD\u120D \u1328\u121D\u122D', 'menu_in_contacts': '\u1260\u12CD\u12AD\u120E\u127D \u12CD\u1235\u1325',
      'menu_follow': '\u1270\u12A8\u1270\u120D', 'menu_following': '\u1260\u1218\u12A8\u1273\u1270\u120D \u120B\u12ED',
      'menu_mute': '\u12F5\u121D\u133D \u12A0\u1325\u134B', 'menu_unmute': '\u12F5\u121D\u133D \u12AD\u1348\u1275',
      'menu_about': '\u1235\u1208', 'menu_gallery': '\u134E\u1276\u12CE\u127D', 'menu_copy_link': '\u120A\u1295\u12AD \u1245\u12F3',
      'menu_create_group': '\u1261\u12F5\u1295 \u134D\u1320\u122D', 'menu_search_city': '\u12A8\u1270\u121B \u1348\u120D\u130D',
      'menu_report': '\u122A\u1356\u122D\u1275 \u12A0\u12F5\u122D\u130D', 'menu_block': '\u12A0\u130D\u12F5', 'menu_unblock': '\u12A5\u1308\u12F3 \u12A0\u1295\u1233', 'menu_delete': '\u1230\u122D\u12DD',
      'online_now': '\u12A0\u1201\u1295 \u1218\u1235\u1218\u122D \u120B\u12ED',
      'chat_settings_wallpaper': '\u12E8\u12CD\u12ED\u12ED\u1275 \u1245\u1295\u1265\u122E\u127D / \u120D\u1323\u134D \u12A5\u1293 \u121A\u12F2\u12EB',
      'chat_settings_short': '\u12E8\u12CD\u12ED\u12ED\u1275 \u1245\u1295\u1265\u122E\u127D',
      'search_in_chat': '\u1260\u12CD\u12ED\u12ED\u1275 \u12CD\u1235\u1325 \u1348\u120D\u130D',
      'mute_notifications': '\u121B\u1233\u12C8\u1242\u12EB\u12CE\u127D\u1295 \u12A0\u1325\u134B', 'unmute_notifications': '\u121B\u1233\u12C8\u1242\u12EB\u12CE\u127D\u1295 \u12AD\u1348\u1275',
      'clear_chat': '\u12CD\u12ED\u12ED\u1275 \u12A0\u133D\u12F3', 'block_or_report': '\u12A0\u130D\u12F5 \u12C8\u12ED\u121D \u122A\u1356\u122D\u1275 \u12A0\u12F5\u122D\u130D',
      'settings_title': '\u1245\u1295\u1265\u122E\u127D', 'language': '\u124B\u1295\u124B', 'search_language': '\u124B\u1295\u124B \u1348\u120D\u130D...',
      'section_dating_discovery': '\u1275\u12CD\u12CD\u1245 \u12A5\u1293 \u134D\u1208\u130B',
      'section_chat_calls_media': '\u12CD\u12ED\u12ED\u1275\u1363 \u1325\u122A\u12CE\u127D \u12A5\u1293 \u121A\u12F2\u12EB',
      'section_network_light_mode': '\u1294\u1275\u12C8\u122D\u12AD \u12A5\u1293 \u1240\u120B\u120D \u1201\u1294\u1273',
      'section_language_accessibility': '\u124B\u1295\u124B \u12A5\u1293 \u1270\u12F0\u122B\u123D\u1290\u1275',
      'section_gold_gifts_billing': '\u12C8\u122D\u1245\u1363 \u1235\u1326\u1273\u12CE\u127D \u12A5\u1293 \u12AD\u134D\u12EB',
      'section_privacy_safety_support': '\u130D\u120B\u12CA\u1290\u1275\u1363 \u12F0\u1205\u1295\u1290\u1275 \u12A5\u1293 \u12F5\u130B\u134D',
      'discovery_mode': '\u12E8\u134D\u1208\u130B \u1201\u1294\u1273',
      'discovery_mode_subtitle': '\u1218\u1308\u1208\u132B\u12CE\u1295 \u1260\u134D\u1208\u130B \u12DD\u122D\u12DD\u122D \u12CD\u1235\u1325 \u12EB\u1233\u12E9',
      'region_diaspora_filter': '\u12E8\u12A0\u12AB\u1263\u1262 \u12A5\u1293 \u12F3\u12EB\u1235\u1356\u122B \u121B\u1323\u122A\u12EB',
      'who_can_message_me': '\u121B\u1295 \u1218\u120D\u12A5\u12AD\u1275 \u120A\u120D\u12AD\u120D\u129D \u12ED\u127D\u120B\u120D',
      'msg_perm_everyone': '\u1201\u1209\u121D \u1230\u12CD', 'msg_perm_matchesOnly': '\u1270\u12DB\u121B\u1306\u127D \u1265\u127B', 'msg_perm_nobody': '\u121B\u1295\u121D',
      'read_receipts': '\u12E8\u1270\u1290\u1260\u1260 \u121B\u1228\u130B\u1308\u132B', 'typing_indicators': '\u12E8\u1218\u1270\u12E8\u1265 \u121D\u120D\u12AD\u1275',
      'audio_only_calls_first': '\u12E8\u12F5\u121D\u133D \u1325\u122A\u12CE\u127D \u1245\u12F5\u121A\u12EB',
      'voice_note_codec': '\u12E8\u12F5\u121D\u133D \u1218\u120D\u12A5\u12AD\u1275 \u1245\u122D\u1338\u1275',
      'media_cache_subtitle': '\u12E8\u1270\u1240\u1218\u1321 \u12E8\u12F5\u121D\u133D \u1218\u120D\u12A5\u12AD\u1276\u127D \u12A5\u1293 \u134E\u1276\u12CE\u127D', 'media_cache_cleared': '\u12E8\u121A\u12F2\u12EB \u1218\u1240\u1218\u132B \u1338\u12F5\u1277\u120D',
      'light_mode_2g': '2G \u1240\u120B\u120D \u1201\u1294\u1273',
      'light_mode_2g_subtitle': '\u1208\u12DD\u1245\u1270\u129B \u12A2\u1295\u1270\u122D\u1294\u1275 \u121A\u12F2\u12EB \u12A5\u1293 \u1325\u122A\u12CE\u127D\u1295 \u12EB\u1243\u120D\u1209\u1362',
      'server_region': '\u12E8\u1230\u122D\u1268\u122D \u12AD\u120D\u120D',
      'server_region_auto': '\u122B\u1235-\u1230\u122D', 'server_region_euCentral': '\u1218\u12AB\u12A8\u1208\u129B \u12A0\u12CD\u122E\u1353',
      'server_region_usEast': '\u121D\u1235\u122B\u1245 \u12A0\u121C\u122A\u12AB', 'server_region_meSouth': '\u1218\u12AB\u12A8\u1208\u129B \u121D\u1235\u122B\u1245 / \u12F0\u1261\u1265',
      'retry_sync': '\u12A5\u1295\u12F0\u1308\u1293 \u12A0\u1235\u121D\u122D', 'syncing': '\u1260\u121B\u1235\u1218\u122D \u120B\u12ED...',
      'no_queued_items': '\u1260\u12C8\u1228\u134B \u120B\u12ED \u12EB\u1208 \u1290\u1308\u122D \u12E8\u1208\u121D\u1362', 'synced_queue_items': '{count} \u1290\u1308\u122E\u127D \u1270\u1235\u121B\u121D\u1270\u12CB\u120D\u1362',
      'auto_translate_chats': '\u12CD\u12ED\u12ED\u1276\u127D\u1295 \u1260\u122B\u1235-\u1230\u122D \u1270\u122D\u1309\u121D', 'high_contrast_text': '\u12F0\u121B\u1245 \u133D\u1211\u134D',
      'top_up_gold': '+50 \u12C8\u122D\u1245', 'confirm_before_gold_gifts': '\u12E8\u12C8\u122D\u1245 \u1235\u1326\u1273 \u12A8\u1218\u120B\u12AD\u12CE \u1260\u134A\u1275 \u12EB\u1228\u130B\u130D\u1321',
      'hide_online_status': '\u12E8\u1218\u1235\u1218\u122D \u120B\u12ED \u1201\u1294\u1273\u1295 \u12F0\u1265\u1245', 'hide_last_seen': '\u1218\u1328\u1228\u123B \u12E8\u1273\u12E8\u1260\u1275\u1295 \u12F0\u1265\u1245', 'hide_city_location': '\u12E8\u12A8\u1270\u121B \u1266\u1273\u1295 \u12F0\u1265\u1245',
      'safety_tips_gold_receipts': '\u12E8\u12F0\u1205\u1295\u1290\u1275 \u121D\u12AD\u122E\u127D \u12A5\u1293 \u12E8\u12C8\u122D\u1245 \u12F0\u1228\u1230\u129E\u127D',
      'privacy_and_safety': '\u130D\u120B\u12CA\u1290\u1275 \u12A5\u1293 \u12F0\u1205\u1295\u1290\u1275', 'privacy_body': '\u12E8\u130D\u120B\u12CA\u1290\u1275 \u12A5\u1293 \u12F0\u1205\u1295\u1290\u1275 \u1245\u1295\u1265\u122E\u127D\u12CE\u1295 \u12EB\u1235\u1270\u12F3\u12F5\u1229\u1362',
      'help_and_support': '\u12A5\u1308\u12DB \u12A5\u1293 \u12F5\u130B\u134D', 'help_body': '\u12A5\u122D\u12F3\u1273 \u12EB\u130D\u1299 \u12C8\u12ED\u121D \u12F5\u130B\u134D\u1295 \u12EB\u1290\u130B\u130D\u1229\u1362',
      'sign_out': '\u12CD\u1323', 'sign_out_title': '\u12CD\u1323',
      'sign_out_body': '\u1260\u12DA\u1205 \u1218\u1233\u122A\u12EB \u12A8\u1218\u1208\u12EB\u12CE \u12ED\u12CD\u1321?', 'signed_out_locally': '\u1260\u1270\u1233\u12AB \u1201\u1294\u1273 \u12C8\u1325\u1270\u12CB\u120D\u1362',
      'cancel': '\u1230\u122D\u12DD', 'clear': '\u12A0\u133D\u12F3', 'ok': '\u12A5\u123A',
    },
    AppLanguage.tigrinya: {
      'appTitle': '\u1213\u1260\u123B \u12C8\u122D\u1242', 'goLive': '\u1240\u1325\u1273 \u12A5\u1270\u12CD', 'goldLabel': '\u12C8\u122D\u1242',
      'searchHint': '\u1235\u121D\u1363 \u12A8\u1270\u121B \u12C8\u12ED \u12FC\u12ED\u1265 \u12F5\u1208\u12E9', 'clearSearch': '\u12F5\u1208\u12EB \u12A3\u133D\u122A',
      'filterAll': '\u12B5\u1209', 'filterEthiopia': '\u12A2\u1275\u12EE\u1335\u12EB', 'filterCanada': '\u12AB\u1293\u12F3', 'filterUSA': '\u12A3\u121C\u122A\u12AB', 'filterLive': '\u1240\u1325\u1273',
      'navHome': '\u1218\u1260\u1308\u1232', 'navCalls': '\u133B\u12CD\u12DA\u1273\u1275', 'navChat': '\u12D5\u120B\u120D', 'navChats': '\u12D5\u120B\u120B\u1275',
      'navDiscover': '\u12F3\u1205\u1235\u1231', 'navFavorites': '\u12DD\u1270\u1348\u1275\u12CD', 'navMatches': '\u12DD\u1270\u1233\u1290\u12E9',
      'navProfile': '\u1355\u122E\u134B\u12ED\u120D', 'navSettings': '\u1245\u1325\u12D5\u1273\u1275',
      'gift': '\u1205\u12EB\u1265', 'call': '\u12F0\u12CD\u1209', 'live_badge': '\u1240\u1325\u1273', 'view_my_profile': '\u1355\u122E\u134B\u12ED\u1208\u12ED \u122D\u12A0\u12ED', 'edit_photos_bio': '\u1235\u12A5\u120A \u12C8\u12ED \u1263\u12EE \u12A3\u122D\u1275\u12D5', 'gold_wallet': '\u1266\u122D\u1233 \u12C8\u122D\u1242', 'logout': '\u12CD\u133B\u12A5', 'edit_my_profile': '\u1355\u122E\u134B\u12ED\u1208\u12ED \u12A3\u122D\u1275\u12D5', 'my_profile': '\u1355\u122E\u134B\u12ED\u1208\u12ED', 'action_message': '\u1218\u120D\u12A5\u12BD\u1272', 'voice_call': '\u133B\u12CD\u12DA \u12F5\u121D\u1332', 'video_call': '\u133B\u12CD\u12DA \u126A\u12F5\u12EE', 'take_photo': '\u1235\u12A5\u120A \u120B\u12D5\u120D', 'choose_from_gallery': '\u12AB\u1265 \u1235\u12A5\u120D\u1273\u1275 \u121D\u1228\u133D', 'upload_hd': '\u1265\u12DC\u120B\u12D3\u1208 \u133D\u134D\u1348\u1275 (HD) \u133B\u12D5\u1295', 'auto_chat_suggestions': '\u1293\u12ED \u12D5\u120B\u120D \u1213\u1233\u1263\u1275', 'confirm_account_prefix': '\u1215\u1233\u1265 \u12A3\u1228\u130B\u130D\u133D', 'is_active_account': '\u12A5\u12DA \u1295\u1321\u134D \u1215\u1233\u1265\u12AB \u12F5\u12E9?', 'likes': '\u12DD\u1348\u1275\u12CE\u121D', 'dislikes': '\u12DC\u12ED\u1348\u1275\u12CE\u121D', 'no_gallery_photos': '\u12AD\u1233\u12D5 \u1235\u12A5\u120D\u1273\u1275 \u12A3\u12ED\u1270\u133B\u12D5\u1291\u1295\u1362', 'add_photo': '\u1235\u12A5\u120A \u12C8\u1235\u12AD', 'set_profile_photo': '\u1235\u12A5\u120A \u1355\u122E\u134B\u12ED\u120D \u130D\u1260\u122D', 'local_contact_photo': '\u1235\u12A5\u120A \u122D\u12AD\u1265', 'no_new_notifications': '\u1213\u12F5\u123D \u1218\u12DC\u12BA\u122A \u12E8\u120E\u1295', 'qr_copied': '\u1213\u1260\u122C\u1273 QR \u1270\u1240\u12F2\u1211\u1362', 'share_qr': 'QR \u12A3\u12AB\u134D\u120D', 'edit_profile': '\u1355\u122E\u134B\u12ED\u120D \u12A3\u122D\u1275\u12D5', 'change_profile_color': '\u1215\u1265\u122A \u1355\u122E\u134B\u12ED\u120D \u1240\u12ED\u122D', 'edit_username': '\u1235\u121D \u1270\u1320\u1243\u121A \u12A3\u122D\u1275\u12D5', 'yes': '\u12A5\u12C8', 'no': '\u12A3\u12ED\u134B\u120D', 'label_name': '\u1235\u121D', 'label_bio': '\u1265\u12DB\u12D5\u1263\u12ED (Bio)', 'label_avatar_path': '\u1218\u1295\u1308\u12F2 \u1235\u12A5\u120A (\u12A3\u121B\u122B\u133A)',
      'menu_save': '\u12D0\u1245\u1265', 'menu_unsave': '\u12AB\u1265 \u12DD\u1270\u12D3\u1245\u1260 \u12A3\u12CD\u133D\u12A5',
      'menu_add_contact': '\u122D\u12AD\u1265 \u12C8\u1235\u12AD', 'menu_in_contacts': '\u12A3\u1265 \u122D\u12AD\u1263\u1275 \u12A3\u120E',
      'menu_follow': '\u1235\u12D3\u1265', 'menu_following': '\u1275\u1235\u12D5\u1265 \u12A3\u1208\u12BB',
      'menu_mute': '\u12F5\u121D\u1332 \u12D3\u133D\u12CD', 'menu_unmute': '\u12F5\u121D\u1332 \u12AD\u1348\u1275',
      'menu_about': '\u1265\u12DB\u12D5\u1263', 'menu_gallery': '\u1235\u12A5\u120D\u1273\u1275', 'menu_copy_link': '\u120A\u1295\u12AD \u1245\u12F3\u1215',
      'menu_create_group': '\u1309\u1305\u1208 \u134D\u1320\u122D', 'menu_search_city': '\u12A8\u1270\u121B \u12F5\u1208\u12ED',
      'menu_report': '\u1213\u1265\u122D', 'menu_block': '\u12D5\u1308\u1275', 'menu_unblock': '\u12D5\u1308\u1273 \u12A3\u120D\u12D5\u120D', 'menu_delete': '\u12F0\u121D\u1235\u1235',
      'online_now': '\u1215\u12DA \u12A3\u1265 \u1218\u1235\u1218\u122D',
      'chat_settings_wallpaper': '\u1245\u1325\u12D5\u1273\u1275 \u12D5\u120B\u120D / \u12F5\u1215\u1228-\u1263\u12ED\u1273\u1295 \u121A\u12F5\u12EB\u1295',
      'chat_settings_short': '\u1245\u1325\u12D5\u1273\u1275 \u12D5\u120B\u120D',
      'search_in_chat': '\u12A3\u1265 \u12D5\u120B\u120D \u12F5\u1208\u12ED',
      'mute_notifications': '\u1218\u12DC\u12BA\u122A\u1273\u1275 \u12D3\u133D\u12CD', 'unmute_notifications': '\u1218\u12DC\u12BA\u122A\u1273\u1275 \u12AD\u1348\u1275',
      'clear_chat': '\u12D5\u120B\u120D \u12A3\u133D\u122A', 'block_or_report': '\u12D5\u1308\u1275 \u12C8\u12ED \u1213\u1265\u122D',
      'settings_title': '\u1245\u1325\u12D5\u1273\u1275', 'language': '\u124B\u1295\u124B', 'search_language': '\u124B\u1295\u124B \u12F5\u1208\u12ED...',
      'section_dating_discovery': '\u120D\u120B\u12ED\u1295 \u12F5\u1205\u1230\u1233\u1295',
      'section_chat_calls_media': '\u12D5\u120B\u120D\u1363 \u133B\u12CD\u12DA\u1273\u1275\u1295 \u121A\u12F5\u12EB\u1295',
      'section_network_light_mode': '\u1294\u1275\u12C8\u122D\u12AD\u1295 \u1348\u12B5\u1235 \u12B5\u1290\u1273\u1275\u1295',
      'section_language_accessibility': '\u124B\u1295\u124B\u1295 \u1270\u1260\u133B\u1215\u1290\u1275\u1295',
      'section_gold_gifts_billing': '\u12C8\u122D\u1242\u1363 \u1205\u12EB\u1263\u1275\u1295 \u12AD\u134D\u120A\u1275\u1295',
      'section_privacy_safety_support': '\u1265\u1215\u1275\u12CD\u1293\u1363 \u12F5\u1215\u1295\u1290\u1275\u1295 \u12F0\u1308\u134D\u1295',
      'discovery_mode': '\u1293\u12ED \u12F5\u1205\u1230\u1233 \u12B5\u1290\u1273\u1275',
      'discovery_mode_subtitle': '\u1355\u122E\u134B\u12ED\u120D\u12AB \u12A3\u1265 \u12F5\u1205\u1230\u1233 \u12A3\u122D\u12A2',
      'region_diaspora_filter': '\u1218\u133B\u1228\u12ED \u12AD\u120D\u120D\u1295 \u12F2\u12EB\u1235\u1356\u122B\u1295',
      'who_can_message_me': '\u1218\u1295 \u1218\u120D\u12A5\u12BD\u1272 \u12AD\u1230\u12F0\u1208\u12ED \u12ED\u12BD\u12A5\u120D',
      'msg_perm_everyone': '\u12B5\u1209 \u1230\u1265', 'msg_perm_matchesOnly': '\u12DD\u1270\u1233\u1290\u12E9 \u1325\u122B\u12ED', 'msg_perm_nobody': '\u12DA\u12AE\u1290 \u12ED\u1266\u1295',
      'read_receipts': '\u1218\u1228\u130B\u1308\u1332 \u1295\u1263\u1265', 'typing_indicators': '\u121D\u120D\u12AD\u1275 \u133D\u1215\u1348\u1275',
      'audio_only_calls_first': '\u1233\u12CD\u12CA \u12F5\u121D\u1332 \u1325\u122B\u12ED \u1240\u12F3\u121D\u1290\u1275',
      'voice_note_codec': '\u12AE\u12F4\u12AD \u1218\u120D\u12A5\u12BD\u1272 \u12F5\u121D\u1332',
      'media_cache_subtitle': '\u12DD\u1270\u12D3\u1245\u1261 \u1218\u120D\u12A5\u12BD\u1273\u1275 \u12F5\u121D\u133D\u1295 \u1235\u12A5\u120D\u1273\u1275\u1295', 'media_cache_cleared': '\u1218\u12D5\u1246\u122A \u121A\u12F5\u12EB \u1338\u122A\u12E9',
      'light_mode_2g': '2G \u1348\u12B5\u1235 \u12B5\u1290\u1273\u1275',
      'light_mode_2g_subtitle': '\u1295\u1275\u1211\u1275 \u12A2\u1295\u1270\u122D\u1294\u1275 \u121A\u12F5\u12EB\u1295 \u133B\u12CD\u12DA\u1273\u1275\u1295 \u12A3\u1218\u1213\u12ED\u123D\u1362',
      'server_region': '\u12AD\u120D\u120D \u1230\u122D\u1268\u122D',
      'server_region_auto': '\u1263\u12D5\u120B\u12CA', 'server_region_euCentral': '\u121B\u12A5\u12A8\u120B\u12CA \u12A4\u12CD\u122E\u1353',
      'server_region_usEast': '\u121D\u1265\u122B\u1245 \u12A3\u121C\u122A\u12AB', 'server_region_meSouth': '\u121B\u12A5\u12A8\u120B\u12CA \u121D\u1265\u122B\u1245 / \u12F0\u1261\u1265',
      'retry_sync': '\u12F0\u130A\u121D\u12AB \u12A3\u1233\u1295\u12EE', 'syncing': '\u12EC\u1233\u1295\u12EE \u12A3\u120E...',
      'no_queued_items': '\u12DD\u1275\u1228\u1348 \u12DD\u12DA\u1233\u1295\u12EE \u12E8\u120E\u1295\u1362', 'synced_queue_items': '{count} \u1270\u1233\u1295\u12ED\u12CE\u121D\u1362',
      'auto_translate_chats': '\u12D5\u120B\u120B\u1275 \u1265\u1263\u12D5\u120D \u1270\u122D\u1309\u121D', 'high_contrast_text': '\u12F5\u1219\u1245 \u133D\u1211\u134D',
      'top_up_gold': '+50 \u12C8\u122D\u1242', 'confirm_before_gold_gifts': '\u1245\u12F5\u121A \u1205\u12EB\u1265 \u12C8\u122D\u1242 \u121D\u1235\u12F3\u12F5\u12AB \u12A3\u1228\u130B\u130D\u133D',
      'hide_online_status': '\u12B5\u1290\u1273\u1275 \u1218\u1235\u1218\u122D \u1215\u1263\u12A5', 'hide_last_seen': '\u1218\u12C8\u12F3\u12A5\u1273 \u12DD\u1270\u122B\u12A5\u12E8 \u1215\u1263\u12A5', 'hide_city_location': '\u1266\u1273 \u12A8\u1270\u121B \u1215\u1263\u12A5',
      'safety_tips_gold_receipts': '\u121D\u12BD\u122A \u12F5\u1215\u1295\u1290\u1275\u1295 \u1245\u1265\u120A\u1275 \u12C8\u122D\u1242\u1295',
      'privacy_and_safety': '\u1265\u1215\u1275\u12CD\u1293\u1295 \u12F5\u1215\u1295\u1290\u1275\u1295', 'privacy_body': '\u1245\u1325\u12D5\u1273\u1275 \u1265\u1215\u1275\u12CD\u1293\u1295 \u12F5\u1215\u1295\u1290\u1275\u1295 \u12A3\u1218\u1213\u12F5\u122D\u1362',
      'help_and_support': '\u1213\u1308\u12DD\u1295 \u12F0\u1308\u134D\u1295', 'help_body': '\u1213\u1308\u12DD \u122D\u12B8\u1265 \u12C8\u12ED \u1295\u12F0\u1308\u134D \u1270\u12C8\u12A8\u1235\u1362',
      'sign_out': '\u12CD\u133B\u12A5', 'sign_out_title': '\u12CD\u133B\u12A5',
      'sign_out_body': '\u12A3\u1265\u12DA \u1218\u1235\u122D\u1212 \u12AB\u1265 \u1215\u1233\u1265\u12AB \u1275\u12C8\u133D\u12A5?', 'signed_out_locally': '\u1265\u12D3\u12CD\u1275 \u12C8\u1332\u12A5\u12AB\u1362',
      'cancel': '\u1230\u122D\u12DD', 'clear': '\u12A3\u133D\u122A', 'ok': '\u1215\u122B\u12ED',
    },
    AppLanguage.oromo: {
      'appTitle': 'Habesha Warqee', 'goLive': 'Kallattiin Seeni', 'goldLabel': 'Warqee',
      'searchHint': 'Maqaa, magaalaa ykn fedhii barbaadi', 'clearSearch': 'Barbaacha haqi',
      'filterAll': 'Hunda', 'filterEthiopia': 'Itoophiyaa', 'filterCanada': 'Kaanaadaa', 'filterUSA': 'Ameerikaa', 'filterLive': 'Kallattii',
      'navHome': 'Mana', 'navCalls': 'Bilbila', 'navChat': 'Haasaa', 'navChats': 'Haasawa',
      'navDiscover': 'Barbaadi', 'navFavorites': 'Jaallatamoo', 'navMatches': 'Wal-simannaa',
      'navProfile': 'Piroofaayilii', 'navSettings': 'Qindaa\u2019ina',
      'gift': 'Kennaa', 'call': 'Bilbili', 'live_badge': 'KALLATTII', 'view_my_profile': 'Piroofaayilii Koo Ilaali', 'edit_photos_bio': 'Suuraa ykn Seenaa Gulaali', 'gold_wallet': 'Boorsaa Warqee', 'logout': 'Ba\u2019i', 'edit_my_profile': 'Piroofaayilii Koo Gulaali', 'my_profile': 'Piroofaayilii Koo', 'action_message': 'Ergaa', 'voice_call': 'Bilbila Sagalee', 'video_call': 'Bilbila Viidiyoo', 'take_photo': 'Suuraa Kaasi', 'choose_from_gallery': 'Kuusaa Suuraa Keessaa Filadhu', 'upload_hd': 'Qulqullina Ol\u2019aanaan (HD) Fe\u2019i', 'auto_chat_suggestions': 'Yaada haasaa ofumaan', 'confirm_account_prefix': 'Herrega mirkaneessi', 'is_active_account': 'Kun herrega kee hojiirra jiruu?', 'likes': 'Kan Jaallatu', 'dislikes': 'Kan Hin Jaallanne', 'no_gallery_photos': 'Suuraan kuusaa ammaaf hin maxxanfamne.', 'add_photo': 'Suuraa Ida\u2019i', 'set_profile_photo': 'Suuraa Piroofaayilii Godhi', 'local_contact_photo': 'Suuraa Quunnamtii', 'no_new_notifications': 'Beeksisni haaraan hin jiru', 'qr_copied': 'Odeeffannoon QR garagalchameera.', 'share_qr': 'QR Qoodi', 'edit_profile': 'Piroofaayilii Gulaali', 'change_profile_color': 'Halluu piroofaayilii jijjiiri', 'edit_username': 'Maqaa fayyadamaa gulaali', 'yes': 'Eeyyee', 'no': 'Lakki', 'label_name': 'Maqaa', 'label_bio': 'Seenaa Gabaabaa (Bio)', 'label_avatar_path': 'Daandii suuraa (dirqama miti)',
      'menu_save': 'Olkaa\u2019i', 'menu_unsave': 'Olkaa\u2019ama keessaa baasi',
      'menu_add_contact': 'Quunnamtii Ida\u2019i', 'menu_in_contacts': 'Quunnamtii Keessa Jira',
      'menu_follow': 'Hordofi', 'menu_following': 'Hordofaa Jirta',
      'menu_mute': 'Sagalee Cufi', 'menu_unmute': 'Sagalee Bani',
      'menu_about': 'Waa\u2019ee', 'menu_gallery': 'Suuraalee', 'menu_copy_link': 'Geessituu Garagalchi',
      'menu_create_group': 'Garee Uumi', 'menu_search_city': 'Magaalaa Barbaadi',
      'menu_report': 'Gabaasi', 'menu_block': 'Dhorki', 'menu_unblock': 'Dhorkaa Kaasi', 'menu_delete': 'Haqi',
      'online_now': 'amma toora irra',
      'chat_settings_wallpaper': 'Qindaa\u2019ina Haasaa / Suuraa Duubaa & Miidiyaa',
      'chat_settings_short': 'Qindaa\u2019ina Haasaa',
      'search_in_chat': 'Haasaa Keessa Barbaadi',
      'mute_notifications': 'Beeksisa Cufi', 'unmute_notifications': 'Beeksisa Bani',
      'clear_chat': 'Haasaa Qulqulleessi', 'block_or_report': 'Dhorki ykn Gabaasi',
      'settings_title': 'Qindaa\u2019ina', 'language': 'Afaan', 'search_language': 'Afaan barbaadi...',
      'section_dating_discovery': 'Wal-baruu & Barbaacha',
      'section_chat_calls_media': 'Haasaa, Bilbila & Miidiyaa',
      'section_network_light_mode': 'Neetworkii & Haala Salphaa Afrikaa',
      'section_language_accessibility': 'Afaan & Dhaqqabummaa',
      'section_gold_gifts_billing': 'Warqee, Kennaa & Kaffaltii',
      'section_privacy_safety_support': 'Iccitii, Nageenya & Deeggarsa',
      'discovery_mode': 'Haala Barbaachaa',
      'discovery_mode_subtitle': 'Piroofaayilii kee tarree barbaachaa keessatti agarsiisi',
      'region_diaspora_filter': 'Gingilchaa naannoo & diyaaspooraa',
      'who_can_message_me': 'Eenyutu ergaa naaf erguu danda\u2019a',
      'msg_perm_everyone': 'Nama hunda', 'msg_perm_matchesOnly': 'Warra wal-siman qofa', 'msg_perm_nobody': 'Homaa',
      'read_receipts': 'Mirkaneessa Dubbisaa', 'typing_indicators': 'Mallattoo Barreeffamaa',
      'audio_only_calls_first': 'Bilbila sagalee qofa dursi',
      'voice_note_codec': 'Koodeeksii ergaa sagalee',
      'media_cache_subtitle': 'Ergaa sagalee fi suuraalee kuufaman', 'media_cache_cleared': 'Kuusaan miidiyaa qulqullaa\u2019eera',
      'light_mode_2g': 'Haala Salphaa 2G',
      'light_mode_2g_subtitle': 'Neetworkii dadhabaaf miidiyaa fi bilbila salphisi.',
      'server_region': 'Naannoo sarvarii',
      'server_region_auto': 'Ofumaan', 'server_region_euCentral': 'Awurooppaa Giddugaleessaa',
      'server_region_usEast': 'Ameerikaa Bahaa', 'server_region_meSouth': 'Baha Giddugaleessaa / Kibba',
      'retry_sync': 'Irra deebi\u2019ii walsimsiisi', 'syncing': 'Walsimsiisaa jira...',
      'no_queued_items': 'Wanti tarree keessa jiru hin jiru.', 'synced_queue_items': 'Wantootni {count} walsimaniiru.',
      'auto_translate_chats': 'Haasaa ofumaan hiiki', 'high_contrast_text': 'Barreeffama ifaa ol\u2019aanaa',
      'top_up_gold': '+50 warqee', 'confirm_before_gold_gifts': 'Kennaa warqee erguun dura mirkaneessi',
      'hide_online_status': 'Toora irra jiraachuu dhoksi', 'hide_last_seen': 'Yeroo dhumaa mul\u2019ate dhoksi', 'hide_city_location': 'Bakka magaalaa dhoksi',
      'safety_tips_gold_receipts': 'Gorsa nageenyaa fi nagahee warqee',
      'privacy_and_safety': 'Iccitii & Nageenya', 'privacy_body': 'Qindaa\u2019ina iccitii fi nageenya keetii bulchi.',
      'help_and_support': 'Gargaarsa & Deeggarsa', 'help_body': 'Gargaarsa argadhu ykn deeggarsa quunnami.',
      'sign_out': 'Ba\u2019i', 'sign_out_title': 'Ba\u2019i',
      'sign_out_body': 'Meeshaa kana irraa herrega kee keessaa baataa?', 'signed_out_locally': 'Meeshaa kana irraa baateetta.',
      'cancel': 'Dhiisi', 'clear': 'Qulqulleessi', 'ok': 'Tole',
    },
    AppLanguage.somali: {
      'appTitle': 'Habesha Dahab', 'goLive': 'Toos u Gal', 'goldLabel': 'Dahab',
      'searchHint': 'Raadi magac, magaalo, ama jawi', 'clearSearch': 'Tirtir raadinta',
      'filterAll': 'Dhammaan', 'filterEthiopia': 'Itoobiya', 'filterCanada': 'Kanada', 'filterUSA': 'Mareykanka', 'filterLive': 'Toos',
      'navHome': 'Hoyga', 'navCalls': 'Wicitaanno', 'navChat': 'Sheeko', 'navChats': 'Sheekooyin',
      'navDiscover': 'Baadi', 'navFavorites': 'Kuwa la Jecel Yahay', 'navMatches': 'Is-waafajinta',
      'navProfile': 'Boggayga', 'navSettings': 'Dejinta',
      'gift': 'Hadiyad', 'call': 'Wac', 'live_badge': 'TOOS', 'view_my_profile': 'Eeg Boggayga', 'edit_photos_bio': 'Wax ka beddel Sawirrada ama Bio', 'gold_wallet': 'Jeebka Dahabka', 'logout': 'Ka bax', 'edit_my_profile': 'Wax ka beddel Boggayga', 'my_profile': 'Boggayga', 'action_message': 'Fariin', 'voice_call': 'Wicitaan Cod ah', 'video_call': 'Wicitaan Muuqaal ah', 'take_photo': 'Sawir Qaad', 'choose_from_gallery': 'Ka dooro Sawirrada', 'upload_hd': 'Ku soo geli Tayo Sare (HD)', 'auto_chat_suggestions': 'Talooyinka sheekada tooska ah', 'confirm_account_prefix': 'Xaqiiji akoonka', 'is_active_account': 'Kani ma akoonkaaga shaqeeya baa?', 'likes': 'Waxa uu Jecel Yahay', 'dislikes': 'Waxa uusan Jeclayn', 'no_gallery_photos': 'Weli wax sawirro ah lama soo dhigin.', 'add_photo': 'Sawir Ku dar', 'set_profile_photo': 'Ka dhig Sawirka Bogga', 'local_contact_photo': 'Sawirka Xiriirka', 'no_new_notifications': 'Ma jiraan ogeysiisyo cusub', 'qr_copied': 'Xogta QR waa la nuqulay.', 'share_qr': 'La wadaag QR', 'edit_profile': 'Wax ka beddel Bogga', 'change_profile_color': 'Beddel midabka bogga', 'edit_username': 'Wax ka beddel magaca isticmaalaha', 'yes': 'Haa', 'no': 'Maya', 'label_name': 'Magaca', 'label_bio': 'Faahfaahin kooban (Bio)', 'label_avatar_path': 'Jidka sawirka (ikhtiyaari)',
      'menu_save': 'Kaydi', 'menu_unsave': 'Ka saar kaydka',
      'menu_add_contact': 'Ku dar Xiriirada', 'menu_in_contacts': 'Ku jira Xiriirada',
      'menu_follow': 'Raac', 'menu_following': 'Waad raacaysaa',
      'menu_mute': 'Aamusi', 'menu_unmute': 'Codka fur',
      'menu_about': 'Ku saabsan', 'menu_gallery': 'Sawirrada', 'menu_copy_link': 'Nuqul Linkiga',
      'menu_create_group': 'Abuur Koox', 'menu_search_city': 'Raadi Magaalo',
      'menu_report': 'Soo sheeg', 'menu_block': 'Xannib', 'menu_unblock': 'Ka qaad xannibaadda', 'menu_delete': 'Tirtir',
      'online_now': 'khadka ku jira hadda',
      'chat_settings_wallpaper': 'Dejinta Sheekada / Sawirka & Warbaahinta',
      'chat_settings_short': 'Dejinta Sheekada',
      'search_in_chat': 'Ka raadi Sheekada',
      'mute_notifications': 'Aamusi Ogeysiisyada', 'unmute_notifications': 'Fur Ogeysiisyada',
      'clear_chat': 'Nadiifi Sheekada', 'block_or_report': 'Xannib ama Soo sheeg',
      'settings_title': 'Dejinta', 'language': 'Luqadda', 'search_language': 'Raadi luqad...',
      'section_dating_discovery': 'Is-barashada & Baadigoobka',
      'section_chat_calls_media': 'Sheekada, Wicitaannada & Warbaahinta',
      'section_network_light_mode': 'Shabakadda & Habka Fudud ee Afrika',
      'section_language_accessibility': 'Luqadda & Helitaanka',
      'section_gold_gifts_billing': 'Dahabka, Hadiyadaha & Biilasha',
      'section_privacy_safety_support': 'Asturnaanta, Badbaadada & Taageerada',
      'discovery_mode': 'Habka Baadigoobka',
      'discovery_mode_subtitle': 'Ku muuji boggaga liiska baadigoobka',
      'region_diaspora_filter': 'Shaandhaynta gobolka & qurba-joogta',
      'who_can_message_me': 'Yaa fariin ii soo diri kara',
      'msg_perm_everyone': 'Qof kasta', 'msg_perm_matchesOnly': 'Kuwa is-waafaqay oo keliya', 'msg_perm_nobody': 'Cidna',
      'read_receipts': 'Caddaynta Akhriska', 'typing_indicators': 'Tilmaamaha Qoraalka',
      'audio_only_calls_first': 'Wicitaannada codka keliya ka horreysii',
      'voice_note_codec': 'Qaabka fariinta codka',
      'media_cache_subtitle': 'Codadka iyo sawirrada kaydsan', 'media_cache_cleared': 'Kaydka warbaahinta waa la nadiifiyay',
      'light_mode_2g': 'Habka Fudud ee 2G',
      'light_mode_2g_subtitle': 'U fududee warbaahinta iyo wicitaannada shabakadaha gaabiska ah.',
      'server_region': 'Gobolka server-ka',
      'server_region_auto': 'Toos ah', 'server_region_euCentral': 'Bartamaha Yurub',
      'server_region_usEast': 'Bariga Mareykanka', 'server_region_meSouth': 'Bariga Dhexe / Koonfur',
      'retry_sync': 'Mar kale isku xir', 'syncing': 'Waa la isku xirayaa...',
      'no_queued_items': 'Wax safka ku jira ma jiraan.', 'synced_queue_items': 'Waxaa la isku xiray {count} shay.',
      'auto_translate_chats': 'Si toos ah u turjun sheekada', 'high_contrast_text': 'Qoraal aad u muuqda',
      'top_up_gold': '+50 dahab', 'confirm_before_gold_gifts': 'Xaqiiji ka hor intaadan dirin hadiyad dahab ah',
      'hide_online_status': 'Qari inaad khadka ku jirto', 'hide_last_seen': 'Qari markii u dambaysay', 'hide_city_location': 'Qari magaalada',
      'safety_tips_gold_receipts': 'Talooyinka badbaadada iyo rasiidhada dahabka',
      'privacy_and_safety': 'Asturnaanta & Badbaadada', 'privacy_body': 'Maamul dejinta asturnaanta iyo badbaadada.',
      'help_and_support': 'Caawinaad & Taageero', 'help_body': 'Hel caawinaad ama la xiriir taageerada.',
      'sign_out': 'Ka bax', 'sign_out_title': 'Ka bax',
      'sign_out_body': 'Ma ka baxaysaa akoonkaaga qalabkan?', 'signed_out_locally': 'Waad ka baxday qalabkan.',
      'cancel': 'Jooji', 'clear': 'Nadiifi', 'ok': 'Haye',
    },
    AppLanguage.arabic: {
      'appTitle': '\u062D\u0628\u0634\u0629 \u063A\u0648\u0644\u062F', 'goLive': '\u0628\u062B \u0645\u0628\u0627\u0634\u0631', 'goldLabel': '\u0630\u0647\u0628',
      'searchHint': '\u0627\u0628\u062D\u062B \u0639\u0646 \u0627\u0644\u0627\u0633\u0645 \u0623\u0648 \u0627\u0644\u0645\u062F\u064A\u0646\u0629 \u0623\u0648 \u0627\u0644\u0627\u0647\u062A\u0645\u0627\u0645', 'clearSearch': '\u0645\u0633\u062D \u0627\u0644\u0628\u062D\u062B',
      'filterAll': '\u0627\u0644\u0643\u0644', 'filterEthiopia': '\u0625\u062B\u064A\u0648\u0628\u064A\u0627', 'filterCanada': '\u0643\u0646\u062F\u0627', 'filterUSA': '\u0623\u0645\u0631\u064A\u0643\u0627', 'filterLive': '\u0645\u0628\u0627\u0634\u0631',
      'navHome': '\u0627\u0644\u0631\u0626\u064A\u0633\u064A\u0629', 'navCalls': '\u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0627\u062A', 'navChat': '\u0627\u0644\u062F\u0631\u062F\u0634\u0629', 'navChats': '\u0627\u0644\u0645\u062D\u0627\u062F\u062B\u0627\u062A',
      'navDiscover': '\u0627\u0633\u062A\u0643\u0634\u0627\u0641', 'navFavorites': '\u0627\u0644\u0645\u0641\u0636\u0644\u0629', 'navMatches': '\u0627\u0644\u062A\u0637\u0627\u0628\u0642\u0627\u062A',
      'navProfile': '\u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0634\u062E\u0635\u064A', 'navSettings': '\u0627\u0644\u0625\u0639\u062F\u0627\u062F\u0627\u062A',
      'gift': '\u0647\u062F\u064A\u0629', 'call': '\u0627\u062A\u0635\u0627\u0644', 'live_badge': '\u0645\u0628\u0627\u0634\u0631', 'view_my_profile': '\u0639\u0631\u0636 \u0645\u0644\u0641\u064A \u0627\u0644\u0634\u062E\u0635\u064A', 'edit_photos_bio': '\u062A\u0639\u062F\u064A\u0644 \u0627\u0644\u0635\u0648\u0631 \u0623\u0648 \u0627\u0644\u0646\u0628\u0630\u0629', 'gold_wallet': '\u0645\u062D\u0641\u0638\u0629 \u0627\u0644\u0630\u0647\u0628', 'logout': '\u062A\u0633\u062C\u064A\u0644 \u0627\u0644\u062E\u0631\u0648\u062C', 'edit_my_profile': '\u062A\u0639\u062F\u064A\u0644 \u0645\u0644\u0641\u064A \u0627\u0644\u0634\u062E\u0635\u064A', 'my_profile': '\u0645\u0644\u0641\u064A \u0627\u0644\u0634\u062E\u0635\u064A', 'action_message': '\u0631\u0633\u0627\u0644\u0629', 'voice_call': '\u0645\u0643\u0627\u0644\u0645\u0629 \u0635\u0648\u062A\u064A\u0629', 'video_call': '\u0645\u0643\u0627\u0644\u0645\u0629 \u0641\u064A\u062F\u064A\u0648', 'take_photo': '\u0627\u0644\u062A\u0642\u0627\u0637 \u0635\u0648\u0631\u0629', 'choose_from_gallery': '\u0627\u062E\u062A\u064A\u0627\u0631 \u0645\u0646 \u0627\u0644\u0645\u0639\u0631\u0636', 'upload_hd': '\u0631\u0641\u0639 \u0628\u062C\u0648\u062F\u0629 \u0639\u0627\u0644\u064A\u0629 (HD)', 'auto_chat_suggestions': '\u0627\u0642\u062A\u0631\u0627\u062D\u0627\u062A \u0627\u0644\u062F\u0631\u062F\u0634\u0629 \u0627\u0644\u062A\u0644\u0642\u0627\u0626\u064A\u0629', 'confirm_account_prefix': '\u062A\u0623\u0643\u064A\u062F \u0627\u0644\u062D\u0633\u0627\u0628', 'is_active_account': '\u0647\u0644 \u0647\u0630\u0627 \u062D\u0633\u0627\u0628\u0643 \u0627\u0644\u0646\u0634\u0637\u061F', 'likes': '\u0627\u0644\u0627\u0647\u062A\u0645\u0627\u0645\u0627\u062A', 'dislikes': '\u0644\u0627 \u064A\u0641\u0636\u0644', 'no_gallery_photos': '\u0644\u0645 \u064A\u062A\u0645 \u0646\u0634\u0631 \u0635\u0648\u0631 \u0628\u0639\u062F.', 'add_photo': '\u0625\u0636\u0627\u0641\u0629 \u0635\u0648\u0631\u0629', 'set_profile_photo': '\u062A\u0639\u064A\u064A\u0646 \u0643\u0635\u0648\u0631\u0629 \u0634\u062E\u0635\u064A\u0629', 'local_contact_photo': '\u0635\u0648\u0631\u0629 \u062C\u0647\u0629 \u0627\u0644\u0627\u062A\u0635\u0627\u0644', 'no_new_notifications': '\u0644\u0627 \u062A\u0648\u062C\u062F \u0625\u0634\u0639\u0627\u0631\u0627\u062A \u062C\u062F\u064A\u062F\u0629', 'qr_copied': '\u062A\u0645 \u0646\u0633\u062E \u0631\u0645\u0632 QR.', 'share_qr': '\u0645\u0634\u0627\u0631\u0643\u0629 QR', 'edit_profile': '\u062A\u0639\u062F\u064A\u0644 \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0634\u062E\u0635\u064A', 'change_profile_color': '\u062A\u063A\u064A\u064A\u0631 \u0644\u0648\u0646 \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0634\u062E\u0635\u064A', 'edit_username': '\u062A\u0639\u062F\u064A\u0644 \u0627\u0633\u0645 \u0627\u0644\u0645\u0633\u062A\u062E\u062F\u0645', 'yes': '\u0646\u0639\u0645', 'no': '\u0644\u0627', 'label_name': '\u0627\u0644\u0627\u0633\u0645', 'label_bio': '\u0646\u0628\u0630\u0629 \u0639\u0646\u064A', 'label_avatar_path': '\u0645\u0633\u0627\u0631 \u0627\u0644\u0635\u0648\u0631\u0629 \u0627\u0644\u0631\u0645\u0632\u064A\u0629 (\u0627\u062E\u062A\u064A\u0627\u0631\u064A)',
      'menu_save': '\u062D\u0641\u0638', 'menu_unsave': '\u0625\u0644\u063A\u0627\u0621 \u0627\u0644\u062D\u0641\u0638',
      'menu_add_contact': '\u0625\u0636\u0627\u0641\u0629 \u062C\u0647\u0629 \u0627\u062A\u0635\u0627\u0644', 'menu_in_contacts': '\u0641\u064A \u062C\u0647\u0627\u062A \u0627\u0644\u0627\u062A\u0635\u0627\u0644',
      'menu_follow': '\u0645\u062A\u0627\u0628\u0639\u0629', 'menu_following': '\u0645\u062A\u0627\u0628\u064E\u0639',
      'menu_mute': '\u0643\u062A\u0645', 'menu_unmute': '\u0625\u0644\u063A\u0627\u0621 \u0627\u0644\u0643\u062A\u0645',
      'menu_about': '\u062D\u0648\u0644', 'menu_gallery': '\u0627\u0644\u0645\u0639\u0631\u0636', 'menu_copy_link': '\u0646\u0633\u062E \u0627\u0644\u0631\u0627\u0628\u0637',
      'menu_create_group': '\u0625\u0646\u0634\u0627\u0621 \u0645\u062C\u0645\u0648\u0639\u0629', 'menu_search_city': '\u0627\u0644\u0628\u062D\u062B \u0628\u0627\u0644\u0645\u062F\u064A\u0646\u0629',
      'menu_report': '\u0625\u0628\u0644\u0627\u063A', 'menu_block': '\u062D\u0638\u0631', 'menu_unblock': '\u0625\u0644\u063A\u0627\u0621 \u0627\u0644\u062D\u0638\u0631', 'menu_delete': '\u062D\u0630\u0641',
      'online_now': '\u0645\u062A\u0635\u0644 \u0627\u0644\u0622\u0646',
      'chat_settings_wallpaper': '\u0625\u0639\u062F\u0627\u062F\u0627\u062A \u0627\u0644\u062F\u0631\u062F\u0634\u0629 / \u0627\u0644\u062E\u0644\u0641\u064A\u0629 \u0648\u0627\u0644\u0648\u0633\u0627\u0626\u0637',
      'chat_settings_short': '\u0625\u0639\u062F\u0627\u062F\u0627\u062A \u0627\u0644\u062F\u0631\u062F\u0634\u0629',
      'search_in_chat': '\u0627\u0644\u0628\u062D\u062B \u0641\u064A \u0627\u0644\u062F\u0631\u062F\u0634\u0629',
      'mute_notifications': '\u0643\u062A\u0645 \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062A', 'unmute_notifications': '\u062A\u0641\u0639\u064A\u0644 \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062A',
      'clear_chat': '\u0645\u0633\u062D \u0627\u0644\u062F\u0631\u062F\u0634\u0629', 'block_or_report': '\u062D\u0638\u0631 \u0623\u0648 \u0625\u0628\u0644\u0627\u063A',
      'settings_title': '\u0627\u0644\u0625\u0639\u062F\u0627\u062F\u0627\u062A', 'language': '\u0627\u0644\u0644\u063A\u0629', 'search_language': '\u0627\u0628\u062D\u062B \u0639\u0646 \u0644\u063A\u0629...',
      'section_dating_discovery': '\u0627\u0644\u062A\u0639\u0627\u0631\u0641 \u0648\u0627\u0644\u0627\u0633\u062A\u0643\u0634\u0627\u0641',
      'section_chat_calls_media': '\u0627\u0644\u062F\u0631\u062F\u0634\u0629 \u0648\u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0627\u062A \u0648\u0627\u0644\u0648\u0633\u0627\u0626\u0637',
      'section_network_light_mode': '\u0627\u0644\u0634\u0628\u0643\u0629 \u0648\u0627\u0644\u0648\u0636\u0639 \u0627\u0644\u062E\u0641\u064A\u0641',
      'section_language_accessibility': '\u0627\u0644\u0644\u063A\u0629 \u0648\u0625\u0645\u0643\u0627\u0646\u064A\u0629 \u0627\u0644\u0648\u0635\u0648\u0644',
      'section_gold_gifts_billing': '\u0627\u0644\u0630\u0647\u0628 \u0648\u0627\u0644\u0647\u062F\u0627\u064A\u0627 \u0648\u0627\u0644\u0641\u0648\u062A\u0631\u0629',
      'section_privacy_safety_support': '\u0627\u0644\u062E\u0635\u0648\u0635\u064A\u0629 \u0648\u0627\u0644\u0623\u0645\u0627\u0646 \u0648\u0627\u0644\u062F\u0639\u0645',
      'discovery_mode': '\u0648\u0636\u0639 \u0627\u0644\u0627\u0633\u062A\u0643\u0634\u0627\u0641',
      'discovery_mode_subtitle': '\u0625\u0638\u0647\u0627\u0631 \u0645\u0644\u0641\u0643 \u0627\u0644\u0634\u062E\u0635\u064A \u0641\u064A \u0642\u0648\u0627\u0626\u0645 \u0627\u0644\u0627\u0633\u062A\u0643\u0634\u0627\u0641',
      'region_diaspora_filter': '\u0641\u0644\u062A\u0631 \u0627\u0644\u0645\u0646\u0637\u0642\u0629 \u0648\u0627\u0644\u0645\u0647\u062C\u0631',
      'who_can_message_me': '\u0645\u0646 \u064A\u0645\u0643\u0646\u0647 \u0645\u0631\u0627\u0633\u0644\u062A\u064A',
      'msg_perm_everyone': '\u0627\u0644\u062C\u0645\u064A\u0639', 'msg_perm_matchesOnly': '\u0627\u0644\u0645\u062A\u0637\u0627\u0628\u0642\u0648\u0646 \u0641\u0642\u0637', 'msg_perm_nobody': '\u0644\u0627 \u0623\u062D\u062F',
      'read_receipts': '\u0625\u064A\u0635\u0627\u0644\u0627\u062A \u0627\u0644\u0642\u0631\u0627\u0621\u0629', 'typing_indicators': '\u0645\u0624\u0634\u0631\u0627\u062A \u0627\u0644\u0643\u062A\u0627\u0628\u0629',
      'audio_only_calls_first': '\u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0627\u062A \u0627\u0644\u0635\u0648\u062A\u064A\u0629 \u0623\u0648\u0644\u0627\u064B',
      'voice_note_codec': '\u062A\u0631\u0645\u064A\u0632 \u0627\u0644\u0631\u0633\u0627\u0626\u0644 \u0627\u0644\u0635\u0648\u062A\u064A\u0629',
      'media_cache_subtitle': '\u0627\u0644\u0631\u0633\u0627\u0626\u0644 \u0627\u0644\u0635\u0648\u062A\u064A\u0629 \u0648\u0627\u0644\u0635\u0648\u0631 \u0627\u0644\u0645\u062E\u0632\u0646\u0629', 'media_cache_cleared': '\u062A\u0645 \u0645\u0633\u062D \u0630\u0627\u0643\u0631\u0629 \u0627\u0644\u0648\u0633\u0627\u0626\u0637',
      'light_mode_2g': '\u0648\u0636\u0639 2G \u0627\u0644\u062E\u0641\u064A\u0641',
      'light_mode_2g_subtitle': '\u062A\u062D\u0633\u064A\u0646 \u0627\u0644\u0648\u0633\u0627\u0626\u0637 \u0648\u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0627\u062A \u0644\u0644\u0634\u0628\u0643\u0627\u062A \u0627\u0644\u0636\u0639\u064A\u0641\u0629.',
      'server_region': '\u0645\u0646\u0637\u0642\u0629 \u0627\u0644\u062E\u0627\u062F\u0645',
      'server_region_auto': '\u062A\u0644\u0642\u0627\u0626\u064A', 'server_region_euCentral': '\u0648\u0633\u0637 \u0623\u0648\u0631\u0648\u0628\u0627',
      'server_region_usEast': '\u0634\u0631\u0642 \u0623\u0645\u0631\u064A\u0643\u0627', 'server_region_meSouth': '\u0627\u0644\u0634\u0631\u0642 \u0627\u0644\u0623\u0648\u0633\u0637 / \u0627\u0644\u062C\u0646\u0648\u0628',
      'retry_sync': '\u0625\u0639\u0627\u062F\u0629 \u0627\u0644\u0645\u0632\u0627\u0645\u0646\u0629', 'syncing': '\u062C\u0627\u0631\u064A \u0627\u0644\u0645\u0632\u0627\u0645\u0646\u0629...',
      'no_queued_items': '\u0644\u0627 \u062A\u0648\u062C\u062F \u0639\u0646\u0627\u0635\u0631 \u0641\u064A \u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u0627\u0646\u062A\u0638\u0627\u0631.', 'synced_queue_items': '\u062A\u0645\u062A \u0645\u0632\u0627\u0645\u0646\u0629 {count} \u0639\u0646\u0635\u0631.',
      'auto_translate_chats': '\u062A\u0631\u062C\u0645\u0629 \u062A\u0644\u0642\u0627\u0626\u064A\u0629 \u0644\u0644\u0645\u062D\u0627\u062F\u062B\u0627\u062A', 'high_contrast_text': '\u0646\u0635 \u0639\u0627\u0644\u064A \u0627\u0644\u062A\u0628\u0627\u064A\u0646',
      'top_up_gold': '+50 \u0630\u0647\u0628', 'confirm_before_gold_gifts': '\u0627\u0644\u062A\u0623\u0643\u064A\u062F \u0642\u0628\u0644 \u0625\u0631\u0633\u0627\u0644 \u0647\u062F\u0627\u064A\u0627 \u0627\u0644\u0630\u0647\u0628',
      'hide_online_status': '\u0625\u062E\u0641\u0627\u0621 \u062D\u0627\u0644\u0629 \u0627\u0644\u0627\u062A\u0635\u0627\u0644', 'hide_last_seen': '\u0625\u062E\u0641\u0627\u0621 \u0622\u062E\u0631 \u0638\u0647\u0648\u0631', 'hide_city_location': '\u0625\u062E\u0641\u0627\u0621 \u0645\u0648\u0642\u0639 \u0627\u0644\u0645\u062F\u064A\u0646\u0629',
      'safety_tips_gold_receipts': '\u0646\u0635\u0627\u0626\u062D \u0627\u0644\u0623\u0645\u0627\u0646 \u0648\u0625\u064A\u0635\u0627\u0644\u0627\u062A \u0627\u0644\u0630\u0647\u0628',
      'privacy_and_safety': '\u0627\u0644\u062E\u0635\u0648\u0635\u064A\u0629 \u0648\u0627\u0644\u0623\u0645\u0627\u0646', 'privacy_body': '\u0625\u062F\u0627\u0631\u0629 \u0625\u0639\u062F\u0627\u062F\u0627\u062A \u0627\u0644\u062E\u0635\u0648\u0635\u064A\u0629 \u0648\u0627\u0644\u0623\u0645\u0627\u0646.',
      'help_and_support': '\u0627\u0644\u0645\u0633\u0627\u0639\u062F\u0629 \u0648\u0627\u0644\u062F\u0639\u0645', 'help_body': '\u0627\u062D\u0635\u0644 \u0639\u0644\u0649 \u0627\u0644\u0645\u0633\u0627\u0639\u062F\u0629 \u0623\u0648 \u062A\u0648\u0627\u0635\u0644 \u0645\u0639 \u0627\u0644\u062F\u0639\u0645.',
      'sign_out': '\u062A\u0633\u062C\u064A\u0644 \u0627\u0644\u062E\u0631\u0648\u062C', 'sign_out_title': '\u062A\u0633\u062C\u064A\u0644 \u0627\u0644\u062E\u0631\u0648\u062C',
      'sign_out_body': '\u0647\u0644 \u062A\u0631\u064A\u062F \u062A\u0633\u062C\u064A\u0644 \u0627\u0644\u062E\u0631\u0648\u062C \u0645\u0646 \u062D\u0633\u0627\u0628\u0643 \u0639\u0644\u0649 \u0647\u0630\u0627 \u0627\u0644\u062C\u0647\u0627\u0632\u061F', 'signed_out_locally': '\u062A\u0645 \u062A\u0633\u062C\u064A\u0644 \u0627\u0644\u062E\u0631\u0648\u062C \u0645\u062D\u0644\u064A\u0627\u064B.',
      'cancel': '\u0625\u0644\u063A\u0627\u0621', 'clear': '\u0645\u0633\u062D', 'ok': '\u062D\u0633\u0646\u0627\u064B',
    },
  };

  static String starterWelcome(AppLanguage lang) {
    switch (lang) {
      case AppLanguage.amharic:
        return '\u1230\u120B\u121D! \u12C8\u12F0 \u1210\u1260\u123B \u12C8\u122D\u1245 \u12A5\u1295\u12B3\u1295 \u12F0\u1205\u1293 \u1218\u1321\u129D\u1260\u122D\u1362';
      case AppLanguage.tigrinya:
        return '\u1230\u120B\u121D! \u1293\u1265 \u1213\u1260\u123B \u12C8\u122D\u1242 \u1265\u12F0\u1283\u1295 \u1218\u132B\u12A5\u12A9\u121D\u1362';
      case AppLanguage.oromo:
        return 'Nagaa! Gara Habesha Gold baga nagaan dhuftan.';
      case AppLanguage.somali:
        return 'Salaan! Ku soo dhawoow Habesha Gold.';
      case AppLanguage.arabic:
        return '\u0623\u0647\u0644\u0627\u064B! \u0645\u0631\u062D\u0628\u0627\u064B \u0628\u0643 \u0641\u064A \u062D\u0628\u0634\u0627 \u062C\u1648\u0644\u062F.';
      case AppLanguage.english:
      default:
        return 'Selam! Welcome to Habesha Gold.';
    }
  }

  static String starterConnect(AppLanguage lang, String name) {
    switch (lang) {
      case AppLanguage.amharic:
        return '\u1230\u120B\u121D \u1363 \u1218\u1308\u1293\u129E\u1275 \u1260\u1323\u121D \u12F0\u1235 \u12ED\u120B\u120D!';
      case AppLanguage.tigrinya:
        return '\u1230\u120B\u121D \u1363 \u121D\u122D\u12B3\u1265 \u1263\u1205 \u12EC\u1265\u120D!';
      case AppLanguage.oromo:
        return 'Akkam , wal argachuun keenya gammachiisaa dha!';
      case AppLanguage.somali:
        return 'Haye , waa farxad inaan is baranno!';
      case AppLanguage.arabic:
        return '\u0645\u0631\u062D\u0628\u0627\u064B \u1363 \u064A\u0633\u0639\u062F\u0646\u064A \u0627\u0644\u062A\u0648\u1227\u0635\u1644 \u0645\u0639\u0643!';
      case AppLanguage.english:
      default:
        return 'Hey , great to connect!';
    }
  }

  static List<String> chatTemplates(AppLanguage lang) {
    switch (lang) {
      case AppLanguage.amharic:
        return const [
          '\u1230\u120B\u121D! \u12E5\u1294\u12F0\u1275 \u1290\u12CE\u127D?',
          '\u12F0\u1205\u1293 \u1290\u12CE\u127D? \u12E8\u12F6\u121D \u1240\u1295 \u12A5\u1295\u12F0\u1275 \u1290\u12CD?',
          '\u1218\u120D\u12AB\u121D \u1245\u1295!',
          '\u1260\u12F0\u1205\u1293 \u12E5\u1290\u1308\u129B\u129D!',
        ];
      case AppLanguage.tigrinya:
        return const [
          '\u1230\u120B\u121D! \u12A8\u121E\u12ED \u12A0\u1208\u12CE\u121D?',
          '\u12F5\u1283\u1295 \u12F0\u12C9? \u12E8\u121A\u120D\u12A5\u12A8\u1275 \u12A8\u121E\u12ED \u12A3\u1208\u12CE?',
          '\u1235\u1266\u12A5 \u1241\u1295\u12A2!',
          '\u1265\u12F0\u1283\u1295 \u1295\u122D\u12AB\u120B\u1265!',
        ];
      case AppLanguage.oromo:
        return const [
          'Akkam! Nagaa keessanii?',
          'Akkam jirta? Fayyaa keetii?',
          'Oolmaa gaarii! Akkam ooltan?',
          'Baga nagaan dhuftan!',
        ];
      case AppLanguage.somali:
        return const [
          'Salaan! Sidee tahay?',
          'Maalin wanaagsan! Sidee kuu baryaa?',
          'Waa inoo kulan dambe!',
          'Mahadsanid!',
        ];
      case AppLanguage.arabic:
        return const [
          '\u0645\u0631\u062D\u0628\u0627\u064B! \u0643\u064A\u0641 \u062D\u0627\u0644\u0643\u061F',
          '\u064A\u0648\u0645 \u0633\u0639\u064A\u062F! \u0643\u064A\u0641 \u064A\u0633\u064A\u0631 \u064A\u0648\u0645\u0643\u061F',
          '\u0646\u0631\u0627\u0643 \u0642\u0631\u064A\u0628\u0627\u064B!',
          '\u0634\u0643\u0631\u0627\u064B \u0644\u0643!',
        ];
      case AppLanguage.english:
      default:
        return const [
          'Selam! How are you?',
          'Hope your day is going well!',
          'Great catching up with you.',
          'See you soon!',
        ];
    }
  }

  static List<String> amharicSweetTemplates({required bool fromMan}) {
    if (fromMan) {
      return const [
        'ሰላም ቆንጆ፣ እንዴት ነሽ?',
        'ፕሮፋይልሽ በጣም ደስ ይላል!',
        'ፈገግታሽ በጣም ያምራል።',
        'ዛሬ ቀንሽ እንዴት ነበር?',
        'አንድ ቀን ቡና እንጠጣ?',
        'ከአንቺ ጋር ማውራት በጣም ደስ ይላል።',
        'ደህና እደሪ፣ መልካም ሌሊት!',
      ];
    }
    return const [
      'ሰላም፣ እንዴት ነህ?',
      'ፕሮፋይልህ በጣም ደስ ይላል!',
      'ፈገግታህ በጣም ያምራል።',
      'ዛሬ ቀንህ እንዴት ነበር?',
      'አንድ ቀን ቡና እንጠጣ?',
      'ከአንተ ጋር ማውራት በጣም ደስ ይላል።',
      'ደህና እደር፣ መልካም ሌሊት!',
    ];
  }

  static String smartReplyForMessage(String incoming, AppLanguage fallbackLang) {
    final text = incoming.trim();
    final lower = text.toLowerCase();

    final hasEthiopic = RegExp(r'[\u1200-\u137F]').hasMatch(text);
    final hasArabic = RegExp(r'[\u0600-\u06FF]').hasMatch(text);

    if (hasEthiopic) {
      if (text.contains('\u12F0\u1205\u1293') || text.contains('\u1230\u120B\u121D')) {
        return '\u1230\u120B\u121D! \u12A5\u129D\u12F0\u1275 \u1290\u12CE\u127D? \u12E8\u12F6\u121D \u1240\u1295 \u12F0\u1205\u1293 \u1290\u12CD?';
      }
      if (text.contains('\u12A0\u1218\u1238\u120D') || text.contains('\u121A\u12A3\u123D\u1265')) {
        return '\u1260\u12F0\u1205\u1293 \u120A\u1233\u121D\u1265\u120D! \u12A5\u129D\u12F0\u1275 \u1290\u12CE\u127D?';
      }
      return '\u12A5\u122D\u1235\u12CE \u12E8\u1270\u1293\u12A8\u122D\u12CE \u1260\u1233\u1240\u1261 \u12E8\u121A\u12A0\u123D\u1265 \u1290\u12CD\u1362 \u12A5\u129D\u12F0\u1275 \u1290\u12CE\u127D?';
    }

    if (hasArabic) {
      if (text.contains('\u0645\u0631\u062D\u0628') || text.contains('\u0643\u064A\u0641')) {
        return '\u0623\u0647\u0644\u0627\u064B \u0628\u0643! \u0623\u0646\u0627 \u0628\u062E\u064A\u0631\u060C \u0648\u0623\u0646\u062A \u0643\u064A\u0641 \u062D\u0627\u0644\u0643\u061F';
      }
      return '\u0643\u0644\u0627\u0645 \u062C\u0645\u064A\u0644! \u0643\u064A\u0641 \u064A\u0633\u064A\u0631 \u064A\u0648\u0645\u0643\u061F';
    }

    if (lower.contains('akkam') || lower.contains('nagaa')) {
      return 'Nagaa dha! Akkam jirtu? Guyyaan keessan akkam ture?';
    }
    if (lower.contains('salaan') || lower.contains('sidee')) {
      return 'Waan fiican ahay! Adiguna sidee tahay?';
    }
    if (text.isEmpty) {
      switch (fallbackLang) {
        case AppLanguage.amharic:
          return '\u1230\u120B\u121D! \u12A5\u129D\u12F0\u1275 \u1290\u12CE\u127D?';
        case AppLanguage.arabic:
          return '\u0645\u0631\u062D\u0628\u0627\u064B! \u0643\u064A\u0641 \u062D\u1271\u0644\u0643\u061F';
        default:
          return 'Hey! How is your day going?';
      }
    }
    if (lower.contains('how') || lower.contains('hi') || lower.contains('hey') || lower.contains('selam')) {
      return 'Selam! Doing great, thanks for asking ? how is your day going?';
    }
    return 'That is really sweet to hear! Tell me more about your day.';
  }
}