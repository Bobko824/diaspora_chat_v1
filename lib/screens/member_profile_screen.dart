import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'chat_screen.dart';
import 'call_camera_screen.dart';

class HabeshaMemberProfileScreen extends StatefulWidget {
  const HabeshaMemberProfileScreen({
    super.key,
    required this.member,
    this.onStartAudioCall,
    this.onStartVideoCall,
    this.onOpenChat,
    this.onSearchChat,
    this.onClearChat,
  });

  final HabeshaChatMember member;
  final VoidCallback? onStartAudioCall;
  final VoidCallback? onStartVideoCall;
  final VoidCallback? onOpenChat;
  final VoidCallback? onSearchChat;
  final VoidCallback? onClearChat;

  @override
  State<HabeshaMemberProfileScreen> createState() =>
      _HabeshaMemberProfileScreenState();
}

class _HabeshaMemberProfileScreenState
    extends State<HabeshaMemberProfileScreen> {
  static const Color _bgPlum = Color(0xFF1A0B1E);
  static const Color _surfacePlum = Color(0xFF28122E);
  static const Color _champagneGold = Color(0xFFE6C27A);


  bool _muteNotifications = false;
  bool _mediaVisibility = true;
  bool _chatLock = false;
  bool _restrictChat = false;
  bool _isFavorite = false;
  bool _isBlocked = false;
  String _disappearingTimer = 'Off';

  String get _displayPhone {
    final hash = widget.member.name.hashCode.abs();
    final p1 = 200 + (hash % 700);
    final p2 = 1000 + ((hash ~/ 7) % 8999);
    return '+1 (416) $p1-$p2';
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: _surfacePlum,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }


  void _openFullScreenPhoto(String path, {required bool isAsset}) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            iconTheme: const IconThemeData(color: Colors.white),
            title: Text(
              widget.member.name,
              style: const TextStyle(color: Colors.white),
            ),
          ),
          body: Center(
            child: InteractiveViewer(
              child: isAsset
                  ? Image.asset(path, fit: BoxFit.contain)
                  : (kIsWeb
                      ? Image.network(path, fit: BoxFit.contain)
                      : Image.file(File(path), fit: BoxFit.contain)),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickDisappearingMessages() async {
    final options = ['24 hours', '7 days', '90 days', 'Off'];
    final chosen = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: _surfacePlum,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Disappearing messages',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            ...options.map(
              (opt) => ListTile(
                title: Text(opt, style: const TextStyle(color: Colors.white)),
                trailing: _disappearingTimer == opt
                    ? const Icon(Icons.check, color: _champagneGold)
                    : null,
                onTap: () => Navigator.of(ctx).pop(opt),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (chosen != null && mounted) {
      setState(() => _disappearingTimer = chosen);
      _snack('Disappearing messages set to $chosen');
    }
  }

    String? _customNickname;
  String? _customNotes;
  final Set<String> _memberLists = <String>{'Favorites'};

  void _launchCall({required bool isVideo}) {
    final member = widget.member;
    final handle = '@${member.name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}';
    final audioMode = ActiveCallMode.values.firstWhere(
      (m) => m != ActiveCallMode.video,
      orElse: () => ActiveCallMode.video,
    );
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CallAndCameraScreen(
          contactName: _customNickname?.trim().isNotEmpty == true
              ? _customNickname!.trim()
              : member.name,
          contactHandle: handle,
          initialMode: isVideo ? ActiveCallMode.video : audioMode,
        ),
      ),
    );
  }

  void _showProfileSearchSheet() {
    final member = widget.member;
    var query = '';
    final searchableItems = <String>[
      'Name: ${member.name}',
      'Location: ${member.city}, ${member.country}',
      'Bio: ${member.bio}',
      if (member.interests.isNotEmpty) 'Interests: ${member.interests.join(", ")}',
      if (_customNotes?.isNotEmpty == true) 'Note: $_customNotes',
    ];

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: _surfacePlum,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetCtx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final matches = query.trim().isEmpty
              ? searchableItems
              : searchableItems
                  .where((item) => item.toLowerCase().contains(query.toLowerCase()))
                  .toList();
          return Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Search with ${member.name}',
                  style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                TextField(
                  autofocus: true,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search bio, interests, city, or notes...',
                    hintStyle: const TextStyle(color: Colors.white54),
                    prefixIcon: const Icon(Icons.search, color: Color(0xFFE6C27A)),
                    filled: true,
                    fillColor: Colors.black26,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (val) => setSheetState(() => query = val),
                ),
                const SizedBox(height: 12),
                if (matches.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text('No matching profile details found.', style: TextStyle(color: Colors.white70)),
                  )
                else
                  ...matches.map(
                    (item) => ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.manage_search, color: Color(0xFFE6C27A)),
                      title: Text(item, style: const TextStyle(color: Colors.white)),
                    ),
                  ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(sheetCtx).pop();
                        widget.onOpenChat?.call();
                      },
                      child: const Text('Open Chat', style: TextStyle(color: Color(0xFFE6C27A))),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(sheetCtx).pop(),
                      child: const Text('Close', style: TextStyle(color: Colors.white70)),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showShareContactSheet() {
    final member = widget.member;
    final shareCard =
        '${member.name} (${member.city}, ${member.country})\nBio: ${member.bio}\ndiaspora://member/${member.id}';
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _surfacePlum,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetCtx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Share ${member.name}',
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(12)),
                child: Text(shareCard, style: const TextStyle(color: Colors.white70, fontSize: 13)),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(sheetCtx).pop(),
                    child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE6C27A),
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: shareCard));
                      if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                      _snack('Copied ${member.name}\'s contact card to clipboard');
                    },
                    icon: const Icon(Icons.copy, size: 18),
                    label: const Text('Copy Contact Card'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditContactDialog() {
    final member = widget.member;
    final nameCtrl = TextEditingController(text: _customNickname ?? member.name);
    final noteCtrl = TextEditingController(text: _customNotes ?? '');
    showDialog<void>(
      context: context,
      builder: (dlgCtx) => AlertDialog(
        backgroundColor: _surfacePlum,
        title: const Text('Edit Contact', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Display nickname',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: noteCtrl,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Private note',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dlgCtx).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _customNickname = nameCtrl.text.trim();
                _customNotes = noteCtrl.text.trim();
              });
              Navigator.of(dlgCtx).pop();
              _snack('Saved contact details');
            },
            child: const Text('Save', style: TextStyle(color: Color(0xFFE6C27A))),
          ),
        ],
      ),
    );
  }

  void _showAddressBookDialog() {
    final member = widget.member;
    final displayName = _customNickname?.isNotEmpty == true ? _customNickname! : member.name;
    final handle = '@${member.name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}';
    showDialog<void>(
      context: context,
      builder: (dlgCtx) => AlertDialog(
        backgroundColor: _surfacePlum,
        title: Text(displayName, style: const TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Handle: $handle', style: const TextStyle(color: Color(0xFFE6C27A))),
            const SizedBox(height: 8),
            Text('Location: ${member.city}, ${member.country}', style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 6),
            Text('Status: ${member.isOnline ? "Online" : "Offline"}', style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 6),
            Text('Lists: ${_memberLists.isEmpty ? "None" : _memberLists.join(", ")}', style: const TextStyle(color: Colors.white70)),
            if (_customNotes?.isNotEmpty == true) ...[
              const SizedBox(height: 8),
              Text('Notes: $_customNotes', style: const TextStyle(color: Colors.white)),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dlgCtx).pop(),
            child: const Text('OK', style: TextStyle(color: Color(0xFFE6C27A))),
          ),
        ],
      ),
    );
  }

  void _showAddToListSheet() {
    const availableLists = <String>['Favorites', 'Close Friends', 'Diaspora Circle', 'Family'];
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _surfacePlum,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetCtx) => StatefulBuilder(
        builder: (ctx, setSheetState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add ${widget.member.name} to list',
                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                ...availableLists.map(
                  (listName) => CheckboxListTile(
                    value: _memberLists.contains(listName),
                    activeColor: const Color(0xFFE6C27A),
                    checkColor: Colors.black,
                    title: Text(listName, style: const TextStyle(color: Colors.white)),
                    onChanged: (checked) {
                      setState(() {
                        if (checked == true) {
                          _memberLists.add(listName);
                        } else {
                          _memberLists.remove(listName);
                        }
                      });
                      setSheetState(() {});
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.of(sheetCtx).pop(),
                    child: const Text(
                      'Done',
                      style: TextStyle(color: Color(0xFFE6C27A), fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  void _showSecurityCodeDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _surfacePlum,
        title: const Text(
          'Verify security code',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Messages and calls with ${widget.member.name} are end-to-end encrypted.\n\n'
          '48291 03948 77120 55912\n'
          '91823 44019 66281 10492',
          style: const TextStyle(color: Colors.white70, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK', style: TextStyle(color: _champagneGold)),
          ),
        ],
      ),
    );
  }

  Widget _quickActionButton(IconData icon, String label, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: _surfacePlum,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _champagneGold.withValues(alpha: 0.22),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: _champagneGold, size: 22),
              const SizedBox(height: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionCard(List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Material(
        color: _surfacePlum,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: Column(children: children),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final member = widget.member;
    final totalPhotos = 1;

    return Scaffold(
      backgroundColor: _bgPlum,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 310,
            pinned: true,
            backgroundColor: _bgPlum,
            iconTheme: const IconThemeData(color: Colors.white),
            actions: [
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert, color: Colors.white),
                color: _surfacePlum,
                onSelected: (value) {
                  switch (value) {
            case 'share':
              _showShareContactSheet();
            case 'edit':
              _showEditContactDialog();
            case 'address_book':
              _showAddressBookDialog();
            case 'add_list':
              _showAddToListSheet();
            case 'security':
              _showSecurityCodeDialog();
          }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: 'share',
                    child: Text('Share', style: TextStyle(color: Colors.white)),
                  ),
                  PopupMenuItem(
                    value: 'edit',
                    child: Text('Edit', style: TextStyle(color: Colors.white)),
                  ),
                  PopupMenuItem(
                    value: 'address_book',
                    child: Text(
                      'View in address book',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'add_list',
                    child: Text(
                      'Add to list',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'security',
                    child: Text(
                      'Verify security code',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: GestureDetector(
                onTap: () => _openFullScreenPhoto(member.assetPath, isAsset: true),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      member.assetPath,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                      errorBuilder: (_, _, _) => Container(
                        color: _surfacePlum,
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.person,
                          size: 72,
                          color: Colors.white54,
                        ),
                      ),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.4),
                            Colors.transparent,
                            _bgPlum,
                          ],
                          stops: const [0.0, 0.55, 1.0],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Name, age, phone number & location
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
                  child: Column(
                    children: [
                      Text(
                        '${member.name}, ${member.age}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _displayPhone,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            color: _champagneGold,
                            size: 15,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${member.city}, ${member.country}',
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 13,
                            ),
                          ),
                          if (member.isOnline) ...[
                            const SizedBox(width: 8),
                            const Text(
                              '• Online',
                              style: TextStyle(
                                color: Colors.greenAccent,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),

                // Quick actions row (Audio, Video, Chat, Search)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      _quickActionButton(
                        Icons.call_outlined,
                        'Audio',
                        widget.onStartAudioCall ??
                            () => _launchCall(isVideo: false),
                      ),
                      const SizedBox(width: 8),
                      _quickActionButton(
                        Icons.videocam_outlined,
                        'Video',
                        widget.onStartVideoCall ??
                            () => _launchCall(isVideo: true),
                      ),
                      const SizedBox(width: 8),
                      _quickActionButton(
                        Icons.chat_bubble_outline,
                        'Chat',
                        widget.onOpenChat ?? () => Navigator.of(context).pop(),
                      ),
                      const SizedBox(width: 8),
                      _quickActionButton(
                        Icons.search,
                        'Search',
                        widget.onSearchChat ??
                            _showProfileSearchSheet,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // About & Interests
                _sectionCard([
                  ListTile(
                    title: Text(
                      member.bio,
                      style: const TextStyle(color: Colors.white, fontSize: 14.5),
                    ),
                    subtitle: const Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Text(
                        'About',
                        style: TextStyle(color: Colors.white54, fontSize: 12),
                      ),
                    ),
                  ),
                  if (member.interests.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: member.interests
                              .map(
                                (tag) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _bgPlum,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: _champagneGold.withValues(alpha: 0.4),
                                    ),
                                  ),
                                  child: Text(
                                    tag,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),
                ]),

                // Photos & Media Gallery with Add Photo option
                _sectionCard([
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 12, 8),
                    child: Row(
                      children: [
                        Text(
                          'Photos & Media ($totalPhotos)',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 92,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                      children: [
                        GestureDetector(
                          onTap: () => _openFullScreenPhoto(
                            member.assetPath,
                            isAsset: true,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              member.assetPath,
                              width: 78,
                              height: 78,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ]),

                // Notifications & Media visibility
                _sectionCard([
                  SwitchListTile(
                    secondary: const Icon(
                      Icons.notifications_none,
                      color: Colors.white70,
                    ),
                    title: const Text(
                      'Mute notifications',
                      style: TextStyle(color: Colors.white),
                    ),
                    activeThumbColor: _champagneGold,
                    value: _muteNotifications,
                    onChanged: (v) => setState(() => _muteNotifications = v),
                  ),
                  SwitchListTile(
                    secondary: const Icon(
                      Icons.photo_library_outlined,
                      color: Colors.white70,
                    ),
                    title: const Text(
                      'Media visibility',
                      style: TextStyle(color: Colors.white),
                    ),
                    activeThumbColor: _champagneGold,
                    value: _mediaVisibility,
                    onChanged: (v) => setState(() => _mediaVisibility = v),
                  ),
                ]),

                // Privacy & Security (Encryption, Disappearing, Chat lock, Restrict)
                _sectionCard([
                  ListTile(
                    leading: const Icon(Icons.lock_outline, color: Colors.white70),
                    title: const Text(
                      'Encryption',
                      style: TextStyle(color: Colors.white),
                    ),
                    subtitle: const Text(
                      'Messages and calls are end-to-end encrypted. Tap to verify.',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                    onTap: _showSecurityCodeDialog,
                  ),
                  ListTile(
                    leading: const Icon(Icons.timer_outlined, color: Colors.white70),
                    title: const Text(
                      'Disappearing messages',
                      style: TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      _disappearingTimer,
                      style: const TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                    onTap: _pickDisappearingMessages,
                  ),
                  SwitchListTile(
                    secondary: const Icon(
                      Icons.phonelink_lock_outlined,
                      color: Colors.white70,
                    ),
                    title: const Text(
                      'Chat lock',
                      style: TextStyle(color: Colors.white),
                    ),
                    subtitle: const Text(
                      'Lock and hide this chat on this device',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                    activeThumbColor: _champagneGold,
                    value: _chatLock,
                    onChanged: (v) => setState(() => _chatLock = v),
                  ),
                  SwitchListTile(
                    secondary: const Icon(
                      Icons.shield_outlined,
                      color: Colors.white70,
                    ),
                    title: const Text(
                      'Restrict chat',
                      style: TextStyle(color: Colors.white),
                    ),
                    activeThumbColor: _champagneGold,
                    value: _restrictChat,
                    onChanged: (v) => setState(() => _restrictChat = v),
                  ),
                ]),

                // Groups & Favorites
                _sectionCard([
                  ListTile(
                    leading: const Icon(Icons.group_add_outlined, color: _champagneGold),
                    title: Text(
                      'Create group with ${member.name}',
                      style: const TextStyle(color: Colors.white),
                    ),
                    onTap: () => _snack('Creating group with ${member.name}...'),
                  ),
                  ListTile(
                    leading: Icon(
                      _isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: _champagneGold,
                    ),
                    title: Text(
                      _isFavorite ? 'Remove from Favorites' : 'Add to Favorites',
                      style: const TextStyle(color: Colors.white),
                    ),
                    onTap: () {
                      setState(() => _isFavorite = !_isFavorite);
                      _snack(
                        _isFavorite
                            ? 'Added ${member.name} to Favorites'
                            : 'Removed ${member.name} from Favorites',
                      );
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.delete_outline, color: Colors.white70),
                    title: const Text(
                      'Clear chat',
                      style: TextStyle(color: Colors.white),
                    ),
                    onTap: widget.onClearChat ??
                        () => _snack('Chat history cleared'),
                  ),
                ]),

                // Block & Report
                _sectionCard([
                  ListTile(
                    leading: const Icon(Icons.block, color: Colors.redAccent),
                    title: Text(
                      _isBlocked ? 'Unblock ${member.name}' : 'Block ${member.name}',
                      style: const TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () {
                      setState(() => _isBlocked = !_isBlocked);
                      _snack(
                        _isBlocked
                            ? 'Blocked ${member.name}'
                            : 'Unblocked ${member.name}',
                      );
                    },
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.thumb_down_alt_outlined,
                      color: Colors.redAccent,
                    ),
                    title: Text(
                      'Report ${member.name}',
                      style: const TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () => _snack('Reported ${member.name}'),
                  ),
                ]),
                const SizedBox(height: 28),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

