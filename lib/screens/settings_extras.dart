import 'package:flutter/material.dart';

class SettingsQrBarcodePainter extends CustomPainter {
  SettingsQrBarcodePainter({
    required this.seed,
    required this.fg,
    required this.bg,
  });

  final int seed;
  final Color fg;
  final Color bg;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = bg);
    const cells = 21;
    final cell = size.width / cells;
    final paint = Paint()..color = fg;

    void drawFinder(int r0, int c0) {
      for (var r = 0; r < 7; r++) {
        for (var c = 0; c < 7; c++) {
          final border = r == 0 || r == 6 || c == 0 || c == 6;
          final inner = r >= 2 && r <= 4 && c >= 2 && c <= 4;
          if (border || inner) {
            canvas.drawRect(
              Rect.fromLTWH((c0 + c) * cell, (r0 + r) * cell, cell, cell),
              paint,
            );
          }
        }
      }
    }

    drawFinder(0, 0);
    drawFinder(0, cells - 7);
    drawFinder(cells - 7, 0);

    for (var r = 0; r < cells; r++) {
      for (var c = 0; c < cells; c++) {
        final inFinder = (r < 8 && c < 8) ||
            (r < 8 && c >= cells - 8) ||
            (r >= cells - 8 && c < 8);
        if (inFinder) continue;
        final hash =
            ((r * 73856093) ^ (c * 19349663) ^ (seed * 83492791)).abs();
        if (hash % 3 != 0) {
          canvas.drawRect(
            Rect.fromLTWH(c * cell, r * cell, cell * 0.94, cell * 0.94),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant SettingsQrBarcodePainter old) =>
      old.seed != seed || old.fg != fg || old.bg != bg;
}

void showLinkDeviceDialog(BuildContext context, Color gold) {
  var seed = 409;
  showDialog<void>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setS) => AlertDialog(
        backgroundColor: const Color(0xFF24132C),
        title: const Text(
          'Link Desktop or Device',
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: CustomPaint(
                size: const Size(180, 180),
                painter: SettingsQrBarcodePainter(
                  seed: seed,
                  fg: const Color(0xFF160B1B),
                  bg: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Pairing code: HG-${1000 + (seed % 8999)}',
              style: TextStyle(color: gold, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            const Text(
              'Scan this barcode from another device or desktop to link.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => setS(() => seed += 17),
            child: Text('Refresh code', style: TextStyle(color: gold)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close', style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    ),
  );
}

class SettingsExtraHeaderAndSections extends StatefulWidget {
  const SettingsExtraHeaderAndSections({
    super.key,
    required this.gold,
    required this.onClearCache,
  });

  final Color gold;
  final VoidCallback onClearCache;

  @override
  State<SettingsExtraHeaderAndSections> createState() =>
      _SettingsExtraHeaderAndSectionsState();
}

class _SettingsExtraHeaderAndSectionsState
    extends State<SettingsExtraHeaderAndSections> {
  bool _showSearch = false;
  String _searchQuery = '';
  bool _appNotifSound = true;
  bool _appNotifVibrate = true;
  bool _appNotifBadge = true;
  bool _powerSaving = false;
  bool _futurePrivacyLock = false;
  bool _enterToSend = true;
  bool _mediaAutoLoad = true;
  bool _screenLock = false;
  final List<String> _linkedAccounts = ['Primary (@habesha_gold)'];
  final List<String> _favoriteChats = ['Meron Alemu', 'Dawit Bekele'];

  void _showInfoSheet(String title, String body, {List<String>? bullets}) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF24132C),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(body, style: const TextStyle(color: Colors.white70)),
            if (bullets != null) ...[
              const SizedBox(height: 10),
              for (final b in bullets)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    '- $b',
                    style: TextStyle(color: widget.gold),
                  ),
                ),
            ],
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text('Done', style: TextStyle(color: widget.gold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openAddAccountDialog() {
    final ctrl = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF24132C),
        title: const Text('Add account', style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: ctrl,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: '@handle or phone number',
            hintStyle: TextStyle(color: Colors.white54),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final raw = ctrl.text.trim();
              final nextNum = _linkedAccounts.length + 1;
              final label = raw.isEmpty ? 'Account $nextNum' : raw;
              setState(() => _linkedAccounts.add(label));
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Added $label')),
              );
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _openChatSettingSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF24132C),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Chat setting',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Material(
                color: Colors.transparent,
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text(
                        'Enter key sends message',
                        style: TextStyle(color: Colors.white),
                      ),
                      value: _enterToSend,
                      onChanged: (v) {
                        setS(() => _enterToSend = v);
                        setState(() {});
                      },
                    ),
                    SwitchListTile(
                      title: const Text(
                        'Auto-download chat media on Wi-Fi',
                        style: TextStyle(color: Colors.white),
                      ),
                      value: _mediaAutoLoad,
                      onChanged: (v) {
                        setS(() => _mediaAutoLoad = v);
                        setState(() {});
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openPrivacySecuritySheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF24132C),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Private security',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Material(
                color: Colors.transparent,
                child: SwitchListTile(
                  title: const Text(
                    'App passcode & biometric lock',
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: const Text(
                    'Require unlock after 5 minutes idle',
                    style: TextStyle(color: Colors.white60),
                  ),
                  value: _screenLock,
                  onChanged: (v) {
                    setS(() => _screenLock = v);
                    setState(() {});
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openAskQuestionSheet() {
    final ctrl = TextEditingController();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF24132C),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Ask a Question',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: ctrl,
              maxLines: 3,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'How can we help with Habesha Gold?',
                hintStyle: TextStyle(color: Colors.white54),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Question sent to support')),
                );
              },
              child: const Text('Send'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gold = widget.gold;
    bool match(String text) =>
        _searchQuery.trim().isEmpty ||
        text.toLowerCase().contains(_searchQuery.trim().toLowerCase());

    Widget card(String heading, List<Widget> tiles) {
      if (tiles.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text(
            heading,
            style: TextStyle(
              color: gold,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Material(
            color: const Color(0xFF24132C),
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: Column(children: tiles),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Material(
          color: const Color(0xFF24132C),
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: gold,
                  child: const Icon(Icons.person, color: Color(0xFF24132C)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'My Account - ${_linkedAccounts.first}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${_linkedAccounts.length} linked - Tap QR to pair',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Search settings',
                  icon: Icon(
                    _showSearch ? Icons.close : Icons.search,
                    color: gold,
                  ),
                  onPressed: () => setState(() {
                    _showSearch = !_showSearch;
                    if (!_showSearch) _searchQuery = '';
                  }),
                ),
                IconButton(
                  tooltip: 'Link device QR',
                  icon: Icon(Icons.qr_code_2, color: gold),
                  onPressed: () => showLinkDeviceDialog(context, gold),
                ),
                PopupMenuButton<String>(
                  tooltip: 'Quick account & privacy menu',
                  color: const Color(0xFF24132C),
                  icon: Icon(Icons.more_vert, color: gold),
                  onSelected: (v) {
                    if (v == 'signin') _openAddAccountDialog();
                    if (v == 'link') showLinkDeviceDialog(context, gold);
                    if (v == 'privacy') _openPrivacySecuritySheet();
                    if (v == 'location_block') {
                      _showInfoSheet(
                        'Online, Location & Blocked Controls',
                        'Your active visibility and safety controls (also available below in the main list):',
                        bullets: [
                          'Hide online status & Last seen: Managed in Privacy rows below',
                          'City & Diaspora Location filter: Active in Discovery & Region',
                          'Blocked contacts: Protected from calling or messaging you',
                        ],
                      );
                    }
                    if (v == 'help') _openAskQuestionSheet();
                    if (v == 'signout') {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Signed out of current session'),
                        ),
                      );
                    }
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(
                      value: 'signin',
                      child: Text('Sign in / Add account', style: TextStyle(color: Colors.white)),
                    ),
                    PopupMenuItem(
                      value: 'link',
                      child: Text('Link device (QR)', style: TextStyle(color: Colors.white)),
                    ),
                    PopupMenuItem(
                      value: 'privacy',
                      child: Text('Privacy & Security lock', style: TextStyle(color: Colors.white)),
                    ),
                    PopupMenuItem(
                      value: 'location_block',
                      child: Text('Last seen, City & Blocked', style: TextStyle(color: Colors.white)),
                    ),
                    PopupMenuItem(
                      value: 'help',
                      child: Text('Help & Ask a question', style: TextStyle(color: Colors.white)),
                    ),
                    PopupMenuDivider(),
                    PopupMenuItem(
                      value: 'signout',
                      child: Text('Sign out', style: TextStyle(color: Color(0xFFFF8A80))),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (_showSearch)
          Padding(
            padding: const EdgeInsets.only(top: 10, bottom: 4),
            child: TextField(
              autofocus: true,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search settings...',
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: Icon(Icons.search, color: gold),
              ),
              onChanged: (v) => setState(() => _searchQuery = v),
            ),
          ),
        card('Account & Device Linking', [
          if (match('Add account'))
            ListTile(
              leading: Icon(Icons.person_add_alt_1, color: gold),
              title: const Text(
                'Add account',
                style: TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                '${_linkedAccounts.length} active (${_linkedAccounts.join(", ")})',
                style: const TextStyle(color: Colors.white60),
              ),
              trailing: Icon(Icons.chevron_right, color: gold),
              onTap: _openAddAccountDialog,
            ),
          if (match('Link device barcode'))
            ListTile(
              leading: Icon(Icons.qr_code_scanner, color: gold),
              title: const Text(
                'Link device barcode',
                style: TextStyle(color: Colors.white),
              ),
              trailing: Icon(Icons.chevron_right, color: gold),
              onTap: () => showLinkDeviceDialog(context, gold),
            ),
          if (match('Device power saving'))
            SwitchListTile(
              secondary: Icon(Icons.battery_saver, color: gold),
              title: const Text(
                'Device power saving',
                style: TextStyle(color: Colors.white),
              ),
              value: _powerSaving,
              onChanged: (v) => setState(() => _powerSaving = v),
            ),
        ]),
        card('App Notifications (Separate)', [
          if (match('App notification sound'))
            SwitchListTile(
              secondary: Icon(Icons.notifications_active, color: gold),
              title: const Text(
                'App notification sound',
                style: TextStyle(color: Colors.white),
              ),
              value: _appNotifSound,
              onChanged: (v) => setState(() => _appNotifSound = v),
            ),
          if (match('Kind of notification'))
            SwitchListTile(
              secondary: Icon(Icons.vibration, color: gold),
              title: const Text(
                'Kind of notification',
                style: TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                _appNotifVibrate && _appNotifBadge
                    ? 'Vibrate + badge'
                    : 'Custom',
                style: const TextStyle(color: Colors.white60),
              ),
              value: _appNotifVibrate && _appNotifBadge,
              onChanged: (v) => setState(() {
                _appNotifVibrate = v;
                _appNotifBadge = v;
              }),
            ),
        ]),
        card('Chat, Privacy & Storage', [
          if (match('Chat setting'))
            ListTile(
              leading: Icon(Icons.chat_bubble_outline, color: gold),
              title: const Text(
                'Chat setting',
                style: TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                _enterToSend ? 'Enter to send ON' : 'Enter to send OFF',
                style: const TextStyle(color: Colors.white60),
              ),
              trailing: Icon(Icons.chevron_right, color: gold),
              onTap: _openChatSettingSheet,
            ),
          if (match('Private security'))
            ListTile(
              leading: Icon(Icons.lock_outline, color: gold),
              title: const Text(
                'Private security',
                style: TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                _screenLock ? 'Screen lock active' : 'Tap to configure lock',
                style: const TextStyle(color: Colors.white60),
              ),
              trailing: Icon(Icons.chevron_right, color: gold),
              onTap: _openPrivacySecuritySheet,
            ),
          if (match('Future privacy setting'))
            SwitchListTile(
              secondary: Icon(Icons.shield_outlined, color: gold),
              title: const Text(
                'Future privacy setting',
                style: TextStyle(color: Colors.white),
              ),
              value: _futurePrivacyLock,
              onChanged: (v) => setState(() => _futurePrivacyLock = v),
            ),
          if (match('Data and storage'))
            ListTile(
              leading: Icon(Icons.storage, color: gold),
              title: const Text(
                'Data and storage',
                style: TextStyle(color: Colors.white),
              ),
              subtitle: const Text(
                'Clear cache & view voice codecs',
                style: TextStyle(color: Colors.white60),
              ),
              trailing: Icon(Icons.chevron_right, color: gold),
              onTap: () {
                widget.onClearCache();
                _showInfoSheet(
                  'Data and storage',
                  'Media cache cleared. Audio codecs stay available for calls:',
                  bullets: [
                    'Opus (HD): High-clarity voice over Wi-Fi / 5G',
                    'AAC: Balanced mobile audio quality',
                    'AMR: Low-data fallback for weak signal',
                  ],
                );
              },
            ),
          if (match('Chat favorite'))
            ListTile(
              leading: Icon(Icons.star_border, color: gold),
              title: const Text(
                'Chat favorite',
                style: TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                _favoriteChats.join(', '),
                style: const TextStyle(color: Colors.white60),
              ),
              trailing: Icon(Icons.chevron_right, color: gold),
              onTap: () => _showInfoSheet(
                'Chat favorites',
                'Pinned priority conversations:',
                bullets: _favoriteChats,
              ),
            ),
        ]),
        card('Habesha Gold & Support', [
          if (match('Habesha Gold Premium'))
            ListTile(
              leading: Icon(Icons.workspace_premium, color: gold),
              title: const Text(
                'Habesha Gold Premium',
                style: TextStyle(color: Colors.white),
              ),
              trailing: Icon(Icons.chevron_right, color: gold),
              onTap: () => _showInfoSheet(
                'Habesha Gold Premium',
                'Unlock priority diaspora matching, HD voice/video, and exclusive gold badges.',
                bullets: [
                  'Unlimited region switches',
                  'HD Opus voice & zero-lag media',
                  'Gold crown badge on your profile',
                ],
              ),
            ),
          if (match('Habesha Gold Status'))
            ListTile(
              leading: Icon(Icons.verified, color: gold),
              title: const Text(
                'Habesha Gold Status',
                style: TextStyle(color: Colors.white),
              ),
              trailing: Icon(Icons.chevron_right, color: gold),
              onTap: () => _showInfoSheet(
                'Habesha Gold Status',
                'Your account is in good standing with verified member status active.',
              ),
            ),
          if (match('Habesha Gold Business'))
            ListTile(
              leading: Icon(Icons.business_center, color: gold),
              title: const Text(
                'Habesha Gold Business',
                style: TextStyle(color: Colors.white),
              ),
              trailing: Icon(Icons.chevron_right, color: gold),
              onTap: () => _showInfoSheet(
                'Habesha Gold Business',
                'Tools for community shops, creators, and diaspora services.',
                bullets: [
                  'Auto-reply & business hours',
                  'Product showcase catalog',
                  'Broadcast lists for customers',
                ],
              ),
            ),
          if (match('Ask a question'))
            ListTile(
              leading: Icon(Icons.help_outline, color: gold),
              title: const Text(
                'Ask a question',
                style: TextStyle(color: Colors.white),
              ),
              trailing: Icon(Icons.chevron_right, color: gold),
              onTap: _openAskQuestionSheet,
            ),
        ]),
        const SizedBox(height: 16),
      ],
    );
  }
}