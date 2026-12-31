import 'package:flutter/material.dart';
import '../models/dating_models.dart';
import '../theme/app_theme.dart';
import '../models/chat_templates.dart';
import 'dart:async';
import '../models/message.dart';

class ChatThreadScreen extends StatefulWidget {
  final DatingProfile partner;

  const ChatThreadScreen({super.key, required this.partner});

  @override
  State<ChatThreadScreen> createState() => _ChatThreadScreenState();
}
class _ChatThreadScreenState extends State<ChatThreadScreen> {
  final TextEditingController _controller = TextEditingController();
 final LiveMessageStore _messageStore = LiveMessageStore.instance; 
StreamSubscription<dynamic>? _msgSub; 
List<dynamic> _messages = const [];

  bool _isOffline = false;
  String _templateLang = 'EN';
  bool _showEmojiTray = false;

  static const List<String> _bigEmojis = [
    '☕',
    '❤️',
    '🙏',
    '😂',
    '🇪🇹',
    '✨',
  ];

  static const Map<String, List<String>> _templatesByLang = {
    'EN': [
      'Selam! How is your day?',
      'Coffee catch-up this weekend?',
      'Running a few minutes late.',
    ],
    'OM': [
      'Akkam! Akkam jirta?',
      'Buna dhugnaa torban kana?',
      'Daqiiqaa muraasa booda dhufa.',
    ],
  };

  void _setOffline(bool value) {
    setState(() {
      _isOffline = value;
      if (!_isOffline) {
        for (var i = 0; i < _messages.length; i++) {
          final m = _messages[i];
          if (m.queued) {
            _messages[i] = _SimpleMsg(
              text: m.text,
              isMe: m.isMe,
              queued: false,
            );
          }
        }
      }
    });
  }

  // Subtle dual-time indicator for Ethiopia (EAT) vs Diaspora (e.g. Edmonton/Toronto/London)
  String get _dualTimeBar {
    return 'Addis Ababa (EAT) · ${widget.partner.city} (${widget.partner.localTimeLabel})';
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_SimpleMsg(text: text, isMe: true, queued: _isOffline));
      _controller.clear();
      _showEmojiTray = false;
    });
    if (_isOffline) return;

    // Mark as sent cleanly once dispatched when online
    Future.delayed(const Duration(milliseconds: 250), () {
      if (!mounted || _isOffline) return;
      setState(() {
        if (_messages.isNotEmpty && _messages.last.isMe) {
          _messages.last.queued = false;
        }
      });
    });
  }

  void _insertDraft(String draft) {
    _controller.text = draft;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: _controller.text.length),
    );
  }

  void _appendEmoji(String emoji) {
    final current = _controller.text;
    final next = current.isEmpty ? emoji : '$current $emoji';
    _insertDraft(next);
  }

  List<String> _buildDraftReplies() {
    final lastIncoming = _messages.lastWhere(
      (m) => !m.isMe,
      orElse: () => _SimpleMsg(text: '', isMe: false, queued: false),
    );
    if (_templateLang == 'OM') {
      return [
        'Galatoomaa! Akkuma kee nagaan jira.',
        'Yeroo gaarii qabda? Wal agarra.',
        '${widget.partner.city} keessatti haalli qilleensaa akkam?',
      ];
    }
    if (lastIncoming.text.toLowerCase().contains('time')) {
      return [
        'Time zones are fun—let us pick a slot that works for both.',
        'Evening EAT usually lines up well for me.',
        'Send me your best window and I will set a reminder.',
      ];
    }
    return [
      'Selam! Doing great—how is ${widget.partner.city} treating you?',
      'Would love to hear more about your week.',
      'Coffee chat soon? ☕',
    ];
  }

  void _openAiReplySheet() {
    final drafts = _buildDraftReplies();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: HabeshaConnectTheme.cardSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome,
                      size: 18,
                      color: HabeshaConnectTheme.terracotta,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'AI Draft Replies ($_templateLang)',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: HabeshaConnectTheme.deepCharcoal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                for (final draft in drafts) ...[
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(
                        color: HabeshaConnectTheme.hairline,
                      ),
                    ),
                    title: Text(
                      draft,
                      style: const TextStyle(
                        fontSize: 14,
                        color: HabeshaConnectTheme.deepCharcoal,
                      ),
                    ),
                    trailing: const Icon(Icons.north_west, size: 16),
                    onTap: () {
                      Navigator.pop(ctx);
                      _insertDraft(draft);
                    },
                  ),
                  const SizedBox(height: 8),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
  @override
  void initState() {
    super.initState();
    _messages = _messageStore.messagesFor(widget.partner.id);
    _msgSub = _messageStore.streamFor(widget.partner.id).listen((items) {
      if (!mounted) return;
      setState(() => _messages = items);
    });
  }

  @override
  void dispose() {
    _msgSub?.cancel();
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final templates = _templatesByLang[_templateLang] ?? const <String>[];

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.partner.name,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
            Text(
              _dualTimeBar,
              style: const TextStyle(
                fontSize: 11,
                color: HabeshaConnectTheme.mutedInk,
              ),
            ),
          ],
        ),
        actions: [
          Row(
            children: [
              Text(
                _isOffline ? 'Offline' : 'Online',
                style: const TextStyle(fontSize: 12),
              ),
              Switch(
                value: _isOffline,
                onChanged: _setOffline,
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (_, i) {
                final m = _messages[i];
                final isBigEmoji = ChatTemplates.isEmojiOnly(m.text);
                final statusColor = isBigEmoji
                    ? HabeshaConnectTheme.deepCharcoal
                    : Colors.white70;

                return Align(
                  alignment: m.isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: isBigEmoji
                        ? const EdgeInsets.symmetric(horizontal: 6, vertical: 4)
                        : const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                    decoration: isBigEmoji
                        ? null
                        : BoxDecoration(
                            color: m.isMe
                                ? HabeshaConnectTheme.terracotta
                                : HabeshaConnectTheme.cardSurface,
                            borderRadius: BorderRadius.circular(16),
                            border: m.isMe
                                ? null
                                : Border.all(
                                    color: HabeshaConnectTheme.hairline,
                                  ),
                          ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          m.text,
                          style: TextStyle(
                            fontSize: isBigEmoji ? 42 : 15,
                            height: isBigEmoji ? 1.15 : 1.35,
                            color: isBigEmoji
                                ? null
                                : (m.isMe
                                      ? Colors.white
                                      : HabeshaConnectTheme.deepCharcoal),
                          ),
                        ),
                        if (m.isMe) ...[
                          const SizedBox(height: 4),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                m.queued ? Icons.schedule : Icons.done,
                                size: 13,
                                color: statusColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                m.queued ? 'Queued' : 'Sent',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: statusColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // OM / EN language strip + quick templates
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: [
                      for (final lang in const ['OM', 'EN']) ...[
                        ChoiceChip(
                          label: Text(lang),
                          selected: _templateLang == lang,
                          onSelected: (_) {
                            setState(() => _templateLang = lang);
                          },
                        ),
                        const SizedBox(width: 6),
                      ],
                      for (final phrase in templates) ...[
                        ActionChip(
                          label: Text(
                            phrase,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          onPressed: () => _insertDraft(phrase),
                        ),
                        const SizedBox(width: 6),
                      ],
                    ],
                  ),
                ),
                if (_showEmojiTray)
                  Container(
                    height: 56,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _bigEmojis.length,
                      separatorBuilder:(_, _) => const SizedBox(width: 8),
                      itemBuilder: (_, idx) {
                        final emoji = _bigEmojis[idx];
                        return InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => _appendEmoji(emoji),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Center(
                              child: Text(
                                emoji,
                                style: const TextStyle(fontSize: 28),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: 'Emoji tray',
                        onPressed: () {
                          setState(() => _showEmojiTray = !_showEmojiTray);
                        },
                        icon: Icon(
                          _showEmojiTray
                              ? Icons.keyboard
                              : Icons.emoji_emotions_outlined,
                          color: HabeshaConnectTheme.mutedInk,
                        ),
                      ),
                      IconButton(
                        tooltip: 'AI draft replies',
                        onPressed: _openAiReplySheet,
                        icon: const Icon(
                          Icons.auto_awesome,
                          color: HabeshaConnectTheme.terracotta,
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          keyboardType: TextInputType.multiline,
                          minLines: 1,
                          maxLines: 5,
                          controller: _controller,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _send(),
                          decoration: InputDecoration(
                            hintText: 'Write a thoughtful message...',
                            filled: true,
                            fillColor: HabeshaConnectTheme.cardSurface,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: const BorderSide(
                                color: HabeshaConnectTheme.hairline,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: const BorderSide(
                                color: HabeshaConnectTheme.hairline,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filled(
                        style: IconButton.styleFrom(
                          backgroundColor: HabeshaConnectTheme.terracotta,
                        ),
                        onPressed: _send,
                        icon: const Icon(Icons.send, size: 18),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SimpleMsg {
  final String text;
  final bool isMe;
  bool queued;

  _SimpleMsg({required this.text, required this.isMe, required this.queued});
}
