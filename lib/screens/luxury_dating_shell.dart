import 'dart:async';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import '../widgets/explore_photo_card.dart';
import '../widgets/media_surface.dart';
enum AppLanguage {
  amharic('am', 'አማርኛ', false),
  oromo('om', 'Afaan Oromoo', false),
  english('en', 'English', false),
  somali('so', 'Soomaali', false),
  arabic('ar', 'العربية', true);

  const AppLanguage(this.code, this.label, this.isRtl);
  final String code;
  final String label;
  final bool isRtl;
}

enum DatingIntent {
  longTerm('Long-term partner', 'long_term_option', Icons.favorite_rounded),
  shortTermFun('Short-term fun', 'short_fun_option', Icons.celebration_rounded),
  shortOpenLong(
    'Short-term, open to long',
    'short_open_long_option',
    Icons.eco_rounded,
  ),
  longOpenShort(
    'Long-term, open to short',
    'long_open_short_option',
    Icons.autorenew_rounded,
  ),
  newFriends('New friends', 'new_friends_option', Icons.handshake_rounded),
  figuringOut(
    'Still figuring it out',
    'figuring_out_option',
    Icons.psychology_alt_rounded,
  );

  const DatingIntent(this.defaultLabel, this.key, this.icon);
  final String defaultLabel;
  final String key;
  final IconData icon;
}

class DatingMember {
  const DatingMember({
    required this.id,
    required this.name,
    required this.age,
    required this.location,
    required this.distanceLabel,
    required this.isMale,
    required this.bio,
    required this.intent,
    required this.online,
    required this.lastMessage,
    required this.timeLabel,
    this.unreadCount = 0,
  });

  final String id;
  final String name;
  final int age;
  final String location;
  final String distanceLabel;
  final bool isMale;
  final String bio;
  final DatingIntent intent;
  final bool online;
  final String lastMessage;
  final String timeLabel;
  final int unreadCount;
}

class _ChatBubbleItem {
  const _ChatBubbleItem({
    required this.fromMe,
    required this.time,
    this.text,
    this.isVoice = false,
    this.isPhoto = false,
  });

  final bool fromMe;
  final String time;
  final String? text;
  final bool isVoice;
  final bool isPhoto;
}

const List<DatingMember> kInitialMembers = [
  DatingMember(
    id: 'm1',
    name: 'Selamawit Z.',
    age: 25,
    location: 'Addis Ababa, Ethiopia',
    distanceLabel: '2.3 km',
    isMale: false,
    bio: 'Architect & buna lover looking for meaningful connection and weekend art walks.',
    intent: DatingIntent.longTerm,
    online: true,
    lastMessage: 'See you tonight at Bole!',
    timeLabel: 'Now',
    unreadCount: 2,
  ),
  DatingMember(
    id: 'm2',
    name: 'Dawit T.',
    age: 28,
    location: 'Addis Ababa, Ethiopia',
    distanceLabel: '4.1 km',
    isMale: true,
    bio: 'Product designer & runner. Enjoying deep talks, jazz, and Sunday buna.',
    intent: DatingIntent.longOpenShort,
    online: true,
    lastMessage: 'Typing...',
    timeLabel: '2m',
    unreadCount: 1,
  ),
  DatingMember(
    id: 'm3',
    name: 'Hanna B.',
    age: 24,
    location: 'Nairobi, Kenya',
    distanceLabel: '6.5 km',
    isMale: false,
    bio: 'Creative director & traveler bridging East African design and film.',
    intent: DatingIntent.newFriends,
    online: true,
    lastMessage: 'Loved your last story!',
    timeLabel: '5m',
  ),
  DatingMember(
    id: 'm4',
    name: 'Biniyam K.',
    age: 29,
    location: 'Toronto, Canada',
    distanceLabel: '12 km',
    isMale: true,
    bio: 'Software engineer & foodie. Always down for a great espresso or evening call.',
    intent: DatingIntent.longTerm,
    online: false,
    lastMessage: 'Are you free for a quick call?',
    timeLabel: '10m',
  ),
  DatingMember(
    id: 'm5',
    name: 'Rahel M.',
    age: 26,
    location: 'Hawassa, Ethiopia',
    distanceLabel: '8.0 km',
    isMale: false,
    bio: 'Lakeside sunsets, books, and warm hospitality.',
    intent: DatingIntent.shortOpenLong,
    online: true,
    lastMessage: 'Hi Rahel!',
    timeLabel: '14m',
  ),
  DatingMember(
    id: 'm6',
    name: 'Yonas G.',
    age: 27,
    location: 'Bahir Dar, Ethiopia',
    distanceLabel: '5.4 km',
    isMale: true,
    bio: 'Photographer & history buff exploring Blue Nile trails.',
    intent: DatingIntent.figuringOut,
    online: false,
    lastMessage: 'Shared a photo',
    timeLabel: '22m',
  ),
  DatingMember(
    id: 'm7',
    name: 'Makeda A.',
    age: 25,
    location: 'London, UK',
    distanceLabel: '15 km',
    isMale: false,
    bio: 'Fashion stylist & music curator with a soft spot for Ethiopian cinema.',
    intent: DatingIntent.longTerm,
    online: true,
    lastMessage: 'Let us catch up soon',
    timeLabel: '35m',
  ),
  DatingMember(
    id: 'm8',
    name: 'Kaleb D.',
    age: 30,
    location: 'Adama, Ethiopia',
    distanceLabel: '9.2 km',
    isMale: true,
    bio: 'Entrepreneur & weekend cyclist looking for genuine energy.',
    intent: DatingIntent.shortTermFun,
    online: true,
    lastMessage: 'Good morning!',
    timeLabel: '1h',
  ),
  DatingMember(
    id: 'm9',
    name: 'Liya H.',
    age: 23,
    location: 'Dire Dawa, Ethiopia',
    distanceLabel: '7.1 km',
    isMale: false,
    bio: 'Medical researcher & acoustic music lover planning a trip to Addis.',
    intent: DatingIntent.newFriends,
    online: false,
    lastMessage: 'Thanks for the invite',
    timeLabel: '2h',
  ),
  DatingMember(
    id: 'm10',
    name: 'Tadesse W.',
    age: 31,
    location: 'Washington, DC',
    distanceLabel: '18 km',
    isMale: true,
    bio: 'Policy analyst & vinyl collector. Intentional, calm, and loyal.',
    intent: DatingIntent.longTerm,
    online: true,
    lastMessage: 'Just landed in town',
    timeLabel: '3h',
  ),
  DatingMember(
    id: 'm11',
    name: 'Ayantu O.',
    age: 26,
    location: 'Finfinne / Addis Ababa',
    distanceLabel: '3.0 km',
    isMale: false,
    bio: 'Cultural storyteller & wellness coach celebrating Oromo heritage.',
    intent: DatingIntent.shortOpenLong,
    online: true,
    lastMessage: 'Nagaa! How is your day?',
    timeLabel: '4h',
  ),
  DatingMember(
    id: 'm12',
    name: 'Roba G.',
    age: 28,
    location: 'Bishoftu, Ethiopia',
    distanceLabel: '11 km',
    isMale: true,
    bio: 'Resort architect & coffee roaster. Easygoing and adventurous.',
    intent: DatingIntent.longOpenShort,
    online: false,
    lastMessage: 'See you around the crater lakes',
    timeLabel: '5h',
  ),
];

class _LocalizedStrings {
  static const Map<AppLanguage, Map<String, String>> _values = {
    AppLanguage.amharic: {
      'diaspora_banner': 'ዲያስፖራ ማገናኛ · አሜሪካ · ካናዳ · ኢትዮጵያ',
      'what_brings_you': 'ምን እዚህ አመጣዎት?',
      'intent_subtitle': 'ቢቀየር ምንም ችግር የለውም። ለሁሉም የሚሆን ነገር አለ',
      'next': 'ቀጣይ',
      'long_term_option': 'የረጅም ጊዜ አጋር',
      'short_fun_option': 'የአጭር ጊዜ ደስታ',
      'short_open_long_option': 'የአጭር ጊዜ፣ ለረጅም ክፍት',
      'long_open_short_option': 'የረጅም ጊዜ፣ ለአጭር ክፍት',
      'new_friends_option': 'አዲስ ጓደኞች',
      'figuring_out_option': 'ገና በማወቅ ላይ',
      'welcome_explore': 'እንኳን ወደ ኤክስፕሎር በደህና መጡ',
      'long_term': 'የረጅም ጊዜ አጋር',
      'goal_driven': 'ዓላማ ያለው ፍቅር',
      'view_all': 'ሁሉንም ይመልከቱ',
      'serious_daters': 'ቁርጠኛ ተዋዋዮች',
      'free_tonight': 'ዛሬ ምሽት ነፃ',
      'new_friend': 'አዲስ ጓደኛ',
      'active': 'ንቁ',
      'members_grid': 'አባላት',
      'gift': 'ስጦታ',
      'watch': 'ይመልከቱ',
      'chat': 'ውይይት',
      'voice': 'ድምፅ',
      'video': 'ቪዲዮ',
      'home': 'መነሻ',
      'explore': 'ያስሱ',
      'likes': 'መውደዶች',
      'chats': 'መልዕክቶች',
      'profile': 'መገለጫ',
      'bio': 'ስለ እኔ',
      'intent': 'ዓላማ',
      'start_voice': 'የድምፅ ጥሪ ይጀምሩ',
      'start_video': 'የቪዲዮ ጥሪ ይጀምሩ',
      'open_chat': 'ውይይት ይክፈቱ',
      'messages': 'መልዕክቶች',
      'search': 'ፈልግ',
      'message_hint': 'መልዕክት ይጻፉ...',
      'settings': 'ቅንብሮች',
      'buna_invite': 'የቡና ግብዣ ላክ',
      'buna_ritual': 'የቡና ስነ-ስርዓት · ቤተሰብ እና ፍቅር',
    },
    AppLanguage.oromo: {
      'diaspora_banner': 'Diaspora wal qunnamsiisuu · US · Canada · Ethiopia',
      'what_brings_you': 'Maaltu asitti si fide?',
      'intent_subtitle':
          'Yoo jijjiirame rakkoon hin jiru. Nama hundumaaf wanti jiru jira',
      'next': 'Itti aanu',
      'long_term_option': 'Hiriyaa yeroo dheeraa',
      'short_fun_option': 'Bashannana yeroo gabaabaa',
      'short_open_long_option': 'Yeroo gabaabaa, isa dheeraaf banaa',
      'long_open_short_option': 'Yeroo dheeraa, isa gabaabaaf banaa',
      'new_friends_option': 'Hiriyyoota haaraa',
      'figuring_out_option': 'Amma iyyuu hubachaa jira',
      'welcome_explore': 'Baga gara Explore dhuftan',
      'long_term': 'Hiriyaa yeroo dheeraa',
      'goal_driven': 'Walitti dhufeenya kaayyoo qabu',
      'view_all': 'Hunda ilaali',
      'serious_daters': 'Kan dhimma qabeessa ta’an',
      'free_tonight': 'Halkan kana bilisa',
      'new_friend': 'Hiriyyaa haaraa',
      'active': 'Jira',
      'members_grid': 'Miseensota',
      'gift': 'KenAddress',
      'watch': 'Daaw’adhu',
      'chat': 'Haasa’i',
      'voice': 'Sagalee',
      'video': 'Viidiyoo',
      'home': 'Mana',
      'explore': 'Sakatta’i',
      'likes': 'Jaallataman',
      'chats': 'Ergaa',
      'profile': 'Piroofaayilii',
      'bio': 'Waa’ee koo',
      'intent': 'Kaayyoo',
      'start_voice': 'Bilbila sagalee jalqabi',
      'start_video': 'Bilbila viidiyoo jalqabi',
      'open_chat': 'Haasawa bani',
      'messages': 'Ergaawwan',
      'search': 'Barbaadi',
      'message_hint': 'Ergaa barreessi...',
      'settings': 'Qindaa’ina',
      'buna_invite': 'Afeerraa Buna Ergi',
      'buna_ritual': 'Sirna Buna · Walitti dhufeenya',
    },
    AppLanguage.english: {
      'diaspora_banner': 'Diaspora connecting · US · Canada · Ethiopia',
      'what_brings_you': 'What brings you here?',
      'intent_subtitle':
          'All good if it changes. There’s something for everyone',
      'next': 'Next',
      'long_term_option': 'Long-term partner',
      'short_fun_option': 'Short-term fun',
      'short_open_long_option': 'Short-term, open to long',
      'long_open_short_option': 'Long-term, open to short',
      'new_friends_option': 'New friends',
      'figuring_out_option': 'Still figuring it out',
      'welcome_explore': 'Welcome to Explor',
      'long_term': 'Long-term partner',
      'goal_driven': 'goal- driven dating',
      'view_all': 'View all',
      'serious_daters': 'Serious Daters',
      'free_tonight': 'Free tonight',
      'new_friend': 'New friend',
      'active': 'Active',
      'members_grid': 'Members',
      'gift': 'Gift',
      'watch': 'Watch',
      'chat': 'Chat',
      'voice': 'Voice',
      'video': 'Video',
      'home': 'Home',
      'explore': 'Explore',
      'likes': 'Likes',
      'chats': 'Chats',
      'profile': 'Profile',
      'bio': 'About',
      'intent': 'Looking for',
      'start_voice': 'Start Voice Call',
      'start_video': 'Start Video Call',
      'open_chat': 'Open Thread',
      'messages': 'Messages',
      'search': 'Search',
      'message_hint': 'Message',
      'settings': 'Settings',
      'buna_invite': 'Send Buna Invite',
      'buna_ritual': 'Buna Ceremony · Warmth & Connection',
    },
    AppLanguage.somali: {
      'diaspora_banner': 'Qurba-joog isku xidha · US · Canada · Ethiopia',
      'what_brings_you': 'Maxaa ku keenay halkan?',
      'intent_subtitle':
          'Waa caadi haddii ay isbeddesho. Qof walba wax baa u yaalla',
      'next': 'Xiga',
      'long_term_option': 'Lammaane waqti dheer ah',
      'short_fun_option': 'Madadaalo waqti gaaban',
      'short_open_long_option': 'Waqti gaaban, u furan mid dheer',
      'long_open_short_option': 'Waqti dheer, u furan mid gaaban',
      'new_friends_option': 'Saaxiibo cusub',
      'figuring_out_option': 'Weli waan ka fikirayaa',
      'welcome_explore': 'Ku soo dhawoow Explore',
      'long_term': 'Lammaane waqti dheer ah',
      'goal_driven': 'Shukaansi ujeeddo leh',
      'view_all': 'Eeg dhammaan',
      'serious_daters': 'Dadka dhabta ah',
      'free_tonight': 'Caawa bannaan',
      'new_friend': 'Saaxiib cusub',
      'active': 'Firfircoon',
      'members_grid': 'Xubnaha',
      'gift': 'Hadyad',
      'watch': 'Daawo',
      'chat': 'Sheeko',
      'voice': 'Cod',
      'video': 'Muuqaal',
      'home': 'Hoyga',
      'explore': 'Baadh',
      'likes': 'Laga helay',
      'chats': 'Fariimaha',
      'profile': 'Xogta',
      'bio': 'Faahfaahin',
      'intent': 'Ujeeddo',
      'start_voice': 'Bilow Wicitaan Cod',
      'start_video': 'Bilow Wicitaan Muuqaal',
      'open_chat': 'Fur Sheekada',
      'messages': 'Fariimaha',
      'search': 'Raadi',
      'message_hint': 'Qor fariin...',
      'settings': 'Dejinta',
      'buna_invite': 'Dir Martiqaad Buna',
      'buna_ritual': 'Munaasabadda Buna · Xiriir',
    },
    AppLanguage.arabic: {
      'diaspora_banner': 'ربط المغتربين · أمريكا · كندا · إثيوبيا',
      'what_brings_you': 'ما الذي أتى بك إلى هنا؟',
      'intent_subtitle': 'لا بأس إذا تغيّر الأمر. هناك ما يناسب الجميع',
      'next': 'التالي',
      'long_term_option': 'شريك طويل الأمد',
      'short_fun_option': 'متعة قصيرة المدى',
      'short_open_long_option': 'قصير المدى، منفتح على طويل',
      'long_open_short_option': 'طويل المدى، منفتح على قصير',
      'new_friends_option': 'أصدقاء جدد',
      'figuring_out_option': 'ما زلت أستكشف',
      'welcome_explore': 'مرحبًا بك في إكسبلور',
      'long_term': 'شريك طويل الأمد',
      'goal_driven': 'تعارف قائم على الهدف',
      'view_all': 'عرض الكل',
      'serious_daters': 'الجاديون في التعارف',
      'free_tonight': 'متاح الليلة',
      'new_friend': 'صديق جديد',
      'active': 'نشط',
      'members_grid': 'الأعضاء',
      'gift': 'هدية',
      'watch': 'مشاهدة',
      'chat': 'دردشة',
      'voice': 'صوتي',
      'video': 'فيديو',
      'home': 'الرئيسية',
      'explore': 'استكشف',
      'likes': 'الإعجابات',
      'chats': 'المحادثات',
      'profile': 'الملف',
      'bio': 'نبذة',
      'intent': 'الهدف',
      'start_voice': 'بدء مكالمة صوتية',
      'start_video': 'بدء مكالمة فيديو',
      'open_chat': 'فتح المحادثة',
      'messages': 'الرسائل',
      'search': 'بحث',
      'message_hint': 'اكتب رسالة...',
      'settings': 'الإعدادات',
      'buna_invite': 'إرسال دعوة قهوة',
      'buna_ritual': 'جلسة القهوة · تواصل ومحبة',
    },
  };

  static String of(AppLanguage lang, String key) {
    return _values[lang]?[key] ?? _values[AppLanguage.english]![key]!;
  }
}

class LuxuryDatingShell extends StatefulWidget {
  const LuxuryDatingShell({super.key});

  @override
  State<LuxuryDatingShell> createState() => _LuxuryDatingShellState();
}

class LuxuryAssets {
  static const String appIcon =
      'assets/icon/86e08bf9-5891-40d5-88c9-99772da8e2af.png';

 static const List<String> memberPortraits = [
  'assets/images/ethiopian_farm_couple_vertical.jpg',
  ];

  static String portraitForIndex(int index) {
    if (memberPortraits.isEmpty) return appIcon;
    return memberPortraits[index % memberPortraits.length];
  }

  static Widget avatar(
    String assetPath, {
    required double size,
    BoxFit fit = BoxFit.cover,
  }) {
    return ClipOval(
      child: Image.asset(
        assetPath,
        width: size,
        height: size,
        fit: fit,
       errorBuilder: (context, error, stackTrace) => Container(
          width: size,
          height: size,
          color: Colors.white12,
          child: const Icon(Icons.person_rounded, color: Colors.white70),
        ),
      ),
    );
  }
}

class _LuxuryDatingShellState extends State<LuxuryDatingShell> {
  static const Color kBgOuter = Color(0xFF0A0209);
  static const Color kBgDeep = Color(0xFF140511);
  static const Color kCardPlum = Color(0xFF280B22);
  static const Color kCardPlumLight = Color(0xFF3A1232);
  static const Color kGoldChampagne = Color(0xFFF3CFA0);
  static const Color kHabeshaGold = Color(0xFFD4A038);
  static const Color kRoseGold = Color(0xFFE5989B);
  static const Color kAccentPink = Color(0xFFFF4D79);

  int _navIndex = 0;
  int _spotlightIndex = 0;
  int _storySegment = 0;
  AppLanguage _language = AppLanguage.english;
  final DatingIntent _selectedIntent = DatingIntent.longTerm;
  String _searchQuery = '';
  
  DatingMember? _selectedChatMember;
  DatingMember? _activeCallMember;
  bool _isVideoCall = false;
  bool _isMuted = false;
  bool _isCameraOff = false;
  bool _isSharingScreen = false;
  int _callSeconds = 20;
  Timer? _callTimer;
  CameraController? _cameraController;
  bool _cameraReady = false;

  Future<void> _initWebCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;

      final controller = CameraController(
        cameras.first,
        ResolutionPreset.medium,
        enableAudio: !_isMuted,
      );
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _cameraController = controller;
        _cameraReady = true;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _cameraReady = false);
    }
  }

  Future<void> _disposeWebCamera() async {
    final controller = _cameraController;
    _cameraController = null;
    _cameraReady = false;
    await controller?.dispose();
  }

  final TextEditingController _messageController = TextEditingController();
  final Map<String, List<_ChatBubbleItem>> _threads = {
    'm1': [
      const _ChatBubbleItem(
        fromMe: false,
        time: '10:15 AM',
        text: 'Hey! How are you doing today?',
      ),
      const _ChatBubbleItem(
        fromMe: true,
        time: '10:16 AM',
        text: 'I am good! Just finished work. What about you?',
      ),
      const _ChatBubbleItem(
        fromMe: false,
        time: '10:18 AM',
        text: 'Same here, was a busy day. Want to catch up?',
      ),
      const _ChatBubbleItem(fromMe: true, time: '10:21 AM', isVoice: true),
      const _ChatBubbleItem(fromMe: false, time: '10:21 AM', isPhoto: true),
      const _ChatBubbleItem(
        fromMe: true,
        time: '10:22 AM',
        text: 'Looks nice, very good!',
      ),
      const _ChatBubbleItem(fromMe: false, time: '10:22 AM', text: 'Thanks!'),
    ],
  };

  String _t(String key) => _LocalizedStrings.of(_language, key);

  @override
  void dispose() {
    _callTimer?.cancel();
    _messageController.dispose();
    super.dispose();
  }

  DatingMember get _spotlightMember =>
      kInitialMembers[_spotlightIndex % kInitialMembers.length];

  void _nextSpotlight() {
    setState(() {
      _spotlightIndex = (_spotlightIndex + 1) % kInitialMembers.length;
      _storySegment = 0;
    });
  }

  void _prevSpotlight() {
    setState(() {
      _spotlightIndex =
          (_spotlightIndex - 1 + kInitialMembers.length) %
          kInitialMembers.length;
      _storySegment = 0;
    });
  }

  void _openSettingsMenu() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: kCardPlum,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Icon(
                    Icons.coffee_rounded,
                    color: kGoldChampagne,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _t('settings'),
                    style: const TextStyle(
                      color: kGoldChampagne,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.favorite_rounded, color: kAccentPink),
                title: Text(
                  _t('what_brings_you'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  _t(_selectedIntent.key),
                  style: const TextStyle(color: kGoldChampagne, fontSize: 12),
                ),
                onTap: () {
                  Navigator.pop(sheetCtx);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.explore_rounded,
                  color: kGoldChampagne,
                ),
                title: Text(
                  _t('explore'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  _t('goal_driven'),
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
                onTap: () {
                  Navigator.pop(sheetCtx);
                  setState(() {
                    _navIndex = 1;
                  });
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.coffee_rounded, color: kHabeshaGold),
                title: Text(
                  _t('buna_invite'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: const Text(
                  'Addis Ababa · US · Canada · Ethiopia',
                  style: TextStyle(color: Colors.white60, fontSize: 12),
                ),
                onTap: () {
                  Navigator.pop(sheetCtx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(_t('buna_invite')),
                      backgroundColor: kCardPlumLight,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _memberPortrait(DatingMember member, {double size = 48}) {
    final initials = member.name
        .split(' ')
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0].toUpperCase())
        .join();

    final gradientColors = member.isMale
        ? const [Color(0xFF3A1D4D), Color(0xFF1A1026)]
        : const [Color(0xFF5A1E4A), Color(0xFF21102A)];

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(size * 0.28),
        border: Border.all(
          color: const Color(0xFFFF4D94).withValues(alpha: 0.55),
          width: 1.3,
        ),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            member.isMale ? Icons.face_6_rounded : Icons.face_3_rounded,
            color: const Color(0xFFFF85B8),
            size: size * 0.36,
          ),
          Text(
            initials,
            style: TextStyle(
              color: Colors.white,
              fontSize: (size * 0.22).clamp(9, 14),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  void _startCall(DatingMember member, {required bool video}) {
    _callTimer?.cancel();
    setState(() {
      _activeCallMember = member;
      _isVideoCall = video;
      _isMuted = false;
      _isCameraOff = !video;
      _isSharingScreen = false;
      _callSeconds = 0;
    });
    if (video) {
      _initWebCamera();
    }
    _callTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _activeCallMember == null) return;
      setState(() => _callSeconds += 1);
    });
  }

 

  void _openConversation(DatingMember member) {
    _threads.putIfAbsent(
      member.id,
      () => [
        _ChatBubbleItem(
          fromMe: false,
          time: '10:15 AM',
          text: member.lastMessage,
        ),
      ],
    );
    setState(() {
      _selectedChatMember = member;
      _navIndex = 3;
    });
  }

  void _openMemberProfile(DatingMember member) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: kCardPlum,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _memberPortrait(member, size: 78),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${member.name}, ${member.age}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              color: kGoldChampagne,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                member.location,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: kCardPlumLight,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: kGoldChampagne.withValues(alpha: 0.45),
                            ),
                          ),
                          child: Text(
                            '${_t('intent')}: ${_t(member.intent.key)}',
                            style: const TextStyle(
                              color: kGoldChampagne,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                _t('bio'),
                style: const TextStyle(
                  color: kGoldChampagne,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                member.bio,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(sheetCtx);
                        _startCall(member, video: false);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: kGoldChampagne,
                        side: BorderSide(
                          color: kGoldChampagne.withValues(alpha: 0.45),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      icon: const Icon(Icons.call_rounded, size: 18),
                      label: Text(_t('start_voice')),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        Navigator.pop(sheetCtx);
                        _startCall(member, video: true);
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: kAccentPink,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      icon: const Icon(Icons.videocam_rounded, size: 18),
                      label: Text(_t('start_video')),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pop(sheetCtx);
                    _openConversation(member);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: kCardPlumLight,
                    foregroundColor: kGoldChampagne,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  icon: const Icon(Icons.chat_bubble_rounded, size: 18),
                  label: Text(_t('open_chat')),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showGiftDialog() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: kCardPlum,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        final gifts = [
          ('Habesha Buna', Icons.coffee_rounded),
          ('Golden Rose', Icons.local_florist_rounded),
          ('Royal Crown', Icons.workspace_premium_rounded),
          ('Diamond Spark', Icons.diamond_rounded),
        ];
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _t('gift'),
                style: const TextStyle(
                  color: kGoldChampagne,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.6,
                children: gifts.map((g) {
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${g.$1} sent!'),
                          backgroundColor: kCardPlumLight,
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: kCardPlumLight,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: kGoldChampagne.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(g.$2, color: kGoldChampagne, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              g.$1,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBunaAccentStrip(DatingMember target) {
    return GestureDetector(
      onTap: _showGiftDialog,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF4A2A0E), Color(0xFF280B22)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: kGoldChampagne.withValues(alpha: 0.35)),
        ),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: kHabeshaGold.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.coffee_rounded,
                color: kGoldChampagne,
                size: 17,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _t('buna_ritual'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: kGoldChampagne,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            InkWell(
              onTap: () => _startCall(target, video: true),
              child: const Icon(
                Icons.videocam_rounded,
                color: kAccentPink,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }

 
  Widget _buildDiasporaBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [kHabeshaGold.withValues(alpha: 0.28), kCardPlumLight],
        ),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: kGoldChampagne.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.coffee_rounded, color: kGoldChampagne, size: 15),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              _t('diaspora_banner'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: kGoldChampagne,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageMenu() {
    return PopupMenuButton<AppLanguage>(
      initialValue: _language,
      color: kCardPlum,
      onSelected: (lang) => setState(() => _language = lang),
      itemBuilder: (_) => AppLanguage.values
          .map(
            (lang) => PopupMenuItem<AppLanguage>(
              value: lang,
              child: Text(
                lang.label,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          )
          .toList(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: kCardPlum,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: kGoldChampagne.withValues(alpha: 0.35)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.language_rounded, color: kGoldChampagne, size: 14),
            const SizedBox(width: 4),
            Text(
              _language.label,
              style: const TextStyle(
                color: kGoldChampagne,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeScreen() {
    final current = _spotlightMember;

    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 24),
      children: [
        _buildDiasporaBanner(),
        const SizedBox(height: 12),
        Row(
          children: [
            GestureDetector(
              onTap: () => _openMemberProfile(current),
              child: _memberPortrait(current, size: 42),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Jenny Wilson',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: kGoldChampagne,
                        size: 12,
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          '${current.location} · #${_spotlightIndex + 1}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            _buildLanguageMenu(),
            const SizedBox(width: 6),
            _topRoundIconButton(
              icon: Icons.tune_rounded,
            onTap: () {},
            ),
            const SizedBox(width: 6),
            _topRoundIconButton(
              icon: Icons.bolt_rounded,
              iconColor: kGoldChampagne,
              onTap: () => _startCall(current, video: true),
            ),
          ],
        ),
        SizedBox(
          height: 360,
          child: MediaSurface(
            imageUrl: LuxuryAssets.portraitForIndex(_spotlightIndex),
            fallbackLabel: current.name,
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              children: [
                Positioned.fill(
                  child: IgnorePointer(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: kGoldChampagne.withValues(alpha: 0.48),
                          width: 1.3,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 14,
                  right: 14,
                  child: Row(
                    children: List.generate(5, (i) {
                      final active = i <= _storySegment;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _storySegment = i),
                          child: Container(
                            height: 3,
                            margin: EdgeInsets.only(right: i == 4 ? 0 : 5),
                            decoration: BoxDecoration(
                              color: active
                                  ? kGoldChampagne
                                  : Colors.white.withValues(alpha: 0.25),
                              borderRadius: BorderRadius.circular(99),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                Center(
                  child: GestureDetector(
                    onTap: () => _openMemberProfile(current),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _memberPortrait(current, size: 112),
                        const SizedBox(height: 10),
                        GestureDetector(
                         onTap: () {},
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: kBgDeep.withValues(alpha: 0.72),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: kHabeshaGold.withValues(alpha: 0.45),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.coffee_rounded,
                                  color: kGoldChampagne,
                                  size: 13,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  _t(current.intent.key),
                                  style: const TextStyle(
                                    color: kGoldChampagne,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 14,
                  right: 14,
                  bottom: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (current.online)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          margin: const EdgeInsets.only(bottom: 6),
                          decoration: BoxDecoration(
                            color: kBgDeep.withValues(alpha: 0.75),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 7,
                                height: 7,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF22C55E),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                _t('active'),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => _openMemberProfile(current),
                              child: Text(
                                '${current.name} ${current.age}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: kBgDeep.withValues(alpha: 0.75),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: kGoldChampagne.withValues(alpha: 0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  color: kGoldChampagne,
                                  size: 12,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  current.distanceLabel,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      GestureDetector(
                        onTap: () => _openMemberProfile(current),
                        child: Text(
                          current.bio,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12.5,
                            height: 1.35,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _cardActionButton(
                            icon: Icons.replay_rounded,
                            color: kRoseGold,
                            size: 42,
                            onTap: _prevSpotlight,
                          ),
                          _cardActionButton(
                            icon: Icons.close_rounded,
                            color: kAccentPink,
                            size: 46,
                            onTap: _nextSpotlight,
                          ),
                          _cardActionButton(
                            icon: Icons.favorite_rounded,
                            color: kAccentPink,
                            bgColor: Colors.white,
                            size: 52,
                            onTap: () => _openMemberProfile(current),
                          ),
                          _cardActionButton(
                            icon: Icons.star_rounded,
                            color: kGoldChampagne,
                            size: 46,
                            onTap: () => _startCall(current, video: true),
                          ),
                          _cardActionButton(
                            icon: Icons.send_rounded,
                            color: kHabeshaGold,
                            size: 42,
                            onTap: () => _openConversation(current),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        _buildBunaAccentStrip(current),
        const SizedBox(height: 10),
        _buildHomeQuickActionRow(current),
        const SizedBox(height: 16),
        _buildCompactMembersGrid(),
      ],
    );
  }

  Widget _buildExploreScreen() {
    final heroMember = kInitialMembers.first;
    final seriousMember = kInitialMembers[1];
    final tonightMember = kInitialMembers[2];
    final friendMember = kInitialMembers[3];

    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 24),
      children: [
        _buildDiasporaBanner(),
        const SizedBox(height: 12),
        Row(
          children: [
            GestureDetector(
              onTap: () => _openMemberProfile(heroMember),
              child: _memberPortrait(heroMember, size: 42),
            ),
           Spacer(),
            _buildLanguageMenu(),
            const SizedBox(width: 6),
            _topRoundIconButton(
              icon: Icons.notifications_none_rounded,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('No new notifications'),
                    backgroundColor: kCardPlumLight,
                  ),
                );
              },
            ),
            const SizedBox(width: 6),
            _topRoundIconButton(
              icon: Icons.chat_bubble_outline_rounded,
              onTap: () => _openConversation(heroMember),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                _t('welcome_explore'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            TextButton(
             onPressed: () {},
              child: Text(
                _t(_selectedIntent.key),
                style: const TextStyle(color: kGoldChampagne, fontSize: 12),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        GestureDetector(
        onTap: () {},
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              height: 170,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF7B4A19),
                    Color(0xFF280922),
                    Color(0xFF140511),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: kGoldChampagne.withValues(alpha: 0.35),
                ),
              ),
              child: Stack(
  fit: StackFit.expand,
  children: [
    Image.asset(
      'assets/images/ethiopian_farm_couple_vertical.jpg',
      fit: BoxFit.cover,
      alignment: Alignment.center,
    ),
    DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withValues(alpha: 0.15),
            Colors.black.withValues(alpha: 0.72),
          ],
        ),
      ),
    ),
    Positioned(
      left: 16,
      right: 16,
      bottom: 14,
      child: Text(
        _t('long_term'),
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  ],
),
            ),
          ),
        ),
        const SizedBox(height: 10),
        _buildBunaAccentStrip(heroMember),
        const SizedBox(height: 10),
        _buildHomeQuickActionRow(heroMember),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _t('goal_driven'),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            GestureDetector(
             onTap: () {},
              child: Text(
                _t('view_all'),
                style: const TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
  height: 196,
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Expanded(
        child: ExplorePhotoCard(
          data: ExploreCardData(
            title: _t('serious_daters'),
            countLabel: '5k',
            assetPath: 'assets/images/ethiopian_farm_couple_vertical.jpg',
            routeName: '/explore/serious',
          ),
          onTap: () => _openMemberProfile(seriousMember),
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          children: [
            Expanded(
              child: ExplorePhotoCard(
                data: ExploreCardData(
                  title: _t('free_tonight'),
                  countLabel: '15k',
                  assetPath: 'assets/images/ethiopian_farm_couple_vertical.jpg',
                  routeName: '/explore/tonight',
                ),
                onTap: () => _openMemberProfile(tonightMember),
              ),
            ),
            const SizedBox(height: 10),
           Expanded(
  child: ExplorePhotoCard(
    data: ExploreCardData(
      title: _t('new_friend'),
      countLabel: '8k',
      assetPath: 'assets/images/ethiopian_farm_couple_vertical.jpg',
      routeName: '/explore/friends',
    ),
    onTap: () => _openMemberProfile(friendMember),
  ),
            ),
          ],
        ),
      ),
    ],
  ),
),
        const SizedBox(height: 16),
        _buildCompactMembersGrid(),
      ],
    );
  }

 Widget _buildLikesScreen() {
  final liked = kInitialMembers.take(8).toList();
  return ListView(
    padding: const EdgeInsets.fromLTRB(14, 10, 14, 24),
    children: [
      _buildDiasporaBanner(),
      const SizedBox(height: 12),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            _t('likes'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          _buildLanguageMenu(),
        ],
      ),
      const SizedBox(height: 12),
      _buildCompactMembersGrid(),
      const SizedBox(height: 14),
      ...liked.map(
        (m) => ListTile(
          contentPadding: const EdgeInsets.symmetric(vertical: 2),
          onTap: () => _openMemberProfile(m),
          leading: _memberPortrait(m, size: 42),
    title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${m.name}, ${m.age}',
              style: const TextStyle(color: Colors.white, fontSize: 13.5),
            ),
            Text(
              m.location,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.72),
                fontSize: 12,
              ),
            ),
          ],
        ),
        
        trailing: IconButton(
          onPressed: () => _startCall(m, video: true),
          icon: const Icon(Icons.videocam_rounded, color: kAccentPink),
        ),
      ),
    ),
  ],
);
 }
 

  Widget _buildProfileScreen() {
    final me = kInitialMembers.first;
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 24),
      children: [
        _buildDiasporaBanner(),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _t('profile'),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            Row(
              children: [
                _buildLanguageMenu(),
                const SizedBox(width: 6),
                _topRoundIconButton(
                  icon: Icons.more_vert_rounded,
                  onTap: _openSettingsMenu,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: kCardPlum,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: kGoldChampagne.withValues(alpha: 0.35)),
          ),
          child: Column(
            children: [
              _memberPortrait(me, size: 78),
              const SizedBox(height: 10),
              const Text(
                'Jenny Wilson',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Addis Ababa · US · Canada · Ethiopia',
                style: TextStyle(color: kGoldChampagne, fontSize: 12),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
               onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: kGoldChampagne,
                  side: BorderSide(
                    color: kGoldChampagne.withValues(alpha: 0.45),
                  ),
                ),
                icon: Icon(_selectedIntent.icon, size: 16),
                label: Text('${_t('intent')}: ${_t(_selectedIntent.key)}'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _buildBunaAccentStrip(me),
        const SizedBox(height: 12),
        _buildHomeQuickActionRow(me),
        const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _exploreGoalCard(
                  title: 'Serious Dating',
                  countLabel: 'Diaspora Matches',
                  height: 92,
                  colors: const [Color(0xFF2B231D), Color(0xFF5A3E24)],
                  onTap: () {
                    // TODO: Filter or navigate to serious-intent matches.
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _exploreGoalCard(
                  title: 'Community Circles',
                  countLabel: 'Local & Global',
                  height: 92,
                  colors: const [Color(0xFF1F2A24), Color(0xFF355645)],
                  onTap: () {
                    // TODO: Filter or navigate to community/friend circles.
                  },
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _exploreGoalCard({
    required String title,
    required String countLabel,
    required double height,
    required List<Color> colors,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Container(
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: kGoldChampagne.withValues(alpha: 0.28)),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.person_outline_rounded,
                        color: kGoldChampagne,
                        size: 11,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        countLabel,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: kGoldChampagne,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.north_east_rounded,
                    color: kBgDeep,
                    size: 13,
                  ),
                ),
              ),
              Positioned(
                left: 10,
                right: 10,
                bottom: 10,
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHomeQuickActionRow(DatingMember target) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _homeActionChip(
            icon: Icons.card_giftcard_rounded,
            label: _t('gift'),
            accent: kGoldChampagne,
            onTap: _showGiftDialog,
          ),
          const SizedBox(width: 7),
          _homeActionChip(
            icon: Icons.coffee_rounded,
            label: _t('watch'),
            accent: kHabeshaGold,
            onTap: () => _startCall(target, video: true),
          ),
          const SizedBox(width: 7),
          _homeActionChip(
            icon: Icons.chat_bubble_rounded,
            label: _t('chat'),
            accent: Colors.white,
            onTap: () => _openConversation(target),
          ),
          const SizedBox(width: 7),
          _homeActionChip(
            icon: Icons.call_rounded,
            label: _t('voice'),
            accent: kGoldChampagne,
            onTap: () => _startCall(target, video: false),
          ),
          const SizedBox(width: 7),
          _homeActionChip(
            icon: Icons.videocam_rounded,
            label: _t('video'),
            accent: kAccentPink,
            onTap: () => _startCall(target, video: true),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactMembersGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _t('members_grid'),
              style: const TextStyle(
                color: kGoldChampagne,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '${kInitialMembers.length}',
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: kInitialMembers.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (_, idx) {
            final member = kInitialMembers[idx];
            return Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: kCardPlum,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: kGoldChampagne.withValues(alpha: 0.25),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => _openMemberProfile(member),
                    child: Stack(
                      children: [
                        _memberPortrait(member, size: 46),
                        if (member.online)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 9,
                              height: 9,
                              decoration: BoxDecoration(
                                color: const Color(0xFF22C55E),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: kCardPlum,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: () => _openMemberProfile(member),
                    child: Text(
                      member.name.split(' ').first,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () => _startCall(member, video: false),
                        child: const Padding(
                          padding: EdgeInsets.all(2),
                          child: Icon(
                            Icons.call_rounded,
                            size: 13,
                            color: kGoldChampagne,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () => _startCall(member, video: true),
                        child: const Padding(
                          padding: EdgeInsets.all(2),
                          child: Icon(
                            Icons.videocam_rounded,
                            size: 13,
                            color: kAccentPink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _topRoundIconButton({
    required IconData icon,
    required VoidCallback onTap,
    Color iconColor = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: kCardPlum,
          shape: BoxShape.circle,
          border: Border.all(color: kGoldChampagne.withValues(alpha: 0.25)),
        ),
        child: Icon(icon, color: iconColor, size: 17),
      ),
    );
  }

  Widget _cardActionButton({
    required IconData icon,
    required Color color,
    required double size,
    required VoidCallback onTap,
    Color bgColor = const Color(0xFF23081E),
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
          border: Border.all(color: kGoldChampagne.withValues(alpha: 0.28)),
        ),
        child: Icon(icon, color: color, size: size * 0.48),
      ),
    );
  }

  Widget _homeActionChip({
    required IconData icon,
    required String label,
    required Color accent,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: kCardPlum,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: accent.withValues(alpha: 0.4)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: accent),
            const SizedBox(width: 5),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessagesScreen() {
    final activeChat = _selectedChatMember;
    if (activeChat != null) {
      return _buildChatThreadScreen(activeChat);
    }

    final filtered = kInitialMembers.where((m) {
      if (_searchQuery.trim().isEmpty) return true;
      return m.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          m.location.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 24),
      children: [
        _buildDiasporaBanner(),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _topRoundIconButton(
              icon: Icons.chevron_left_rounded,
              onTap: () => setState(() => _navIndex = 0),
            ),
    Expanded(
              child: Column(
                children: [
                  Text(
                    _t('messages'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
            Text(
              'Addis Ababa · Active now',
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white60, fontSize: 11.5),
            ),
                ],
              ),
    ),
            Row(
              children: [
                _buildLanguageMenu(),
                const SizedBox(width: 6),
                _topRoundIconButton(
                  icon: Icons.more_vert_rounded,
                  onTap: _openSettingsMenu,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 10),
        TextField(
          onChanged: (val) => setState(() => _searchQuery = val),
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: _t('search'),
            hintStyle: const TextStyle(color: Colors.white54),
            prefixIcon: const Icon(Icons.search_rounded, color: Colors.white54),
            suffixIcon: const Icon(
              Icons.mic_none_rounded,
              color: Colors.white54,
            ),
            filled: true,
            fillColor: kCardPlum,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 74,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: filtered.length + 1,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (_, idx) {
              if (idx == 0) {
                return Column(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: kCardPlumLight,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: kGoldChampagne.withValues(alpha: 0.35),
                        ),
                      ),
                      child: const Icon(
                        Icons.add_rounded,
                        color: kGoldChampagne,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Me',
                      style: TextStyle(color: Colors.white70, fontSize: 10.5),
                    ),
                  ],
                );
              }
              final m = filtered[idx - 1];
              return GestureDetector(
                onTap: () => _openConversation(m),
                child: Column(
                  children: [
                    _memberPortrait(m, size: 48),
                    const SizedBox(height: 4),
                    Text(
                      m.name.split(' ').first,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _t('chat'),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        ...filtered.map((m) {
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 3),
            onTap: () => _openConversation(m),
            leading: GestureDetector(
              onTap: () => _openMemberProfile(m),
              child: _memberPortrait(m, size: 46),
            ),
            title: Text(
              m.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 13.5,
              ),
            ),
            subtitle: Text(
              m.lastMessage,
              style: const TextStyle(color: Colors.white54, fontSize: 11.5),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () => _startCall(m, video: false),
                  icon: const Icon(
                    Icons.call_rounded,
                    color: kGoldChampagne,
                    size: 18,
                  ),
                ),
                IconButton(
                  onPressed: () => _startCall(m, video: true),
                  icon: const Icon(
                    Icons.videocam_rounded,
                    color: kAccentPink,
                    size: 18,
                  ),
                ),
                if (m.unreadCount > 0)
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: kAccentPink,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${m.unreadCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  )
                else
                  Text(
                    m.timeLabel,
                    style: const TextStyle(color: Colors.white38, fontSize: 11),
                  ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildChatThreadScreen(DatingMember member) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              IconButton(
                onPressed: () => setState(() => _selectedChatMember = null),
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  member.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                onPressed: () => _startCall(member, video: false),
                icon: const Icon(Icons.call_outlined, color: Colors.white),
              ),
              IconButton(
                onPressed: () => _startCall(member, video: true),
                icon: const Icon(Icons.videocam_outlined, color: Colors.white),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            children: [
              ...(_threads[member.id] ?? const <_ChatBubbleItem>[]).map(
                (item) => Align(
                  alignment: item.fromMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: item.fromMe
                          ? kAccentPink.withValues(alpha: 0.22)
                          : Colors.white10,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      item.text ?? '',
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: const BoxDecoration(
                    color: kAccentPink,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.thumb_up_rounded,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: _t('message_hint'),
                      hintStyle: const TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.white10,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: kAccentPink,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () {
                      final text = _messageController.text.trim();
                      if (text.isEmpty) return;
                      setState(() {
                        final list = _threads.putIfAbsent(
                          member.id,
                          () => <_ChatBubbleItem>[],
                        );
                        list.add(
                          _ChatBubbleItem(
                            fromMe: true,
                            time: 'Now',
                            text: text,
                          ),
                        );
                        _messageController.clear();
                      });
                    },
                    icon: const Icon(
                      Icons.send_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActiveCallOverlay(DatingMember member) {
    final mins = (_callSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (_callSeconds % 60).toString().padLeft(2, '0');
    final pipMember = kInitialMembers.length > 1 ? kInitialMembers[1] : member;

    return Positioned.fill(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF7A4918), Color(0xFF280922), Color(0xFF0D030B)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _memberPortrait(member, size: 120),
                  const SizedBox(height: 12),
                  Text(
                    _isSharingScreen
                        ? 'Screen Share · $mins:$secs'
                        : '${_isVideoCall ? _t('video') : _t('voice')} · $mins:$secs',
                    style: const TextStyle(
                      color: kGoldChampagne,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 40,
              right: 16,
              child: Container(
                width: 96,
                height: 132,
                decoration: BoxDecoration(
                  color: kCardPlum,
                  border: Border.all(
                    color: kGoldChampagne.withValues(alpha: 0.7),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: _isCameraOff
                      ? const Icon(
                          Icons.videocam_off_rounded,
                          color: Colors.white70,
                          size: 28,
                        )
                      : (_cameraReady && _cameraController != null)
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: FittedBox(
                            fit: BoxFit.cover,
                            child: SizedBox(
                              width:
                                  _cameraController!
                                      .value
                                      .previewSize
                                      ?.height ??
                                  96,
                              height:
                                  _cameraController!.value.previewSize?.width ??
                                  132,
                              child: CameraPreview(_cameraController!),
                            ),
                          ),
                        )
                      : _memberPortrait(pipMember, size: 68),
                ),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 32,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    member.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(36),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _callCircleButton(
                          icon: _isMuted
                              ? Icons.mic_off_rounded
                              : Icons.mic_rounded,
                          active: _isMuted,
                          onTap: () => setState(() => _isMuted = !_isMuted),
                        ),
                        _callCircleButton(
                          icon: _isCameraOff
                              ? Icons.videocam_off_rounded
                              : Icons.videocam_rounded,
                          active: _isCameraOff,
                          onTap: () async {
                            setState(() => _isCameraOff = !_isCameraOff);
                            if (!_isCameraOff && !_cameraReady) {
                              await _initWebCamera();
                            }
                          },
                        ),
                        _callCircleButton(
                          icon: Icons.screen_share_rounded,
                          active: _isSharingScreen,
                          onTap: () => setState(
                            () => _isSharingScreen = !_isSharingScreen,
                          ),
                        ),
                        _callCircleButton(
                          icon: Icons.call_end_rounded,
                          active: true,
                          onTap: () async {
                            _callTimer?.cancel();
                            await _disposeWebCamera();
                            if (!mounted) return;
                            setState(() {
                              _activeCallMember = null;
                              _callSeconds = 0;
                              _isSharingScreen = false;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _callCircleButton({
    required IconData icon,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.white.withValues(alpha: 0.2),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: active ? kBgDeep : Colors.white, size: 22),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeCall = _activeCallMember;

    Widget currentBody;
    if (_selectedChatMember != null) {
      currentBody = _buildChatThreadScreen(_selectedChatMember!);
    } else {
      switch (_navIndex) {
        case 0:
          currentBody = _buildHomeScreen();
          break;
        case 1:
          currentBody = _buildExploreScreen();
          break;
        case 2:
          currentBody = _buildLikesScreen();
          break;
        case 3:
          currentBody = _buildMessagesScreen();
          break;
        case 4:
        default:
          currentBody = _buildProfileScreen();
          break;
      }
    }
    return Container(
      color: kBgOuter,
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 430),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: kBgDeep,
            border: Border.symmetric(
              vertical: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
            ),
          ),

          child: Scaffold(
            backgroundColor: kBgDeep,
            body: Stack(
              children: [
                SafeArea(child: currentBody),
                if (activeCall != null) _buildActiveCallOverlay(activeCall),
              ],
            ),
            bottomNavigationBar: activeCall != null
                ? null
                : BottomNavigationBar(
                    backgroundColor: kBgOuter,
                    type: BottomNavigationBarType.fixed,
                    selectedItemColor: kGoldChampagne,
                    unselectedItemColor: Colors.white54,
                    currentIndex: _navIndex.clamp(0, 4),
                    onTap: (index) => setState(() => _navIndex = index),
                    items: [
                      const BottomNavigationBarItem(
                        icon: Icon(Icons.home_outlined),
                        activeIcon: Icon(Icons.home_rounded),
                        label: 'Home',
                      ),
                      const BottomNavigationBarItem(
                        icon: Icon(Icons.explore_outlined),
                        activeIcon: Icon(Icons.explore_rounded),
                        label: 'Explore',
                      ),
                      const BottomNavigationBarItem(
                        icon: Icon(Icons.favorite_border_rounded),
                        activeIcon: Icon(Icons.favorite_rounded),
                        label: 'Likes',
                      ),
                      BottomNavigationBarItem(
                        icon: const Icon(Icons.chat_bubble_outline_rounded),
                        activeIcon: const Icon(Icons.chat_bubble_rounded),
                        label: _t('chats'),
                      ),
                      BottomNavigationBarItem(
                        icon: const Icon(Icons.person_outline_rounded),
                        activeIcon: const Icon(Icons.person_rounded),
                        label: _t('profile'),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
