import 'package:flutter/material.dart';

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
  });

  final HabeshaChatMember member;
  final HabeshaChatLanguage language;
  final int initialGoldBalance;
  final List<HabeshaChatMessage>? initialMessages;
  final void Function(HabeshaChatMember member)? onVoiceCall;
  final void Function(HabeshaChatMember member)? onVideoCall;
  final void Function(HabeshaChatMember member)? onOpenProfile;
  final ValueChanged<int>? onGoldChanged;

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
    'Selam! How is your day?',
    'Buna time soon?',
    'Are you free for a quick call?',
    'Sending good vibes from Canada',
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
  bool _showQuickReplies = false;
  bool _isRecordingVoice = false;
  int _msgSeq = 0;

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

  Future<void> _openGiftSheet() async {
    final selected = await showModalBottomSheet<HabeshaGift>(
      context: context,
      backgroundColor: _surfacePlum,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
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
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _bgPlum,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: _champagneGold.withValues(alpha: 0.45),
                        ),
                      ),
                      child: Text(
                        '$_goldBalance Gold',
                        style: const TextStyle(
                          color: _goldBright,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: _gifts.map((gift) {
                    final canAfford = _goldBalance >= gift.goldCost;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: canAfford
                              ? () => Navigator.of(sheetContext).pop(gift)
                              : null,
                          child: Ink(
                            padding: const EdgeInsets.symmetric(
                              vertical: 14,
                              horizontal: 8,
                            ),
                            decoration: BoxDecoration(
                              color: _bgPlum,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: canAfford
                                    ? _champagneGold.withValues(alpha: 0.5)
                                    : Colors.white24,
                              ),
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  gift.icon,
                                  color: canAfford
                                      ? _champagneGold
                                      : Colors.white38,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  gift.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: canAfford
                                        ? Colors.white
                                        : Colors.white38,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${gift.goldCost} Gold',
                                  style: TextStyle(
                                    color: canAfford
                                        ? _goldBright
                                        : Colors.white38,
                                    fontSize: 11,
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

    if (selected == null || !mounted) return;
    if (_goldBalance < selected.goldCost) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Not enough Gold for this gift.')),
      );
      return;
    }

    setState(() {
      _goldBalance -= selected.goldCost;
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

  PreferredSizeWidget _buildHeader() {
    final member = widget.member;
    return AppBar(
      backgroundColor: _surfacePlum,
      foregroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        tooltip: 'Back',
        icon: const Icon(Icons.arrow_back_ios_new, size: 18),
        onPressed: () => Navigator.of(context).maybePop(),
      ),
      titleSpacing: 0,
      title: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: _openMemberProfile,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          child: Row(
            children: [
              Stack(
                children: [
                  _SafeMemberAvatar(
                    member: member,
                    radius: 19,
                    borderColor: _champagneGold,
                  ),
                  if (member.isOnline)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 11,
                        height: 11,
                        decoration: BoxDecoration(
                          color: const Color(0xFF34D399),
                          shape: BoxShape.circle,
                          border: Border.all(color: _surfacePlum, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      member.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      member.isOnline ? 'online now' : member.city,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: member.isOnline ? _goldBright : _textMuted,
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
      ),
      actions: [
        IconButton(
          tooltip: 'Voice Call',
          icon: const Icon(Icons.call_outlined, color: _champagneGold),
          onPressed: () => widget.onVoiceCall?.call(member),
        ),
        IconButton(
          tooltip: 'Video Call',
          icon: const Icon(Icons.videocam_outlined, color: _champagneGold),
          onPressed: () => widget.onVideoCall?.call(member),
        ),
        const SizedBox(width: 4),
      ],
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

  Widget _buildQuickRepliesBar() {
    return Container(
      height: 44,
      color: _surfacePlum,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        scrollDirection: Axis.horizontal,
        itemCount: _quickReplies.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final reply = _quickReplies[index];
          return ActionChip(
            backgroundColor: _bgPlum,
            side: BorderSide(color: _champagneGold.withValues(alpha: 0.45)),
            shape: const StadiumBorder(),
            label: Text(
              reply,
              style: const TextStyle(color: _goldBright, fontSize: 12),
            ),
            onPressed: () => _sendText(reply),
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
            if (_showQuickReplies) _buildQuickRepliesBar(),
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
                    onPressed: () {
                      setState(() => _showQuickReplies = !_showQuickReplies);
                    },
                  ),
                  Expanded(
                    child: TextField(
                      controller: _inputController,
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                      textInputAction: TextInputAction.send,
                      onSubmitted: _sendText,
                      decoration: InputDecoration(
                        isDense: true,
                        hintText: _isRecordingVoice
                            ? 'Recording voice note... tap mic'
                            : 'Type a message...',
                        hintStyle: TextStyle(
                          color: _isRecordingVoice
                              ? const Color(0xFFFCA5A5)
                              : _textMuted,
                          fontSize: 13,
                        ),
                        filled: true,
                        fillColor: _bgPlum,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide(
                            color: _champagneGold.withValues(alpha: 0.35),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: const BorderSide(color: _champagneGold),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    tooltip: 'Voice Note',
                    icon: Icon(
                      _isRecordingVoice ? Icons.stop_circle : Icons.mic_none,
                      color: _isRecordingVoice
                          ? const Color(0xFFF87171)
                          : _champagneGold,
                    ),
                    onPressed: _toggleVoiceNote,
                  ),
                  IconButton(
                    tooltip: 'Send Gift',
                    icon: const Icon(
                      Icons.card_giftcard,
                      color: _champagneGold,
                    ),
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

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection:
          widget.language.isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: _bgPlum,
        appBar: _buildHeader(),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                itemCount: _messages.length,
                itemBuilder: (context, index) => _buildBubble(_messages[index]),
              ),
            ),
            _buildComposer(),
          ],
        ),
      ),
    );
  }
}

class _SafeMemberAvatar extends StatelessWidget {
  const _SafeMemberAvatar({
    required this.member,
    required this.radius,
    required this.borderColor,
  });

  final HabeshaChatMember member;
  final double radius;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    final initials = member.name
        .split(' ')
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part[0].toUpperCase())
        .join();

    return Container(
      padding: const EdgeInsets.all(1.5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: 1.4),
      ),
      child: CircleAvatar(
        radius: radius,
        backgroundColor: const Color(0xFF34183C),
        child: ClipOval(
          child: Image.asset(
            member.assetPath,
            width: radius * 2,
            height: radius * 2,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Center(
              child: Text(
                initials.isEmpty ? 'HG' : initials,
                style: TextStyle(
                  color: borderColor,
                  fontWeight: FontWeight.w700,
                  fontSize: radius * 0.65,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}