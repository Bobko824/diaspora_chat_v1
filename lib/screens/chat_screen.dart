import 'voice_recorder_sheet.dart';
import 'member_profile_screen.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'call_camera_screen.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';
import '../copy/app_copy.dart';
import 'package:flutter/material.dart';
import 'settings_screen.dart';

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

enum HabeshaMessageKind { text, voiceNote, gift, photo }

class HabeshaChatMessage {
  const HabeshaChatMessage({
    required this.id,
    required this.senderId,
    required this.isMe,
    required this.timestampLabel,
    required this.kind,
    this.text = '',
    this.voiceDurationSec,
    this.voiceFilePath,
    this.giftLabel,
    this.giftCostGold,
    this.imagePath,
    this.isRead = false,
  });

  final String id;
  final String senderId;
  final bool isMe;
  final String timestampLabel;
  final HabeshaMessageKind kind;
  final String text;
  final int? voiceDurationSec;
  final String? voiceFilePath;
  final String? giftLabel;
  final int? giftCostGold;
  final String? imagePath;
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
      imagePath: imagePath,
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
  int _trayTab = 0;
  String _chatWallpaperAsset = 'assets/images/Gemini_Generated_Image_e3d862f7744c8369.jpeg';
  String? _customWallpaperFilePath;
  double _chatWallpaperDim = 0.42;
  static const Color _bgPlum = Color(0xFF1A0B1E);
  static const Color _surfacePlum = Color(0xFF28122E);
  static const Color _bubbleReceived = Color(0xFF34183C);
  static const Color _champagneGold = Color(0xFFE6C27A);
  static const Color _goldBright = Color(0xFFF3D999);
  static const Color _textMuted = Color(0xFFCBB8D2);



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
        text: AppCopy.starterWelcome(SettingsStore.instance.state.value.appLanguage),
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

  final Map<String, Uint8List> _sentPhotoBytes = {};
  final Map<String, String> _sentVideoNames = {};
  CameraDevice _preferredCamera = CameraDevice.rear;

  Future<void> _pickAndSendMedia({required ImageSource source, required bool isVideo}) async {
    final picker = ImagePicker();
    try {
      if (isVideo) {
        final picked = await picker.pickVideo(source: source, preferredCameraDevice: _preferredCamera);
        if (picked == null) return;
        setState(() {
          _msgSeq += 1;
          final id = 'msg_$_msgSeq';
          _sentVideoNames[id] = picked.name;
          _messages.add(HabeshaChatMessage(id: id, senderId: 'me', isMe: true, timestampLabel: _nowLabel(), kind: HabeshaMessageKind.text, text: 'Video: ${picked.name}', isRead: false));
        });
      } else {
        final picked = await picker.pickImage(source: source, preferredCameraDevice: _preferredCamera, maxWidth: 1280, imageQuality: 85);
        if (picked == null) return;
        final bytes = await picked.readAsBytes();
        setState(() {
          _msgSeq += 1;
          final id = 'msg_$_msgSeq';
          _sentPhotoBytes[id] = bytes;
          _messages.add(HabeshaChatMessage(id: id, senderId: 'me', isMe: true, timestampLabel: _nowLabel(), kind: HabeshaMessageKind.text, text: 'Photo', isRead: false));
        });
      }
      _scrollToBottom();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(source == ImageSource.camera ? 'Camera not available on this device' : 'Could not open gallery')));
    }
  }

  void _openMediaPickerSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF24132C),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (sCtx) => StatefulBuilder(
        builder: (ctx, setS) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                const Text('Send Photo or Video', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                const Spacer(),
                TextButton.icon(
                  onPressed: () { setState(() => _preferredCamera = _preferredCamera == CameraDevice.rear ? CameraDevice.front : CameraDevice.rear); setS(() {}); },
                  icon: const Icon(Icons.cameraswitch_outlined, color: _champagneGold, size: 18),
                  label: Text(_preferredCamera == CameraDevice.front ? 'Front' : 'Rear', style: const TextStyle(color: _champagneGold, fontWeight: FontWeight.w700)),
                ),
              ]),
              const Divider(color: Colors.white12),
              ListTile(leading: const Icon(Icons.camera_alt_outlined, color: _champagneGold), title: const Text('Take Photo', style: TextStyle(color: Colors.white)), onTap: () { Navigator.pop(sCtx); _pickAndSendMedia(source: ImageSource.camera, isVideo: false); }),
              ListTile(leading: const Icon(Icons.videocam_outlined, color: _champagneGold), title: const Text('Record Video', style: TextStyle(color: Colors.white)), onTap: () { Navigator.pop(sCtx); _pickAndSendMedia(source: ImageSource.camera, isVideo: true); }),
              ListTile(leading: const Icon(Icons.photo_library_outlined, color: _champagneGold), title: const Text('Choose Photo from Gallery', style: TextStyle(color: Colors.white)), onTap: () { Navigator.pop(sCtx); _pickAndSendMedia(source: ImageSource.gallery, isVideo: false); }),
              ListTile(leading: const Icon(Icons.video_library_outlined, color: _champagneGold), title: const Text('Choose Video from Gallery', style: TextStyle(color: Colors.white)), onTap: () { Navigator.pop(sCtx); _pickAndSendMedia(source: ImageSource.gallery, isVideo: true); }),
            ]),
          ),
        ),
      ),
    );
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

  Future<void> _toggleVoiceNote() async {
    final result = await showModalBottomSheet<VoiceNoteResult>(
      context: context,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      builder: (_) => const HabeshaVoiceRecorderSheet(),
    );
    if (result == null || !mounted) return;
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
          voiceDurationSec: result.durationSec,
          voiceFilePath: result.filePath,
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
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => HabeshaMemberProfileScreen(
          member: widget.member,
        ),
      ),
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
        final photoBytes = _sentPhotoBytes[msg.id];
        final videoName = _sentVideoNames[msg.id];
        if (photoBytes != null) {
          content = ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.memory(photoBytes, width: 220, height: 220, fit: BoxFit.cover));
          break;
        }
        if (videoName != null) {
          content = Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.play_circle_fill, color: textColor, size: 28), const SizedBox(width: 8), Flexible(child: Text(videoName, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: textColor, fontWeight: FontWeight.w600)))]);
          break;
        }
        content = Text(msg.text, style: TextStyle(
            color: textColor,
            fontSize: _chatMessageFontSize(msg.text),
            height: 1.35,
            fontWeight: isMe ? FontWeight.w500 : FontWeight.w400,
          ),
        );
      case HabeshaMessageKind.photo:
        content = ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: msg.imagePath != null && msg.imagePath!.isNotEmpty
              ? (kIsWeb
                  ? Image.network(
                      msg.imagePath!,
                      width: 220,
                      height: 220,
                      fit: BoxFit.cover,
                    )
                  : Image.file(
                      File(msg.imagePath!),
                      width: 220,
                      height: 220,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Text(
                        '📷 ${msg.text}',
                        style: TextStyle(color: textColor, fontSize: 14),
                      ),
                    ))
              : Text(
                  '📷 ${msg.text}',
                  style: TextStyle(color: textColor, fontSize: 14),
                ),
        );
      case HabeshaMessageKind.voiceNote:
        content = HabeshaVoiceNoteBubble(
          durationSec: msg.voiceDurationSec ?? 5,
          filePath: msg.voiceFilePath,
          textColor: textColor,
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
        padding: msg.kind == HabeshaMessageKind.photo ? EdgeInsets.zero : const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: msg.kind == HabeshaMessageKind.photo ? Colors.transparent : bubbleColor,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMe ? 16 : 4),
            bottomRight: Radius.circular(isMe ? 4 : 16),
          ),
          border: (isMe || msg.kind == HabeshaMessageKind.photo)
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

  Widget _buildOromoCultureStrip() {
  return const SizedBox.shrink();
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
              widget.member.isOnline ? AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'online_now', 'online now') : widget.member.city,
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
        child: PopupMenuButton<_ChatMenuAction>(
          tooltip: 'More options',
          color: const Color(0xFF28102B),
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onSelected: _onChatMenuSelected,
          itemBuilder: (context) => [
            PopupMenuItem(value: _ChatMenuAction.settings, height: 48, child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'navSettings', 'Settings'), style: const TextStyle(color: Colors.white))),
            PopupMenuItem(value: _ChatMenuAction.wallpaperAndMedia, height: 48, child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'chat_settings_wallpaper', 'Chat Settings / Wallpaper & Media'), style: const TextStyle(color: Colors.white))),
            PopupMenuItem(value: _ChatMenuAction.searchInChat, height: 48, child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'search_in_chat', 'Search in Chat'), style: const TextStyle(color: Colors.white))),
            PopupMenuItem(
              value: _ChatMenuAction.muteNotifications,
              height: 48,
              child: Text(
                AppCopy.t(SettingsStore.instance.state.value.appLanguage, _isMuted ? 'unmute_notifications' : 'mute_notifications'),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            PopupMenuItem(value: _ChatMenuAction.clearChat, height: 48, child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'clear_chat', 'Clear Chat'), style: const TextStyle(color: Colors.white))),
            PopupMenuItem(value: _ChatMenuAction.blockOrReport, height: 48, child: Text(AppCopy.t(SettingsStore.instance.state.value.appLanguage, 'block_or_report', 'Block or Report'), style: const TextStyle(color: Color(0xFFFF8A80)))),
          ],
        ),
      ),
    ],
  );
}
  void _startVoiceCall() {
    CallAndCameraScreen.open(
      context,
      contactName: widget.member.name,
      mode: ActiveCallMode.audio,
    );
  }

  void _startVideoCall() {
    CallAndCameraScreen.open(
      context,
      contactName: widget.member.name,
      mode: ActiveCallMode.video,
    );
  }
  Future<void> _onCameraPressed() async {
    final CapturedMediaResult? result = await CallAndCameraScreen.open(
      context,
      contactName: widget.member.name,
      mode: ActiveCallMode.cameraOnly,
      returnCaptureToCaller: true,
    );
    if (result != null && mounted) {
      if (result.isVideo) {
        _sendText('🎥 Video: ${result.file.name}');
      } else {
        setState(() {
          _msgSeq += 1;
          _messages.add(
            HabeshaChatMessage(
              id: 'msg_$_msgSeq',
              senderId: 'me',
              isMe: true,
              timestampLabel: _nowLabel(),
              kind: HabeshaMessageKind.photo,
              text: result.file.name,
              imagePath: result.file.path,
              isRead: false,
            ),
          );
          _showQuickReplies = false;
        });
      }
    }
  }

  Future<void> _onChatMenuSelected(_ChatMenuAction action) async {
    switch (action) {
      case _ChatMenuAction.settings:
        await Navigator.of(context).push<void>(
          MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
        );
        break;
      case _ChatMenuAction.wallpaperAndMedia:
        _openChatWallpaperSheet();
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
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildChatWallpaperBackground(),
          Scaffold(
            backgroundColor: Colors.transparent,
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
        ],
      ),
    );
  }
  Widget _buildChatWallpaperBackground() {
    Widget imageLayer;
    if (_customWallpaperFilePath != null && File(_customWallpaperFilePath!).existsSync()) {
      imageLayer = Image.file(
        File(_customWallpaperFilePath!),
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
      );
    } else if (_chatWallpaperAsset.isNotEmpty) {
      imageLayer = Image.asset(
        _chatWallpaperAsset,
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
        errorBuilder: (_, _, _) => Container(color: _bgPlum),
      );
    } else {
      imageLayer = Container(color: _bgPlum);
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(color: _bgPlum),
        imageLayer,
        Container(color: _bgPlum.withValues(alpha: _chatWallpaperDim)),
      ],
    );
  }

  Future<void> _openChatWallpaperSheet() async {
    final presets = [
      {'label': 'Habesha Lady', 'path': 'assets/images/Gemini_Generated_Image_e3d862f7744c8369.jpeg'},
      {'label': 'Portrait II', 'path': 'assets/images/Gemini_Generated_Image_2c0f6fb65e59f15c.jpeg'},
      {'label': 'Portrait III', 'path': 'assets/images/Gemini_Generated_Image_31bf7e1447abb683.jpeg'},
      {'label': 'Portrait IV', 'path': 'assets/images/Gemini_Generated_Image_6f96962cf5f64fb7.jpeg'},
      {'label': 'Portrait V', 'path': 'assets/images/Gemini_Generated_Image_e9f74d42dddbce39.jpeg'},
      {'label': 'Coffee Ceremony', 'path': 'assets/images/coffee ceremony.jpeg'},
      {'label': 'Highlands', 'path': 'assets/images/ethiopian_farm_couple_vertical.jpg'},
      {'label': 'Classic', 'path': 'assets/icon/86e08bf9-5891-40d5-88c9-99772da8e2af.png'},
    ];
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: _surfacePlum,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.wallpaper, color: _champagneGold, size: 20),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Chat Wallpaper',
                            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () async {
                            final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
                            if (picked != null && mounted) {
                              setState(() => _customWallpaperFilePath = picked.path);
                              setSheetState(() {});
                            }
                          },
                          icon: const Icon(Icons.folder_open, color: _champagneGold, size: 18),
                          label: const Text('Choose Photo', style: TextStyle(color: _champagneGold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 112,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: presets.length + 1,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (_, idx) {
                          if (idx == presets.length) {
                            final isSolid = _customWallpaperFilePath == null && _chatWallpaperAsset.isEmpty;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _customWallpaperFilePath = null;
                                  _chatWallpaperAsset = '';
                                });
                                setSheetState(() {});
                              },
                              child: Container(
                                width: 78,
                                decoration: BoxDecoration(
                                  color: _bgPlum,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSolid ? _champagneGold : Colors.white24,
                                    width: isSolid ? 2.2 : 1,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: const Text('Solid\nPlum', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 12)),
                              ),
                            );
                          }
                          final item = presets[idx];
                          final path = item['path']!;
                          final selected = _customWallpaperFilePath == null && _chatWallpaperAsset == path;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _customWallpaperFilePath = null;
                                _chatWallpaperAsset = path;
                              });
                              setSheetState(() {});
                            },
                            child: Container(
                              width: 78,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: selected ? _champagneGold : Colors.white24,
                                  width: selected ? 2.4 : 1,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.asset(path, fit: BoxFit.cover),
                                    Align(
                                      alignment: Alignment.bottomCenter,
                                      child: Container(
                                        width: double.infinity,
                                        color: Colors.black54,
                                        padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 2),
                                        child: Text(
                                          item['label']!,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(color: Colors.white, fontSize: 10),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Text('Dimness', style: TextStyle(color: Colors.white70, fontSize: 13)),
                        Expanded(
                          child: Slider(
                            value: _chatWallpaperDim,
                            min: 0.10,
                            max: 0.85,
                            activeColor: _champagneGold,
                            onChanged: (v) {
                              setState(() => _chatWallpaperDim = v);
                              setSheetState(() {});
                            },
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
      },
    );
  }

  Future<void> _openAttachmentSheet() async {
    final picker = ImagePicker();
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: _surfacePlum,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        Widget tile(IconData icon, String label, Color bg, VoidCallback onTap) {
          return InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              Navigator.pop(sheetCtx);
              onTap();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(radius: 25, backgroundColor: bg, child: Icon(icon, color: Colors.white, size: 23)),
                  const SizedBox(height: 6),
                  Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
                ],
              ),
            ),
          );
        }
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                tile(Icons.insert_drive_file, 'Document', const Color(0xFF5F66CD), () async {
                  final XFile? file = await picker.pickMedia();
                  if (file != null && mounted) {
                    _sendText('📎 File: ${file.name}');
                  }
                }),
                tile(Icons.camera_alt, 'Camera', const Color(0xFFD3396D), () {
                  _onCameraPressed();
                }),
                tile(Icons.photo, 'Gallery', const Color(0xFFAC44CF), () async {
                  final XFile? img = await picker.pickImage(source: ImageSource.gallery);
                  if (img != null && mounted) {
                    _sendText('🖼️ Photo: ${img.name}');
                  }
                }),
                tile(Icons.videocam, 'Video', const Color(0xFFE55934), () async {
                  final XFile? vid = await picker.pickVideo(source: ImageSource.gallery);
                  if (vid != null && mounted) {
                    _sendText('🎬 Video: ${vid.name}');
                  }
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildComposer() {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
            color: Colors.transparent,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 48),
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: _surfacePlum.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(color: _champagneGold.withValues(alpha: 0.35)),
                      boxShadow: const [
                        BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 2)),
                      ],
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          tooltip: 'Emoji & stickers',
                          visualDensity: VisualDensity.compact,
                          icon: Icon(_showQuickReplies ? Icons.keyboard : Icons.emoji_emotions_outlined, color: _champagneGold),
                          onPressed: () => setState(() => _showQuickReplies = !_showQuickReplies),
                        ),
                        Expanded(
                          child: TextField(
                            controller: _inputController,
                            keyboardType: TextInputType.multiline,
                            minLines: 1,
                            maxLines: 5,
                            style: const TextStyle(color: Colors.white, fontSize: 15),
                            decoration: const InputDecoration(
                              hintText: 'Message',
                              hintStyle: TextStyle(color: Colors.white54),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 11),
                            ),
                            onSubmitted: (value) => _sendText(value),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Attach file or photo',
                          visualDensity: VisualDensity.compact,
                          icon: Transform.rotate(
                            angle: 0.7,
                            child: const Icon(Icons.attach_file, color: _champagneGold, size: 21),
                          ),
                          onPressed: _openAttachmentSheet,
                        ),
                        IconButton(
                          tooltip: 'Smart reply',
                          visualDensity: VisualDensity.compact,
                          icon: const Icon(Icons.auto_awesome, color: _champagneGold, size: 20),
                          onPressed: _applyAiReply,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _inputController,
                  builder: (context, value, _) {
                    final hasText = value.text.trim().isNotEmpty;
                    return SizedBox(
                      width: 48,
                      height: 48,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: _champagneGold,
                          foregroundColor: _bgPlum,
                          elevation: 2,
                          shape: const CircleBorder(),
                        ),
                        onPressed: hasText ? () => _sendText(_inputController.text) : _toggleVoiceNote,
                        child: Icon(hasText ? Icons.send : Icons.mic, size: 20),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          if (_showQuickReplies) _buildWhatsAppTray(),
        ],
      ),
    );
  }
  void _applyAiReply() {
    final lang = SettingsStore.instance.state.value.appLanguage;
    String incoming = '';
    for (final m in _messages.reversed) {
      if (!m.isMe) {
        incoming = m.text;
        break;
      }
    }
    final reply = AppCopy.smartReplyForMessage(incoming, lang);
    _inputController.text = reply;
    _inputController.selection = TextSelection.fromPosition(
      TextPosition(offset: reply.length),
    );
    setState(() {});
  }

  double _chatMessageFontSize(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return 15;
    final hasText = RegExp(r'[A-Za-z0-9\u1200-\u137F]').hasMatch(trimmed);
    if (hasText) return 15;
    final count = trimmed.runes.where((r) => r > 0x2000).length;
    if (count <= 1) return 42;
    if (count <= 4) return 30;
    return 24;
  }

  Widget _buildWhatsAppTray() {
    const emojiItems = [
      '😊', '😂', '🥰', '😍', '😘', '😉', '😎', '🤩',
      '🥺', '🙏', '👏', '🔥', '❤️', '💕', '💖', '🌹',
      '💐', '💍', '☕', '🕊️', '🇪🇹', '🤝', '✨', '💯',
      '👍', '🙌', '🎉', '🥂', '🎶', '💃', '🕺', '🌟',
      '😌', '😁', '🤗', '🤭', '😇', '🫶', '💌', '🌺',
      '🍯', '🍰', '🍫', '🎁', '💎', '👑', '🌙', '☀️',
    ];
    const stickerItems = [
      '❤️', '🔥', '🕊️', '☕', '🌹', '💍',
      '😍', '😂', '🥰', '👏', '💯', '🎉',
      '🇪🇹', '🤝', '✨', '💐', '🥂', '🙏',
      '🫶', '💌', '👑', '💎', '🌺', '🎶',
    ];
    final allTemplates = <String>[
      ...AppCopy.amharicSweetTemplates(fromMan: true),
      ...AppCopy.amharicSweetTemplates(fromMan: false),
      'Akkam! Nagaa keessanii?',
      'Akkam jirta? Fayyaa keetii?',
      'Yeroo bunaatti wal arginaa?',
      'Buna dhugnaa?',
      'Nyaata nyaattanii?',
      'Manaa fi maatii akkam?',
      'Biyya alaatti akkam jira?',
          'Sin jaalladha ❤️',
          'Baay\'een si yaada 💭',
          'Ati bareedduu dha ✨',
          'Ati bareedaa dha ✨',
          'Giiftii koo 👑',
          'Mootii koo 👑',
          'Shaggee koo 🌹',
          'Goota koo 💪❤️',
          'Kolfi kee baay\'ee nama gammachiisa 😊',
          'Si wajjin haasa\'uun natti tola 💬',
          'Onnee koo keessa jirta ❤️',
          'Ati naaf adda dha 🌟',
          'Qalbii koo boojite 💘',
          'Buna waliin dhugnaa? ☕',
          'Wal arguu keenyaaf baay\'een gammade 🤝',
          'Guyyaa gaarii siif haa ta\'u ☀️',
          'Halkan gaarii, abjuu gaarii 🌙',
      'Hey! How is your day going?',
      'Would love to grab coffee sometime!',
      'Great matching with you!',
    ];

    return Container(
      height: 260,
      decoration: BoxDecoration(
        color: _bgPlum,
        border: Border(
          top: BorderSide(color: _champagneGold.withValues(alpha: 0.25)),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: _trayTab == 0
                ? SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      children: [
                        _buildOromoCultureStrip(),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: emojiItems.map((e) {
                              return InkWell(
                                borderRadius: BorderRadius.circular(10),
                                onTap: () {
                                  final t = _inputController.text;
                                  _inputController.text = '$t$e';
                                  _inputController.selection =
                                      TextSelection.collapsed(
                                    offset: _inputController.text.length,
                                  );
                                },
                                child: Container(
                                  width: 44,
                                  height: 44,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: _surfacePlum,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    e,
                                    style: const TextStyle(fontSize: 26),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  )
                : _trayTab == 1
                    ? SingleChildScrollView(
                        padding: const EdgeInsets.all(10),
                        child: Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: allTemplates.map((phrase) {
                            return InkWell(
                              borderRadius: BorderRadius.circular(14),
                              onTap: () {
                                _inputController.text = phrase;
                                _inputController.selection =
                                    TextSelection.collapsed(
                                  offset: _inputController.text.length,
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: _surfacePlum,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: _champagneGold.withValues(
                                      alpha: 0.35,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  phrase,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: stickerItems.map((s) {
                                return InkWell(
                                  borderRadius: BorderRadius.circular(14),
                                  onTap: () => _sendText(s),
                                  child: Container(
                                    width: 56,
                                    height: 56,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: _surfacePlum,
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                        color: _champagneGold.withValues(
                                          alpha: 0.25,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      s,
                                      style: const TextStyle(fontSize: 30),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: _openGiftSheet,
                              icon: const Icon(
                                Icons.card_giftcard,
                                color: _champagneGold,
                                size: 18,
                              ),
                              label: const Text(
                                'Send a Gift',
                                style: TextStyle(color: _champagneGold),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  color: _champagneGold.withValues(alpha: 0.5),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
          ),
          Container(
            height: 44,
            color: _surfacePlum,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                IconButton(
                  tooltip: 'Emojis',
                  icon: Icon(
                    Icons.emoji_emotions_outlined,
                    color: _trayTab == 0 ? _champagneGold : Colors.white54,
                  ),
                  onPressed: () => setState(() => _trayTab = 0),
                ),
                IconButton(
                  tooltip: 'Templates',
                  icon: Icon(
                    Icons.quickreply_outlined,
                    color: _trayTab == 1 ? _champagneGold : Colors.white54,
                  ),
                  onPressed: () => setState(() => _trayTab = 1),
                ),
                IconButton(
                  tooltip: 'Stickers & Gifts',
                  icon: Icon(
                    Icons.card_giftcard_outlined,
                    color: _trayTab == 2 ? _champagneGold : Colors.white54,
                  ),
                  onPressed: () => setState(() => _trayTab = 2),
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'Backspace',
                  icon: const Icon(
                    Icons.backspace_outlined,
                    color: Colors.white70,
                    size: 20,
                  ),
                  onPressed: () {
                    final t = _inputController.text;
                    if (t.isNotEmpty) {
                      final chars = t.runes.toList();
                      chars.removeLast();
                      _inputController.text = String.fromCharCodes(chars);
                      _inputController.selection = TextSelection.collapsed(
                        offset: _inputController.text.length,
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ],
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
