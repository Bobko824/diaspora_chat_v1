import 'settings_extras.dart';
import 'package:flutter/material.dart';
import '../copy/app_copy.dart';
import '../models/settings_state.dart';
import '../services/offline_sync_queue.dart';
import '../services/settings_store.dart';
import '../widgets/app_end_footer.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const Color _champagneGold = Color(0xFFE5C158);
  static const Color _bg = Color(0xFF190A14);
  static const Color _cardBg = Color(0xFF261220);
  static const Color _gold = Color(0xFFD4AF6A);
  static const Color _muted = Color(0xFFB8A4B0);

  bool _isSyncing = false;

 String _tr(AppLanguage lang, String key, String fallback) {
  final value = AppCopy.t(lang, key, fallback).trim();
  if (value.isEmpty || value == key.replaceAll('_', ' ')) {
    return fallback;
  }
  return value;
}

Future<void> _retrySync() async {
  if (_isSyncing) return;
  setState(() => _isSyncing = true);
  final flushed = await OfflineSyncQueue.instance.retrySyncNow();
  if (!mounted) return;
  setState(() => _isSyncing = false);
  final lang = SettingsStore.instance.state.value.appLanguage;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        flushed > 0
            ? _tr(lang, 'synced_queue_items', 'Synced {count} queued item(s).')
    .replaceAll('{count}', '$flushed')
            : _tr(lang, 'no_queued_items', 'No queued items to retry.'),
      ),
    ),
  );
}
  Future<void> _confirmActionDialog({
  required String title,
  required String body,
  required String confirmLabel,
  required VoidCallback onConfirm,
}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: _cardBg,
      title: Text(title, style: const TextStyle(color: Colors.white)),
      content: Text(body, style: const TextStyle(color: _muted)),
      actions: [
          IconButton(
            tooltip: 'Search settings',
            icon: Icon(_showSearch ? Icons.close : Icons.search),
            onPressed: () => setState(() {
              _showSearch = !_showSearch;
              if (!_showSearch) _searchQuery = '';
            }),
          ),
          PopupMenuButton<String>(
            tooltip: 'More options',
            onSelected: (v) {
              if (v == 'link') showLinkDeviceDialog(context, _champagneGold);
              if (v == 'logout') {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Logged out of current session')),
                );
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'link', child: Text('Link device (QR)')),
              PopupMenuItem(value: 'logout', child: Text('Log out')),
            ],
          ),
        ],
    ),
  );
  if (ok == true) onConfirm();
}

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
      child: Text(
        title,
        style: const TextStyle(
          color: _gold,
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
Widget _card(List<Widget> children) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Material(
        color: Colors.transparent,
        child: Column(children: children),
      ),
    );
  }
 Future<void> _showLanguagePicker(
    BuildContext context,
    AppLanguage current,
  ) async {
    String query = '';
    final selected = await showModalBottomSheet<AppLanguage>(
      context: context,
      isScrollControlled: true,
      backgroundColor: _cardBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final q = query.trim().toLowerCase();
            final filtered = AppLanguage.values.where((l) {
              if (q.isEmpty) return true;
              return l.label.toLowerCase().contains(q) ||
                  l.nativeLabel.toLowerCase().contains(q) ||
                  l.code.toLowerCase().contains(q);
            }).toList();

            return SafeArea(
              child: DraggableScrollableSheet(
                expand: false,
                initialChildSize: 0.72,
                minChildSize: 0.45,
                maxChildSize: 0.92,
                builder: (_, scrollController) {
                  return Column(
                    children: [
          ..._buildExtraSections(_champagneGold),
                      const SizedBox(height: 10),
                      Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: _muted.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                        child: TextField(
                          autofocus: false,
                          style: const TextStyle(color: Colors.white),
                          onChanged: (v) => setModalState(() => query = v),
                          decoration: InputDecoration(
                            hintText: _tr(
                              current,
                              'search_language',
                              'Search language...',
                            ),
                            hintStyle: const TextStyle(color: _muted),
                            prefixIcon: const Icon(Icons.search, color: _gold),
                            filled: true,
                            fillColor: _bg,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 12,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: _gold.withValues(alpha: 0.35),
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: _gold.withValues(alpha: 0.25),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          controller: scrollController,
                          itemCount: filtered.length,
                          itemBuilder: (_, i) {
                            final item = filtered[i];
                            final isSelected = item == current;
                            return ListTile(
                              onTap: () => Navigator.of(sheetCtx).pop(item),
                              title: Text(
                                item.nativeLabel,
                                style: TextStyle(
                                  color: isSelected ? _gold : Colors.white,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                              subtitle: Text(
                                item.label,
                                style: const TextStyle(color: _muted),
                              ),
                              trailing: isSelected
                                  ? const Icon(Icons.check_circle, color: _gold)
                                  : null,
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          },
        );
      },
    );

    if (selected != null && selected != current) {
      SettingsStore.instance.update((c) => c.copyWith(appLanguage: selected));
    }
  }
 
    bool _showSearch = false;
  String _searchQuery = '';
  bool _appNotifSound = true;
  bool _appNotifVibrate = true;
  bool _appNotifBadge = true;
  bool _powerSaving = false;
  bool _futurePrivacyLock = false;
  final List<String> _linkedAccounts = ['Primary (@habesha_gold)'];
  final List<String> _favoriteChats = ['Meron Alemu'];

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
          ..._buildExtraSections(_champagneGold),
            const Text('Ask a Question', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            TextField(controller: ctrl, maxLines: 3, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(hintText: 'How can we help with Habesha Gold?', hintStyle: TextStyle(color: Colors.white54))),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Question sent to support')));
              },
              child: const Text('Send'),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildExtraSections(Color gold) {
    bool match(String title) => _searchQuery.trim().isEmpty || title.toLowerCase().contains(_searchQuery.trim().toLowerCase());
    Widget card(String heading, List<Widget> tiles) {
      final visible = tiles.whereType<Widget>().toList();
      if (visible.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ..._buildExtraSections(_champagneGold),
          const SizedBox(height: 16),
          Text(heading, style: TextStyle(color: gold, fontWeight: FontWeight.w700, fontSize: 14)),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(color: const Color(0xFF24132C), borderRadius: BorderRadius.circular(16)),
            child: Column(children: visible),
          ),
        ],
      );
    }

    return [
      if (match('Profile') || match('Link device') || match('Barcode'))
        Container(
          margin: const EdgeInsets.only(top: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: const Color(0xFF24132C), borderRadius: BorderRadius.circular(16)),
          child: Row(
            children: [
          ..._buildExtraSections(_champagneGold),
              CircleAvatar(radius: 26, backgroundColor: gold, child: const Icon(Icons.person, color: Color(0xFF24132C))),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
          ..._buildExtraSections(_champagneGold),
                    Text(_linkedAccounts.first, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                    const Text('Online • Tap QR to link desktop', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Link device barcode',
                icon: Icon(Icons.qr_code_2, color: gold, size: 28),
                onPressed: () => showLinkDeviceDialog(context, gold),
              ),
            ],
          ),
        ),
      card('Account & Device Linking', [
        if (match('Add account'))
          ListTile(
            leading: Icon(Icons.person_add_alt_1, color: gold),
            title: const Text('Add account', style: TextStyle(color: Colors.white)),
            subtitle: Text('${_linkedAccounts.length} active', style: const TextStyle(color: Colors.white60)),
            onTap: () {
              setState(() => _linkedAccounts.add('Account ${_linkedAccounts.length + 1}'));
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Account added')));
            },
          ),
        if (match('Link device barcode'))
          ListTile(
            leading: Icon(Icons.qr_code_scanner, color: gold),
            title: const Text('Link device barcode', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Pair desktop or companion browser', style: TextStyle(color: Colors.white60)),
            onTap: () => showLinkDeviceDialog(context, gold),
          ),
        if (match('Device power saving'))
          SwitchListTile(
            secondary: Icon(Icons.battery_saver, color: gold),
            title: const Text('Device power saving', style: TextStyle(color: Colors.white)),
            value: _powerSaving,
            onChanged: (v) => setState(() => _powerSaving = v),
          ),
      ]),
      card('App Notifications (Separate)', [
        if (match('Notification sound'))
          SwitchListTile(
            secondary: Icon(Icons.notifications_active, color: gold),
            title: const Text('App notification sound', style: TextStyle(color: Colors.white)),
            value: _appNotifSound,
            onChanged: (v) => setState(() => _appNotifSound = v),
          ),
        if (match('Kind of notification'))
          SwitchListTile(
            secondary: Icon(Icons.vibration, color: gold),
            title: const Text('Kind of notification (Vibration & Badge)', style: TextStyle(color: Colors.white)),
            subtitle: Text(_appNotifVibrate && _appNotifBadge ? 'Sound + vibrate + badge' : 'Custom'),
            value: _appNotifVibrate && _appNotifBadge,
            onChanged: (v) => setState(() {
              _appNotifVibrate = v;
              _appNotifBadge = v;
            }),
          ),
      ]),
      card('Chat, Privacy & Storage', [
        if (match('Chat setting'))
          ListTile(leading: Icon(Icons.chat_bubble_outline, color: gold), title: const Text('Chat setting', style: TextStyle(color: Colors.white)), subtitle: const Text('Enter to send, media auto-load', style: TextStyle(color: Colors.white60)), onTap: () {}),
        if (match('Private security'))
          ListTile(leading: Icon(Icons.lock_outline, color: gold), title: const Text('Private security', style: TextStyle(color: Colors.white)), subtitle: const Text('Screen lock & session checks', style: TextStyle(color: Colors.white60)), onTap: () {}),
        if (match('Future privacy setting'))
          SwitchListTile(
            secondary: Icon(Icons.shield_outlined, color: gold),
            title: const Text('Future privacy setting', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Auto-apply upcoming privacy guards', style: TextStyle(color: Colors.white60)),
            value: _futurePrivacyLock,
            onChanged: (v) => setState(() => _futurePrivacyLock = v),
          ),
        if (match('Data and storage'))
          ListTile(
            leading: Icon(Icons.storage, color: gold),
            title: const Text('Data and storage', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Clear media cache', style: TextStyle(color: Colors.white60)),
            onTap: () {
              SettingsStore.instance.clearMediaCache();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Media cache cleared')));
            },
          ),
        if (match('Chat favorite'))
          ListTile(
            leading: Icon(Icons.star_border, color: gold),
            title: const Text('Chat favorite', style: TextStyle(color: Colors.white)),
            subtitle: Text(_favoriteChats.join(', '), style: const TextStyle(color: Colors.white60)),
            onTap: () {},
          ),
      ]),
      card('Habesha Gold & Support', [
        if (match('Habasha Gold Premium'))
          ListTile(leading: Icon(Icons.workspace_premium, color: gold), title: const Text('Habasha Gold Premium', style: TextStyle(color: Colors.white)), onTap: () {}),
        if (match('Habasha Gold Status'))
          ListTile(leading: Icon(Icons.verified, color: gold), title: const Text('Habasha Gold Status', style: TextStyle(color: Colors.white)), onTap: () {}),
        if (match('Habasha Gold Business'))
          ListTile(leading: Icon(Icons.business_center, color: gold), title: const Text('Habasha Gold Business', style: TextStyle(color: Colors.white)), onTap: () {}),
        if (match('Ask a question'))
          ListTile(leading: Icon(Icons.help_outline, color: gold), title: const Text('Ask a question', style: TextStyle(color: Colors.white)), onTap: _openAskQuestionSheet),
      ]),
      const SizedBox(height: 16),
      OutlinedButton.icon(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Logged out of current session'))),
        icon: const Icon(Icons.logout),
        label: const Text('Log out'),
      ),
    ];
  }

  /// $marker
  @override
  @override
  Widget build(BuildContext context) {
    return Container(
      color: _bg,
      child: ValueListenableBuilder<SettingsState>(
        valueListenable: SettingsStore.instance.state,
        builder: (context, s, _) {
          final lang = s.appLanguage;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
          ..._buildExtraSections(_champagneGold),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _gold.withValues(alpha: 0.45)),
                ),
                child: Row(
                  children: [
          ..._buildExtraSections(_champagneGold),
                    const Icon(Icons.settings, color: _gold, size: 28),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
          ..._buildExtraSections(_champagneGold),
                          Text(
                            _tr(lang, 'settings_title', 'Settings'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _tr(
                              lang,
                              'settings_summary',
                              '${s.appLanguage.label} • ${s.goldBalance} gold',
                            ),
                            style: const TextStyle(color: _muted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // 2. Dating & Discovery
            _sectionHeader(
            _tr(lang, 'section_dating_discovery', 'Dating & Discovery'),
          ),
          _card([
            SwitchListTile(
              value: s.discoveryEnabled,
              onChanged: (v) => SettingsStore.instance.update(
                (c) => c.copyWith(discoveryEnabled: v),
              ),
              title: Text(
                _tr(lang, 'discovery_mode', 'Discovery mode'),
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                _tr(
                  lang,
                  'discovery_mode_subtitle',
                  'Show your profile in discovery feeds',
                ),
                style: const TextStyle(color: _muted),
              ),
            ),
            ListTile(
              title: Text(
                _tr(lang, 'region_diaspora_filter', 'Region & diaspora filter'),
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                _tr(
                  lang,
                  'region_filter_${s.regionFilter.toLowerCase()}',
                  s.regionFilter,
                ),
                style: const TextStyle(color: _muted),
              ),
              trailing: DropdownButton<String>(
                value: s.regionFilter,
                dropdownColor: _cardBg,
                items: const ['All', 'Ethiopia', 'Canada', 'US']
                    .map((r) => DropdownMenuItem(
              value: r,
              child: Text(_tr(lang, 'region_filter_${r.toLowerCase()}', r)),
            ))
        .toList(),
    onChanged: (v) => SettingsStore.instance.update(
      (c) => c.copyWith(regionFilter: v ?? c.regionFilter),
    ),
  ),
            ),

              ListTile(
            title: Text(
              _tr(lang, 'who_can_message_me', 'Who can message me'),
              style: const TextStyle(color: Colors.white),
            ),
            subtitle: Text(
              _tr(
                lang,
                'message_permission_${s.whoCanMessage.name}',
                s.whoCanMessage.toString(),
              ),
              style: const TextStyle(color: _muted),
            ),
            trailing: SizedBox(width: 155, child: DropdownButton<MessagePermission>(
                    isExpanded: true,
                    value: s.whoCanMessage,
              dropdownColor: _cardBg,
              items: MessagePermission.values
                  .map(
                    (m) => DropdownMenuItem(
                      value: m,
                      child: Text(
                        _tr(
                          lang,
                          'message_permission_${m.name}',
                          m == MessagePermission.matchesOnly ? 'Matches only' : (m == MessagePermission.nobody ? 'Nobody' : 'Everyone'),
                        ),
                      ),
            ),
            ).toList(),
            onChanged: (v) => SettingsStore.instance.update(
              (c) => c.copyWith(whoCanMessage: v ?? c.whoCanMessage),
            ),
          )),
              ),
        ]),

              // 3. Chat, Calls & Media
             _sectionHeader(_tr(lang, 'section_chat_calls_media', 'Chat, Calls & Media')),
                _card([
                SwitchListTile(
                  value: s.readReceipts,
                onChanged: (v) => SettingsStore.instance.update(
                (c) => c.copyWith(readReceipts: v),
              ),
              title: Text(
              _tr(lang, 'read_receipts', 'Read receipts'),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          SwitchListTile(
            value: s.typingIndicators,
            onChanged: (v) => SettingsStore.instance.update(
              (c) => c.copyWith(typingIndicators: v),
            ),
            title: Text(
              _tr(lang, 'typing_indicators', 'Typing indicators'),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          SwitchListTile(
            value: s.audioOnlyCallsFirst,
            onChanged: (v) => SettingsStore.instance.update(
              (c) => c.copyWith(audioOnlyCallsFirst: v),
            ),
            title: Text(
              _tr(lang, 'audio_only_calls_first', 'Audio-only calls first'),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          ListTile(
            title: Text(
              _tr(lang, 'voice_note_codec', 'Voice note codec'),
              style: const TextStyle(color: Colors.white),
            ),
            subtitle: Text(
              _tr(
                lang,
                'voice_note_codec_${s.voiceNoteCodec.name}',
                s.voiceNoteCodec.toString(),
              ),
              style: const TextStyle(color: _muted),
            ),
                  trailing: DropdownButton<VoiceNoteCodec>(
                    value: s.voiceNoteCodec,
                    dropdownColor: _cardBg,
                    items: VoiceNoteCodec.values
                        .map(
                          (c) => DropdownMenuItem(
                            value: c,
                            child: Text(
                  _tr(lang, 'voice_note_codec_${c.name}', c.name),
                ),
              ),
            ).toList(),
                    onChanged: (v) => SettingsStore.instance.update(
                      (c) => c.copyWith(voiceNoteCodec: v ?? c.voiceNoteCodec),
                    ),
                  ),
                ),
                ListTile(
              title: Text(
                _tr(
                  lang,
                  'media_cache_title',
                  'Media cache (${s.localCacheMb} MB)',
                ),
              ),
              subtitle: Text(
                _tr(
                  lang,
                  'media_cache_subtitle',
                  'Cached voice notes and photos',
                ),
                style: const TextStyle(color: _muted),
              ),
             trailing: TextButton(
                onPressed: () {
                  SettingsStore.instance.clearMediaCache();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        _tr(lang, 'media_cache_cleared', 'Media cache cleared'),
                      ),
                    ),
                  );
                },
                
                child: Text(_tr(lang, 'clear', 'Clear')),
              ),
                ),
                ]),
            _sectionHeader(
      _tr(lang, 'section_network_light_mode', 'Network & Africa Light Mode'),
    ),
          _card([
            SwitchListTile(
              value: s.lightMode2G,
              onChanged: SettingsStore.instance.setLightMode2G,
              title: Text(
                _tr(lang, 'light_mode_2g', '2G Light Mode'),
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                _tr(
                  lang,
                  'light_mode_2g_subtitle',
                  'Optimize media and calls for low-bandwidth networks.',
                ),
                style: const TextStyle(color: _muted),
              ),
            ),
            SwitchListTile(
              value: s.dataSaverCap > 0,
              onChanged: (v) => SettingsStore.instance.update(
                (c) => c.copyWith(dataSaverCap: v ? 1 : 0),
              ),
            ),
            ListTile(
            title: Text(
          _tr(
            lang,
            'offline_queue_count',
            '${OfflineSyncQueue.instance.pendingCount} queued',
          ),
        ),
              subtitle: Text(
                _tr(
                  lang,
                  'connection_status_summary',
                  '${s.connectionStatus} • ${s.pingMs} ms',
                ),
                style: const TextStyle(color: _muted),
              ),
              trailing: FilledButton(
                onPressed: _isSyncing ? null : _retrySync,
                child: Text(
                  _isSyncing
                      ? _tr(lang, 'syncing', 'Syncing...')
                      : _tr(lang, 'retry_sync', 'Retry sync'),
                ),
              ),
            ),
            ListTile(
              title: Text(
                _tr(lang, 'server_region', 'Server region'),
                style: const TextStyle(color: Colors.white),
              ),
              trailing: DropdownButton<ServerRegion>(
                value: s.serverRegion,
                dropdownColor: _cardBg,
                items: ServerRegion.values
                    .map(
                      (r) => DropdownMenuItem(
                        value: r,
                        child: Text(
                          _tr(
                            lang,
                            'server_region_${r.name}',
                            r.toString(),
                          ),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (v) => SettingsStore.instance.update(
                  (c) => c.copyWith(serverRegion: v ?? c.serverRegion),
                ),
              ),
            ),
          ]),
              // 5. Language & Accessibility
            _sectionHeader(
            _tr(
              lang,
              'section_language_accessibility',
              'Language & Accessibility',
            ),
          ),
          _card([
          ListTile(
          leading: const Icon(Icons.language, color: _gold),
          title: Text(
            _tr(lang, 'language', 'Language'),
            style: const TextStyle(color: Colors.white),
          ),
          subtitle: Text(
            '${lang.nativeLabel} · ${lang.label}',
            style: const TextStyle(color: _muted),
          ),
          trailing: const Icon(Icons.chevron_right, color: _gold),
          onTap: () => _showLanguagePicker(context, lang),
        ),
              SwitchListTile(
            value: s.autoTranslateChats,
            onChanged: (v) => SettingsStore.instance.update(
              (c) => c.copyWith(autoTranslateChats: v),
            ),
            title: Text(
              _tr(lang, 'auto_translate_chats', 'Auto-translate chats'),
              style: const TextStyle(color: Colors.white),
            ),
              ),
          SwitchListTile(
            value: s.highContrast,
            onChanged: (v) => SettingsStore.instance.update(
              (c) => c.copyWith(highContrast: v),
            ),
            title: Text(
              _tr(lang, 'high_contrast_text', 'High contrast text'),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          // 6. Gold, Gifts & Billing
          _sectionHeader(_tr(lang, 'section_gold_gifts_billing', 'Gold, Gifts & Billing')),
          _card([
            ListTile(
              title: Text(_tr(lang, 'gold_balance', '${s.goldBalance} gold')),
              subtitle: Text(_tr(lang, 'recent_receipts', '${s.recentReceiptsCount} receipts')),
              trailing: OutlinedButton(
                onPressed: () => SettingsStore.instance.topUpGold(50),
                child: Text(_tr(lang, 'top_up_gold', '+50 gold')),
                  ),
                ),
                SwitchListTile(
                  value: s.confirmBeforeGoldGifts,
                  onChanged: (v) => SettingsStore.instance.update(
                    (c) => c.copyWith(confirmBeforeGoldGifts: v),
                  ),
               title: Text(
              _tr(
                lang,
                'confirm_before_gold_gifts',
                'Confirm before sending gold gifts',
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ]),

        // 7. Privacy, Safety & Support
        _sectionHeader(
          _tr(
            lang,
            'section_privacy_safety_support',
            'Privacy, Safety & Support',
          ),
        ),
        _card([
          SwitchListTile(
            value: s.hideOnlineStatus,
            onChanged: (v) => SettingsStore.instance.update(
              (c) => c.copyWith(hideOnlineStatus: v),
            ),
          
          title: Text(
            _tr(lang, 'hide_online_status', 'Hide online status'),
            style: const TextStyle(color: Colors.white),
          ),
                ),
                SwitchListTile(
                  value: s.hideLastSeen,
                  onChanged: (v) => SettingsStore.instance.update(
                    (c) => c.copyWith(hideLastSeen: v),
                  ),
                 title: Text(
              _tr(lang, 'hide_last_seen', 'Hide last seen'),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          SwitchListTile(
            value: s.hideCityLocation,
            onChanged: (v) => SettingsStore.instance.update(
              (c) => c.copyWith(hideCityLocation: v),
            ),
            title: Text(
              _tr(lang, 'hide_city_location', 'Hide city location'),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          ListTile(
            title: Text(
              _tr(
                lang,
                'blocked_muted_summary',
                '${s.blockedUsersCount} blocked • ${s.mutedUsersCount} muted',
              ),
            ),
            subtitle: Text(
              _tr(
                lang,
                'safety_tips_gold_receipts',
                'Safety tips and gold receipts',
              ),
              style: const TextStyle(color: _muted),
            ),
          ),
              ]),

              const SizedBox(height: 24),
              AppEndFooter(
                onHelp: () => _confirmActionDialog(
                title: _tr(lang, 'help_and_support', 'Help & Support'),
body: _tr(lang, 'help_body', 'Get help or contact support.'),
confirmLabel: _tr(lang, 'ok', 'OK'),
onConfirm: () {},
),
onPrivacy: () => _confirmActionDialog(
  title: _tr(lang, 'privacy_and_safety', 'Privacy & Safety'),
  body: _tr(lang, 'privacy_body', 'Manage your privacy and safety settings.'),
  confirmLabel: _tr(lang, 'ok', 'OK'),
  onConfirm: () {},
),
onSignOut: () => _confirmActionDialog(
  title: _tr(lang, 'sign_out_title', 'Sign out'),
  body: _tr(lang, 'sign_out_body', 'Sign out of your account on this device?'),
  confirmLabel: _tr(lang, 'sign_out', 'Sign out'),
  onConfirm: () => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
_tr(lang, 'signed_out_locally', 'Signed out locally.'),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
            ]
          );
        },
      ),
    );
  }
}