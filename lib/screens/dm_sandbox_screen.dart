import 'package:flutter/material.dart';
import '../widgets/member_profile_sheet.dart';
import '../widgets/safe_avatar.dart';

class DmSandboxScreen extends StatefulWidget {
  const DmSandboxScreen({super.key});

  @override
  State<DmSandboxScreen> createState() => _DmSandboxScreenState();
}

class _DmSandboxScreenState extends State<DmSandboxScreen> {
   final List<Map<String, String>> _people = [
    {
      'name': 'Nahom Gebre',
      'role': 'Group Member',
      'avatar': '',
    },
    {
      'name': 'Selam Tadesse',
      'role': 'Community Member',
      'avatar': '',
    },
  ];

  final Map<String, List<String>> _messagesByThread = {};
  final TextEditingController _messageController = TextEditingController();
  String? _activePeerName;
  final Set<String> _mutedPeers = <String>{};
final Set<String> _blockedPeers = <String>{};
bool _inActiveCall = false;

  String _threadKeyFor(String name) {
    final cleaned = name.trim().toLowerCase().replaceAll(RegExp(r'\s+'), '_');
    return 'dm_$cleaned';
  }
void _toggleMutePeer(String name) {
    final isMuted = _mutedPeers.contains(name);
    setState(() {
      if (isMuted) {
        _mutedPeers.remove(name);
      } else {
        _mutedPeers.add(name);
      }
    });
    _showNotice(isMuted ? 'Unmuted $name' : 'Muted $name');
  }

  Map<String, String> _findPersonByName(String name) {
    return _people.firstWhere(
      (p) => (p['name'] ?? '') == name,
      orElse: () => {'name': name, 'role': 'Member'},
    );
  }
  void _openProfileSheet(Map<String, String> person) {
    final name = person['name'] ?? 'Member';
    final role = person['role'] ?? 'Member';
    final avatar = person['avatar'];

    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        return MemberProfileSheet(
          name: name,
          avatarUrl: avatar,
          subtitle: role,
          onDirectChat: () {
            final key = _threadKeyFor(name);
            setState(() {
              _activePeerName = name;
              _messagesByThread.putIfAbsent(
                key,
                () => ['$name: Hi! Let\'s chat directly here.'],
              );
            });
          },
          onVoiceCall: () {
            setState(() => _inActiveCall = true);
            _showNotice('Voice call with $name');
          },
          onVideoCall: () {
            setState(() => _inActiveCall = true);
            _showNotice('Video call with $name');
          },
          onAddContact: () => _showNotice('Added $name to contacts'),
          onInfo: () => _showNotice('$name • $role'),
          onVerifySecurity: () => _showNotice('Security verified for $name'),
        );
      },
    );
  }

  void _addPersonDialog() {
    final nameCtrl = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Person for Direct Chat'),
        content: TextField(
          controller: nameCtrl,
          decoration: const InputDecoration(hintText: 'Enter person name'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final entered = nameCtrl.text.trim();
              if (entered.isNotEmpty) {
                final newPerson = {
                  'name': entered,
                  'role': 'Direct Contact',
                  'avatar': '',
                };
                setState(() {
                  _people.add(newPerson);
                  _activePeerName = entered;
                  _messagesByThread.putIfAbsent(
                    _threadKeyFor(entered),
                    () => ['Started direct chat with $entered'],
                  );
                });
              }
              Navigator.pop(dialogContext);
            },
            child: const Text('Add & Chat'),
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    final peer = _activePeerName;
    final text = _messageController.text.trim();
    if (peer == null || text.isEmpty) return;
    final key = _threadKeyFor(peer);
    setState(() {
      _messagesByThread.putIfAbsent(key, () => []).add('You: $text');
      _messageController.clear();
    });
  }

  void _showNotice(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final peer = _activePeerName;
    final threadMessages =
        peer == null ? const <String>[] : (_messagesByThread[_threadKeyFor(peer)] ?? const <String>[]);

    return Scaffold(
      appBar: AppBar(
  title: Text(
  peer == null
      ? 'People & Group Members'
      : (_mutedPeers.contains(peer) ? '$peer · Muted' : '$peer · Direct'),
),
        actions: [
          IconButton(
            onPressed: _addPersonDialog,
            icon: const Icon(Icons.person_add),
            tooltip: 'Add Person',
          ),
          if (peer != null)
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert, color: Color(0xFFE5C168)),
                color: const Color(0xFF28122E),
                onSelected: (value) {
                  final threadKey = _threadKeyFor(peer);
                  switch (value) {
                    case 'mute':
                      _toggleMutePeer(peer);
                    case 'profile':
                      _openProfileSheet(_findPersonByName(peer));
                    case 'clear':
                      setState(() => _messagesByThread[threadKey] = <String>[]);
                      _showNotice('Cleared chat with $peer');
                    case 'end_call':
                      setState(() => _inActiveCall = false);
                      _showNotice('Ended call with $peer');
                    case 'block':
                      final isBlocked = _blockedPeers.contains(peer);
                      setState(() {
                        if (isBlocked) {
                          _blockedPeers.remove(peer);
                        } else {
                          _blockedPeers.add(peer);
                        }
                      });
                      _showNotice(
                        isBlocked ? 'Unblocked $peer' : 'Blocked $peer',
                      );
                  }
                },
                itemBuilder: (_) {
                  final isMuted = _mutedPeers.contains(peer);
                  final isBlocked = _blockedPeers.contains(peer);
                  return [
                    PopupMenuItem(
                      value: 'mute',
                      child: Text(
                        isMuted ? 'Unmute' : 'Mute',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'profile',
                      child: Text(
                        'View Profile',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'clear',
                      child: Text(
                        'Clear Chat',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    PopupMenuItem(
                      value: 'end_call',
                      enabled: _inActiveCall,
                      child: Text(
                        'End Call',
                        style: TextStyle(
                          color: _inActiveCall ? Colors.white : Colors.white38,
                        ),
                      ),
                    ),
                    PopupMenuItem(
                      value: 'block',
                      child: Text(
                        isBlocked ? 'Unblock' : 'Block',
                        style: const TextStyle(color: Colors.amber),
                      ),
                    ),
                  ];
                },
              ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 84,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              itemCount: _people.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final person = _people[index];
                final name = person['name'] ?? 'Member';
                return InkWell(
                  onTap: () => _openProfileSheet(person),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SafeAvatar(
                        radius: 20,
                        imageUrl: person['avatar'],
                        fallbackText: name,
                      ),
                      const SizedBox(height: 4),
                      Text(name.split(' ').first, style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: peer == null
                ? const Center(child: Text('Tap a person above to open their profile sheet'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: threadMessages.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(threadMessages[index]),
                    ),
                  ),
          ),
          if (peer != null)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(hintText: 'Message $peer...'),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  IconButton(
                    onPressed: _sendMessage,
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}