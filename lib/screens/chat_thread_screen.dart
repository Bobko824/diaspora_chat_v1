import 'package:flutter/material.dart';
import '../models/dating_models.dart';
import '../theme/app_theme.dart';

class ChatThreadScreen extends StatefulWidget {
  final DatingProfile partner;

  const ChatThreadScreen({super.key, required this.partner});

  @override
  State<ChatThreadScreen> createState() => _ChatThreadScreenState();
}

class _ChatThreadScreenState extends State<ChatThreadScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<_SimpleMsg> _messages = [
    _SimpleMsg(
      text: 'Selam! How is your week going across time zones?',
      isMe: false,
      queued: false,
    ),
  ];
  bool _isOffline = false;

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
    return 'Addis Ababa (EAT)  ·  ${widget.partner.city} (${widget.partner.localTimeLabel})';
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
     _messages.add(_SimpleMsg(text: text, isMe: true, queued: _isOffline));
    _controller.clear();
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

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                return Align(
                  alignment:
                      m.isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: m.isMe
                          ? HabeshaConnectTheme.terracotta
                          : HabeshaConnectTheme.cardSurface,
                      borderRadius: BorderRadius.circular(16),
                      border: m.isMe
                          ? null
                          : Border.all(color: HabeshaConnectTheme.hairline),
                    ),
                    child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              m.text,
              style: TextStyle(
                color: m.isMe ? Colors.white : HabeshaConnectTheme.deepCharcoal,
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
                    color: Colors.white70,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    m.queued ? 'Queued' : 'Sent',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.white70,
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
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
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