import 'package:flutter/material.dart';

import '../services/settings_store.dart';
enum HabeshaChatLanguage {
  amharic('Amharic', isRtl: false),
  afaanOromoo('Afaan Oromoo', isRtl: false),
  english('English', isRtl: false),
  somali('Somali', isRtl: false),
  arabic('Arabic', isRtl: true);

  const HabeshaChatLanguage(this.label, {required this.isRtl});

  final String label;
  final bool isRtl;
}
enum _ChatMenuAction {
  settings,
  wallpaperAndMedia,
  searchInChat,
  muteNotifications,
  clearChat,
  blockOrReport,
}
class HabeshaChatMember {
  const HabeshaChatMember({
    required this.id,
    required this.name,
    required this.age,
    required this.city,
    required this.country,
    required this.bio,
    required this.interests,
    required this.isMale,
    this.isOnline = true,
  this.assetPath = 'assets/images/ethiopian_farm_couple_vertical.jpg',
    
  });

  final String id;
  final String name;
  final int age;
  final String city;
  final String country;
  final String bio;
  final List<String> interests;
  final bool isMale;
  final bool isOnline;
  final String assetPath;
}

enum HabeshaMessageKind { text, voiceNote, gift }

class HabeshaChatMessage {
  const HabeshaChatMessage({
    required this.id,
    required this.senderId,
    required this.isMe,
    required this.timestampLabel,
    required this.kind,
    this.text = '',
    this.voiceDurationSec,
    this.giftLabel,
    this.giftCostGold,
    this.isRead = false,
  });

  final String id;
  final String senderId;
  final bool isMe;
  final String timestampLabel;
  final HabeshaMessageKind kind;
  final String text;
  final int? voiceDurationSec;
  final String? giftLabel;
  final int? giftCostGold;
  final bool isRead;

  HabeshaChatMessage copyWith({bool? isRead}) {
    return HabeshaChatMessage(
      id: id,
      senderId: senderId,
      isMe: isMe,
      timestampLabel: timestampLabel,
      kind: kind,
      text: text,
      voiceDurationSec: voiceDurationSec,
      giftLabel: giftLabel,
      giftCostGold: giftCostGold,
      isRead: isRead ?? this.isRead,
    );
  }
}

class HabeshaGift {
  const HabeshaGift({
    required this.name,
    required this.goldCost,
    required this.icon,
  });

  final String name;
  final int goldCost;
  final IconData icon;
}
class OromoCultureBadge {
  final String id;
  final String label;
  final String emoji;
  final List<int> colors;

  const OromoCultureBadge({
    required this.id,
    required this.label,
    required this.emoji,
    required this.colors,
  });
}

const List<OromoCultureBadge> kOromoCultureBadges = <OromoCultureBadge>[
  OromoCultureBadge(
    id: 'odaa_flag',
    label: 'Alaabaa Oromoo (Odaa)',
    emoji: '🌳',
    colors: <int>[0xFF000000, 0xFFD92B2B, 0xFFFFFFFF],
  ),
  OromoCultureBadge(
    id: 'irreecha',
    label: 'Irreecha / Malka',
    emoji: '🌿',
    colors: <int>[0xFF1B7A43, 0xFFF4C430, 0xFF000000],
  ),
  OromoCultureBadge(
    id: 'buna_qalaa',
    label: 'Buna & Aadaa',
    emoji: '☕',
    colors: <int>[0xFF34183C, 0xFFFFE6C2, 0xFF000000],
  ),
  OromoCultureBadge(
    id: 'gadaa_nagaa',
    label: 'Nagaa Gadaa',
    emoji: '🕊️',
    colors: <int>[0xFFFFFFFF, 0xFF000000, 0xFFD92B2B],
  ),
];
class HabeshaGoldChatScreen extends StatefulWidget {
  const HabeshaGoldChatScreen({
    super.key,
    this.member = const HabeshaChatMember(
      id: 'selam_26',
      name: 'Selam Tadessy',
      age: 26,
      city: 'Addis Ababa',
      country: 'Ethiopia',
      bio: 'Coffee lover, diaspora connector, and weekend vinyl listener.',
      interests: ['Buna Ceremony', 'Ethio-Jazz', 'Travel', 'Film'],
      isMale: false,
      isOnline: true,
    ),
    this.language = HabeshaChatLanguage.english,
    this.initialGoldBalance = 100,
    this.initialMessages,
    this.onVoiceCall,
    this.onVideoCall,
    this.onOpenProfile,
    this.onGoldChanged,
    this.onBack,
  });

  final HabeshaChatMember member;
  final HabeshaChatLanguage language;
  final int initialGoldBalance;
  final List<HabeshaChatMessage>? initialMessages;
  final void Function(HabeshaChatMember member)? onVoiceCall;
  final void Function(HabeshaChatMember member)? onVideoCall;
  final void Function(HabeshaChatMember member)? onOpenProfile;
  final ValueChanged<int>? onGoldChanged;
  final VoidCallback? onBack;
  @override
  State<HabeshaGoldChatScreen> createState() => _HabeshaGoldChatScreenState();
}

class _HabeshaGoldChatScreenState extends State<HabeshaGoldChatScreen> {
  static const Color _bgPlum = Color(0xFF1A0B1E);
  static const Color _surfacePlum = Color(0xFF28122E);
  static const Color _bubbleReceived = Color(0xFF34183C);
  static const Color _champagneGold = Color(0xFFE6C27A);
  static const Color _goldBright = Color(0xFFF3D999);
  static const Color _textMuted = Color(0xFFCBB8D2);

  static const List<String> _quickReplies = <String>[
  // Greetings & Check-ins
  'Akkam! Nagaa keessanii?',
  'Akkam jirta? Fayyaa keetii?',
  'Nagaa bultan! Akkam bultan?',
  'Oolmaa gaarii! Akkam ooltan?',
  'Baga nagaan dhuftan!',
  'Baga wal agarre!',
  'Maal haaraatu jira?',
  'Yeroo gaarii dabarsaa!',

  // Conversation & Warmth
  'Bayyeen gammade!',
  'Galatoomaa! Waaqa haa kennu.',
  'Si yaadeera!',
  'Si jaalladha / Si kabaja.',
  'Dubbiin keessan baay’ee nama gammachiisa.',
  'Eeyyee, sirriidha.',
  'Lakki, amma hin danda’u.',
  'Mee naaf ibsi.',

  // Coffee, Food & Diaspora Life
  'Buna dhugnaa?',
  'Yeroo bunaatti wal arginaa?',
  'Nyaata nyaattanii?',
  'Manaa fi maatii akkam?',
  'Biyya alaatti akkam jira?',
  'Finfinnee / Oromiyaa ni yaaddaa?',
  'Ayyaana gaarii!',
  'Waggaa haaraa gammachuu!',

  // Plans, Calls & Replies
  'Bilbilaan haasofnaa?',
  'Viidiyoo irratti wal arginaa?',
  'Booda sin dubbisa.',
  'Amma hojii irran jira.',
  'Yoom wal argina?',
  'Bakka kamitti wal argina?',
  'Nagaa dhaqaa! Waaqayyo isin haa eegu.',
  'Halkan gaarii! Abjuu gaarii.',
];

static const List<String> _oromoQuickEmojis = <String>[
  '🇪🇹', '☕', '❤️', '🙏', '🤝', '✨', '🎉', '🎶',
  '🌞', '🌙', '💬', '📞', '📹', '🏡', '🌍', '💐',
  '😊', '😂', '🥰', '👏', '🔥', '💯', '👍', '🕊️',
];

  static const List<HabeshaGift> _gifts = <HabeshaGift>[
    HabeshaGift(name: 'Jebena Buna', goldCost: 15, icon: Icons.coffee),
    HabeshaGift(name: 'Gold Rose', goldCost: 25, icon: Icons.local_florist),
    HabeshaGift(name: 'Crown', goldCost: 50, icon: Icons.workspace_premium),
  ];

  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late List<HabeshaChatMessage> _messages;
  late int _goldBalance;
  bool _isRecordingVoice = false;
  int _msgSeq = 0;
  bool _showQuickReplies = false;
  bool _isSearchingChat = false;
bool _isMuted = false;
final TextEditingController _chatSearchController = TextEditingController();
String _chatSearchQuery = '';
  @override
  void initState() {
    super.initState();
    _goldBalance = widget.initialGoldBalance;
    _messages = List<HabeshaChatMessage>.from(
      widget.initialMessages ?? _defaultMessages(),
    );
  }
  @override
void dispose() {
  _inputController.dispose();
  _scrollController.dispose();
  _chatSearchController.dispose();
  super.dispose();
}

  List<HabeshaChatMessage> _defaultMessages() {
    return <HabeshaChatMessage>[
      HabeshaChatMessage(
        id: 'm1',
        senderId: widget.member.id,
        isMe: false,
        timestampLabel: '1:12 PM',
        kind: HabeshaMessageKind.text,
        text: 'Selam! Welcome to Habesha Gold.',
        isRead: true,
      ),
      HabeshaChatMessage(
        id: 'm2',
        senderId: 'me',
        isMe: true,
        timestampLabel: '1:13 PM',
        kind: HabeshaMessageKind.text,
        text: 'Hey ${widget.member.name.split(' ').first}, great to connect!',
        isRead: true,
      ),
    ];
  }

  String _nowLabel() {
    final now = TimeOfDay.now();
    final hour12 = now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour12:$minute $period';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 120,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  void _sendText(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return;

    setState(() {
      _msgSeq += 1;
      _messages.add(
        HabeshaChatMessage(
          id: 'msg_$_msgSeq',
          senderId: 'me',
          isMe: true,
          timestampLabel: _nowLabel(),
          kind: HabeshaMessageKind.text,
          text: trimmed,
          isRead: false,
        ),
      );
      _inputController.clear();
      _showQuickReplies = false;
    });
    _scrollToBottom();
  }

  void _toggleVoiceNote() {
    if (!_isRecordingVoice) {
      setState(() => _isRecordingVoice = true);
      return;
    }

    setState(() {
      _isRecordingVoice = false;
      _msgSeq += 1;
      _messages.add(
        HabeshaChatMessage(
          id: 'voice_$_msgSeq',
          senderId: 'me',
          isMe: true,
          timestampLabel: _nowLabel(),
          kind: HabeshaMessageKind.voiceNote,
          voiceDurationSec: 6,
          isRead: false,
        ),
      );
    });
    _scrollToBottom();
  }
Future<void> _showLowBalancePrompt(int cost, int balance) async {
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: _surfacePlum,
        title: const Text('Not enough Gold', style: TextStyle(color: Colors.white)),
        content: Text(
          'This gift costs $cost Gold, and you currently have $balance Gold.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              SettingsStore.instance.topUpGold(5);
              Navigator.of(dialogContext).pop();
            },
            child: const Text('Add 5 Gold'),
          ),
        ],
      ),
    );
  }
 Future<void> _openGiftSheet() async {
      final selected = await showModalBottomSheet<HabeshaGift>(
        context: context,
        backgroundColor: _surfacePlum,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (sheetContext) {
          return ValueListenableBuilder(
          valueListenable: SettingsStore.instance.state,
            builder: (context, settings, _) {
              final balance = settings.goldBalance;
              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                      children: [
                        const Icon(Icons.card_giftcard, color: _champagneGold),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Send Virtual Gift',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: () => SettingsStore.instance.topUpGold(5),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: _champagneGold),
                            ),
                            child: Text(
                              '$balance Gold',
                              style: const TextStyle(color: _champagneGold),
                            ),
                          ),
                        ),
                      ],
                      ),
                    const SizedBox(height: 8),
                    Row(
                      children: _gifts.map((gift) {
                        final canAfford = balance >= gift.goldCost;
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(14),
                              onTap: canAfford
                                  ? () => Navigator.of(sheetContext).pop(gift)
                                  : () async {
                                      Navigator.of(sheetContext).pop();
                                      if (!mounted) return;
                                    await _showLowBalancePrompt(
                        gift.goldCost,
                        balance,
                      );
                    },
                    child: Ink(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 8,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(gift.icon, color: _champagneGold, size: 22),
                          const SizedBox(height: 4),
                          Text(
                            gift.name,
                            style: const TextStyle(color: Colors.white),
                          ),
                          Text(
                            '${gift.goldCost} Gold',
                            style: TextStyle(
                              color: canAfford
                                  ? _champagneGold
                                  : Colors.white54,
                            ),
                          ),
                   ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
                    ),
        ],
            ),
          ),
        );
      },
    );
  },
 );
   if (selected == null || !mounted) return;
final currentBalance = SettingsStore.instance.state.value.goldBalance;
if (currentBalance < selected.goldCost) {
  await _showLowBalancePrompt(selected.goldCost, currentBalance);
  return;
}

SettingsStore.instance.update(
  (c) => c.copyWith(
    goldBalance: c.goldBalance - selected.goldCost,
    recentReceiptsCount: c.recentReceiptsCount + 1,
  ),
);
setState(() {
  _msgSeq += 1;
  _messages.add(
    HabeshaChatMessage(
      id: 'gift_$_msgSeq',
      senderId: 'me',
      isMe: true,
      timestampLabel: _nowLabel(),
      kind: HabeshaMessageKind.gift,
      giftLabel: selected.name,
      giftCostGold: selected.goldCost,
      isRead: false,
    ),
  );
});
    widget.onGoldChanged?.call(_goldBalance);
    _scrollToBottom();
  }

  Future<void> _openMemberProfile() async {
    if (widget.onOpenProfile != null) {
      widget.onOpenProfile!(widget.member);
      return;
    }

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: _surfacePlum,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        final member = widget.member;
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _SafeMemberAvatar(
                  member: member,
                  radius: 36,
                  borderColor: _champagneGold,
                ),
                const SizedBox(height: 12),
                Text(
                  '${member.name}, ${member.age}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${member.city}, ${member.country}',
                  style: const TextStyle(color: _goldBright, fontSize: 13),
                ),
                const SizedBox(height: 10),
                Text(
                  member.bio,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: _textMuted, fontSize: 13),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  alignment: WrapAlignment.center,
                  children: member.interests
                      .map(
                        (tag) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: _bgPlum,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: _champagneGold.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Text(
                            tag,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _goldBright,
                          side: const BorderSide(color: _champagneGold),
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                          widget.onVoiceCall?.call(member);
                        },
                        icon: const Icon(Icons.call, size: 18),
                        label: const Text('Call'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: _champagneGold,
                          foregroundColor: _bgPlum,
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () => Navigator.of(sheetContext).pop(),
                        icon: const Icon(Icons.chat_bubble, size: 18),
                        label: const Text('Chat'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _goldBright,
                          side: const BorderSide(color: _champagneGold),
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                          _openGiftSheet();
                        },
                        icon: const Icon(Icons.card_giftcard, size: 18),
                        label: const Text('Gift'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBubble(HabeshaChatMessage msg) {
    final isMe = msg.isMe;
    final bubbleColor = isMe ? _champagneGold : _bubbleReceived;
    final textColor = isMe ? _bgPlum : Colors.white;
    final metaColor = isMe ? _bgPlum.withValues(alpha: 0.72) : _textMuted;

    Widget content;
    switch (msg.kind) {
      case HabeshaMessageKind.text:
        content = Text(
          msg.text,
          style: TextStyle(
            color: textColor,
            fontSize: 14,
            height: 1.35,
            fontWeight: isMe ? FontWeight.w500 : FontWeight.w400,
          ),
        );
      case HabeshaMessageKind.voiceNote:
        content = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.graphic_eq, color: textColor, size: 18),
            const SizedBox(width: 6),
            Text(
              'Voice note (${msg.voiceDurationSec ?? 5}s)',
              style: TextStyle(
                color: textColor,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        );
      case HabeshaMessageKind.gift:
        content = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.card_giftcard, color: textColor, size: 18),
            const SizedBox(width: 6),
            Text(
              'Gift: ${msg.giftLabel ?? 'Gold'} (${msg.giftCostGold ?? 0})',
              style: TextStyle(
                color: textColor,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        );
    }

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.76,
        ),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: bubbleColor,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMe ? 16 : 4),
            bottomRight: Radius.circular(isMe ? 4 : 16),
          ),
          border: isMe
              ? null
              : Border.all(color: _champagneGold.withValues(alpha: 0.22)),
        ),
        child: Column(
          crossAxisAlignment:
              isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            content,
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  msg.timestampLabel,
                  style: TextStyle(color: metaColor, fontSize: 10),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    msg.isRead ? Icons.done_all : Icons.done,
                    size: 13,
                    color: msg.isRead ? const Color(0xFF0F5132) : metaColor,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

 Widget _buildOromoEmojiBar() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _oromoQuickEmojis.length,
        separatorBuilder:(_, _) =>const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final emoji = _oromoQuickEmojis[index];
          return InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              final text = _inputController.text;
              final selection = _inputController.selection;
              if (!selection.isValid) {
                _inputController.text = '$text$emoji';
                _inputController.selection = TextSelection.collapsed(
                  offset: _inputController.text.length,
                );
                return;
              }
              final updated = text.replaceRange(
                selection.start,
                selection.end,
                emoji,
              );
              _inputController.value = TextEditingValue(
                text: updated,
                selection: TextSelection.collapsed(
                  offset: selection.start + emoji.length,
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: _surfacePlum,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _champagneGold.withValues(alpha: 0.35)),
              ),
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 18)),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildOromoCultureStrip() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: kOromoCultureBadges.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final badge = kOromoCultureBadges[index];
          return InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: () {
              final current = _inputController.text.trim();
              final next = current.isEmpty
                  ? '${badge.emoji} ${badge.label}'
                  : '$current ${badge.emoji}';
              _inputController.text = next;
              _inputController.selection = TextSelection.collapsed(
                offset: _inputController.text.length,
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: Colors.white24),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: badge.colors.map((c) => Color(c)).toList(),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(badge.emoji, style: const TextStyle(fontSize: 13)),
                  const SizedBox(width: 6),
                  Text(
                    badge.label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      shadows: <Shadow>[Shadow(blurRadius: 4, color: Colors.black)],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  PreferredSizeWidget _buildChatAppBar(BuildContext context) {
  const champagneGold = Color(0xFFE5C47B);
  const plumSurface = Color(0xFF1A081C);

  return AppBar(
    backgroundColor: plumSurface,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
    leadingWidth: 56,
    leading: SizedBox(
      width: 48,
      height: 48,
      child: IconButton(
        tooltip: 'Back',
        icon: const Icon(Icons.arrow_back, color: Colors.white),
       onPressed: () {
  if (widget.onBack != null) {
    widget.onBack!();
    return;
  }
  final nav = Navigator.of(context);
  if (nav.canPop()) {
    nav.pop();
  }
},
      ),
    ),
    titleSpacing: 4,
    title: _isSearchingChat
        ? TextField(
            controller: _chatSearchController,
            autofocus: true,
            style: const TextStyle(color: Colors.white, fontSize: 15),
            cursorColor: champagneGold,
            decoration: InputDecoration(
              hintText: 'Search in chat...',
              hintStyle: const TextStyle(color: Colors.white60),
              border: InputBorder.none,
              suffixIcon: _chatSearchQuery.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close, color: Colors.white70, size: 20),
                      onPressed: () {
                        _chatSearchController.clear();
                        setState(() => _chatSearchQuery = '');
                      },
                    ),
            ),
            onChanged: (value) {
              setState(() => _chatSearchQuery = value.trim().toLowerCase());
            },
          )
     :  InkWell(
  borderRadius: BorderRadius.circular(12),
  onTap: _openMemberProfile,
  child: Row(
    children: [
      _SafeMemberAvatar(
        member: widget.member,
        radius: 18,
        borderColor: champagneGold,
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.member.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              widget.member.isOnline ? 'online now' : widget.member.city,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    ],
  ),
),
    actions: [
      if (!_isSearchingChat) ...[
        SizedBox(
          width: 48,
          height: 48,
          child: IconButton(
            tooltip: 'Voice call',
            icon: const Icon(Icons.call_outlined, color: champagneGold),
            onPressed: _startVoiceCall,
          ),
        ),
        SizedBox(
          width: 48,
          height: 48,
          child: IconButton(
            tooltip: 'Video call',
            icon: const Icon(Icons.videocam_outlined, color: champagneGold),
            onPressed: _startVideoCall,
          ),
        ),
      ],
      SizedBox(
        width: 48,
        height: 48,
        child: IconButton(
          tooltip: 'Camera',
          icon: const Icon(Icons.photo_camera_outlined, color: Colors.white),
          onPressed: _onCameraPressed,
        ),
      ),
      SizedBox(
        width: 48,
        height: 48,
        child: PopupMenuButton<_ChatMenuAction>(
          tooltip: 'More options',
          color: const Color(0xFF28102B),
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onSelected: _onChatMenuSelected,
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: _ChatMenuAction.settings,
              height: 48,
              child: Text('Settings', style: TextStyle(color: Colors.white)),
            ),
            const PopupMenuItem(
              value: _ChatMenuAction.wallpaperAndMedia,
              height: 48,
              child: Text(
                'Chat Settings / Wallpaper & Media',
                style: TextStyle(color: Colors.white),
              ),
            ),
            const PopupMenuItem(
              value: _ChatMenuAction.searchInChat,
              height: 48,
              child: Text('Search in Chat', style: TextStyle(color: Colors.white)),
            ),
            PopupMenuItem(
              value: _ChatMenuAction.muteNotifications,
              height: 48,
              child: Text(
                _isMuted ? 'Unmute Notifications' : 'Mute Notifications',
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const PopupMenuItem(
              value: _ChatMenuAction.clearChat,
              height: 48,
              child: Text('Clear Chat', style: TextStyle(color: Colors.white)),
            ),
            const PopupMenuItem(
              value: _ChatMenuAction.blockOrReport,
              height: 48,
              child: Text(
                'Block or Report',
                style: TextStyle(color: Color(0xFFFF8A80)),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
void _startVoiceCall() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Starting voice call with ${widget.member.name}...')),
    );
  }

  void _startVideoCall() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Starting video call with ${widget.member.name}...')),
    );
  }

  Future<void> _onCameraPressed() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Camera capture is not wired yet.')),
    );
  }

  Future<void> _onChatMenuSelected(_ChatMenuAction action) async {
    switch (action) {
      case _ChatMenuAction.settings:
        break;
      case _ChatMenuAction.wallpaperAndMedia:
        break;
      case _ChatMenuAction.searchInChat:
        setState(() => _isSearchingChat = true);
        break;
      case _ChatMenuAction.muteNotifications:
        setState(() => _isMuted = !_isMuted);
        break;
      case _ChatMenuAction.clearChat:
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            backgroundColor: const Color(0xFF28102B),
            title: const Text('Clear chat?', style: TextStyle(color: Colors.white)),
            content: const Text(
              'Remove messages in this conversation.',
              style: TextStyle(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('Clear'),
              ),
            ],
          ),
        );
        if (confirmed == true && mounted) {
          setState(() => _messages.clear());
        }
        break;
      case _ChatMenuAction.blockOrReport:
        break;
    }
  }
  @override
  Widget build(BuildContext context) {
    final query = _chatSearchQuery.trim().toLowerCase();
    final visibleMessages = query.isEmpty
        ? _messages
        : _messages
            .where((m) => m.text.toLowerCase().contains(query))
            .toList();
    return Directionality(
      textDirection:
          widget.language.isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: _bgPlum,
        appBar: _buildChatAppBar(context),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
               itemCount: visibleMessages.length,
              itemBuilder: (context, index) => _buildBubble(visibleMessages[index]),
              ),
            ),           
            _buildComposer(),
          ],
        ),
      ),
    );
  }
  Widget _buildQuickRepliesBar() {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _quickReplies.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final reply = _quickReplies[index];
          return ActionChip(
            label: Text(reply),
            onPressed: () {
              _inputController.text = reply;
              _inputController.selection = TextSelection.collapsed(
                offset: _inputController.text.length,
              );
            },
          );
        },
      ),
    );
  }
Widget _buildComposer() {
    return Container(
      color: _surfacePlum,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_showQuickReplies) ...[
              _buildOromoCultureStrip(),
              const SizedBox(height: 6),
              _buildOromoEmojiBar(),
              const SizedBox(height: 6),
              _buildQuickRepliesBar(),
            ],
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
              child: Row(
                children: [
                  IconButton(
                    tooltip: 'Quick Replies',
                    icon: Icon(
                      _showQuickReplies
                          ? Icons.keyboard_hide
                          : Icons.emoji_emotions_outlined,
                      color: _champagneGold,
                    ),
                    onPressed: () =>
                        setState(() => _showQuickReplies = !_showQuickReplies),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _inputController,
                      onSubmitted: _sendText,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Voice note',
                    icon: const Icon(Icons.mic, color: _champagneGold),
                    onPressed: _toggleVoiceNote,
                  ),
                  IconButton(
                    icon: const Icon(Icons.card_giftcard, color: _champagneGold),
                    onPressed: _openGiftSheet,
                  ),
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        padding: EdgeInsets.zero,
                        backgroundColor: _champagneGold,
                        foregroundColor: _bgPlum,
                        shape: const CircleBorder(),
                      ),
                      onPressed: () => _sendText(_inputController.text),
                      child: const Icon(Icons.send, size: 18),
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
}
class _SafeMemberAvatar extends StatelessWidget {
  const _SafeMemberAvatar({
    required this.member,
    required this.borderColor,
    required this.radius,
  });

  final dynamic member;
  final Color borderColor;
  final double radius;

  @override
  Widget build(BuildContext context) {
   return CircleAvatar(
        radius: radius,
        backgroundColor: const Color(0xFF34183C),
        child: ClipOval(
          child: Image.asset(
            member.assetPath,
            width: radius * 2,
            height: radius * 2,
            fit: BoxFit.cover,
            errorBuilder:(_, _, _)=> Center(
              child: Text(
                 'HG', 
                style: TextStyle(
                  color: borderColor,
                  fontWeight: FontWeight.w700,
                  fontSize: radius * 0.65,
                ),
              ),
            ),
          ),
      ),
    );
  }
}