import 'package:flutter/material.dart';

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
  static const Color _bg = Color(0xFF190A14);
  static const Color _cardBg = Color(0xFF261220);
  static const Color _gold = Color(0xFFD4AF6A);
  static const Color _muted = Color(0xFFB8A4B0);

  bool _isSyncing = false;

  Future<void> _retrySync() async {
    if (_isSyncing) return;
    setState(() => _isSyncing = true);
    final flushed = await OfflineSyncQueue.instance.retrySyncNow();
    if (!mounted) return;
    setState(() => _isSyncing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          flushed > 0
              ? 'Synced $flushed queued item(s).'
              : 'No queued items to retry.',
        ),
      ),
    );
  }

  Future<void> _editProfileDialog(SettingsState s) async {
    final nameCtrl = TextEditingController(text: s.displayName);
    final locCtrl = TextEditingController(text: s.cityOrCountry);
    final phoneCtrl = TextEditingController(text: s.linkedPhone);
    final emailCtrl = TextEditingController(text: s.linkedEmail);
    var intent = s.relationshipIntent;
    var verified = s.isPhotoOrIdVerified;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          backgroundColor: _cardBg,
          title: const Text('Account & Profile', style: TextStyle(color: Colors.white)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(labelText: 'Display name'),
                ),
                TextField(
                  controller: locCtrl,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(labelText: 'City or country'),
                ),
                TextField(
                  controller: phoneCtrl,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(labelText: 'Linked phone'),
                ),
                TextField(
                  controller: emailCtrl,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(labelText: 'Linked email'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: intent,
                  dropdownColor: _cardBg,
                  items: const ['Dating', 'Friends', 'Community']
                      .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                      .toList(),
                  onChanged: (v) => setLocal(() => intent = v ?? intent),
                  decoration: const InputDecoration(labelText: 'Intent'),
                ),
                SwitchListTile(
                  value: verified,
                  onChanged: (v) => setLocal(() => verified = v),
                  title: const Text('Photo / ID verified', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Save')),
          ],
        ),
      ),
    );

    if (saved == true) {
      SettingsStore.instance.update((cur) => cur.copyWith(
            displayName: nameCtrl.text.trim().isEmpty ? cur.displayName : nameCtrl.text.trim(),
            cityOrCountry: locCtrl.text.trim().isEmpty ? cur.cityOrCountry : locCtrl.text.trim(),
            linkedPhone: phoneCtrl.text.trim(),
            linkedEmail: emailCtrl.text.trim(),
            relationshipIntent: intent,
            isPhotoOrIdVerified: verified,
          ));
    }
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
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(confirmLabel)),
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
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(children: children),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _bg,
      child: ValueListenableBuilder<SettingsState>(
        valueListenable: SettingsStore.instance.state,
        builder: (context, s, _) {
          final queue = OfflineSyncQueue.instance;
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              // Summary Header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _gold.withValues(alpha: 0.35)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.settings, color: _gold, size: 36),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Habesha Gold Settings',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Language: ${s.appLanguage.label} • Balance: ${s.goldBalance} Gold',
                            style: const TextStyle(color: _muted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // 1. Account & Profile
              _sectionHeader('ACCOUNT & PROFILE'),
              _card([
                ListTile(
                  title: Text(
                    '${s.displayName} • ${s.relationshipIntent}',
                    style: const TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    '${s.cityOrCountry} • ${s.isPhotoOrIdVerified ? 'Verified' : 'Unverified'}',
                    style: const TextStyle(color: _muted),
                  ),
                  trailing: const Icon(Icons.edit, color: _gold),
                  onTap: () => _editProfileDialog(s),
                ),
                SwitchListTile(
                  value: s.smsOtpFallbackEnabled,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(smsOtpFallbackEnabled: v)),
                  title: const Text('SMS / OTP SIM-change fallback', style: TextStyle(color: Colors.white)),
                  subtitle: const Text('Backup sign-in when changing SIM cards', style: TextStyle(color: _muted)),
                ),
                SwitchListTile(
                  value: s.snoozeDiscovery,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(snoozeDiscovery: v)),
                  title: const Text('Snooze discovery', style: TextStyle(color: _muted)),
                  subtitle: const Text('Keep chats active while hidden from decks', style: TextStyle(color: _muted)),
                ),
                ListTile(
                  title: const Text('Delete account', style: TextStyle(color: Colors.redAccent)),
                  onTap: () => _confirmActionDialog(
                    title: 'Delete account?',
                    body: 'This will queue a permanent account deletion request.',
                    confirmLabel: 'Request delete',
                    onConfirm: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Account deletion request noted.')),
                    ),
                  ),
                ),
              ]),

              // 2. Dating & Discovery
              _sectionHeader('DATING & DISCOVERY'),
              _card([
                SwitchListTile(
                  value: s.discoveryEnabled,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(discoveryEnabled: v)),
                  title: const Text('Discovery mode', style: TextStyle(color: Colors.white)),
                  subtitle: const Text('Turn off to stay strictly in chat & favorites', style: TextStyle(color: _muted)),
                ),
                ListTile(
                  title: const Text('Region / diaspora filter', style: TextStyle(color: Colors.white)),
                  subtitle: Text(s.regionFilter, style: const TextStyle(color: _muted)),
                  trailing: DropdownButton<String>(
                    value: s.regionFilter,
                    dropdownColor: _cardBg,
                    items: const ['All', 'Ethiopia', 'Canada', 'US', 'EU']
                        .map((r) => DropdownMenuItem(value: r, child: Text(r, style: const TextStyle(color: Colors.white))))
                        .toList(),
                    onChanged: (v) => SettingsStore.instance
                        .update((c) => c.copyWith(regionFilter: v ?? c.regionFilter)),
                  ),
                ),
                ListTile(
                  title: const Text('Who can message me', style: TextStyle(color: Colors.white)),
                  subtitle: Text(s.whoCanMessage.name, style: const TextStyle(color: _muted)),
                  trailing: DropdownButton<MessagePermission>(
                    value: s.whoCanMessage,
                    dropdownColor: _cardBg,
                    items: MessagePermission.values
                        .map((m) => DropdownMenuItem(value: m, child: Text(m.name, style: const TextStyle(color: Colors.white))))
                        .toList(),
                    onChanged: (v) => SettingsStore.instance
                        .update((c) => c.copyWith(whoCanMessage: v ?? c.whoCanMessage)),
                  ),
                ),
              ]),

              // 3. Chat, Calls & Media
              _sectionHeader('CHAT, CALLS & MEDIA'),
              _card([
                SwitchListTile(
                  value: s.readReceipts,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(readReceipts: v)),
                  title: const Text('Read receipts', style: TextStyle(color: Colors.white)),
                ),
                SwitchListTile(
                  value: s.typingIndicators,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(typingIndicators: v)),
                  title: const Text('Typing indicators', style: TextStyle(color: Colors.white)),
                ),
                SwitchListTile(
                  value: s.audioOnlyCallsFirst,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(audioOnlyCallsFirst: v)),
                  title: const Text('Audio-only calls on weak signal', style: TextStyle(color: Colors.white)),
                ),
                ListTile(
                  title: const Text('Voice note codec', style: TextStyle(color: Colors.white)),
                  subtitle: Text(s.voiceNoteCodec.name, style: const TextStyle(color: _muted)),
                  trailing: DropdownButton<VoiceNoteCodec>(
                    value: s.voiceNoteCodec,
                    dropdownColor: _cardBg,
                    items: VoiceNoteCodec.values
                        .map((c) => DropdownMenuItem(value: c, child: Text(c.name, style: const TextStyle(color: Colors.white))))
                        .toList(),
                    onChanged: (v) => SettingsStore.instance
                        .update((c) => c.copyWith(voiceNoteCodec: v ?? c.voiceNoteCodec)),
                  ),
                ),
                ListTile(
                  title: Text('Media cache (${s.localCacheMb.toStringAsFixed(1)} MB)'),
                  subtitle: const Text('Clear media while keeping text chats', style: TextStyle(color: _muted)),
                  trailing: TextButton(
                    onPressed: () {
                      SettingsStore.instance.clearMediaCache();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Media cache cleared.')),
                      );
                    },
                    child: const Text('Clear'),
                  ),
                ),
              ]),

              // 4. Network & Africa Light Mode
              _sectionHeader('NETWORK & AFRICA LIGHT MODE'),
              _card([
                SwitchListTile(
                  value: s.lightMode2G,
                  onChanged: SettingsStore.instance.setLightMode2G,
                  title: const Text('2G / 3G Light Mode', style: TextStyle(color: Colors.white)),
                  subtitle: const Text('Compress thumbnails & pause deck preloading', style: TextStyle(color: _muted)),
                ),
                SwitchListTile(
                  value: s.dataSaverCap,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(dataSaverCap: v)),
                  title: const Text('Data saver cap', style: TextStyle(color: Colors.white)),
                  subtitle: const Text('Require tap for HD photos & videos', style: TextStyle(color: _muted)),
                ),
                ListTile(
                  title: Text('Offline queue: ${queue.pendingCount} pending'),
                  subtitle: Text(
                    'Status: ${s.connectionStatus}${s.pingMs != null ? ' (${s.pingMs} ms)' : ''}',
                    style: const TextStyle(color: _muted),
                  ),
                  trailing: FilledButton(
                    onPressed: _isSyncing ? null : _retrySync,
                    child: Text(_isSyncing ? 'Syncing...' : 'Retry Sync Now'),
                  ),
                ),
                ListTile(
                  title: const Text('Server region', style: TextStyle(color: Colors.white)),
                  trailing: DropdownButton<ServerRegion>(
                    value: s.serverRegion,
                    dropdownColor: _cardBg,
                    items: ServerRegion.values
                        .map((r) => DropdownMenuItem(value: r, child: Text(r.name, style: const TextStyle(color: Colors.white))))
                        .toList(),
                    onChanged: (v) => SettingsStore.instance
                        .update((c) => c.copyWith(serverRegion: v ?? c.serverRegion)),
                  ),
                ),
              ]),

              // 5. Language & Accessibility
              _sectionHeader('LANGUAGE & ACCESSIBILITY'),
              _card([
                ListTile(
                  title: const Text('App language', style: TextStyle(color: Colors.white)),
                  trailing: DropdownButton<AppLanguage>(
                    value: s.appLanguage,
                    dropdownColor: _cardBg,
                    items: AppLanguage.values
                        .map((l) => DropdownMenuItem(value: l, child: Text(l.label, style: const TextStyle(color: Colors.white))))
                        .toList(),
                    onChanged: (v) => SettingsStore.instance
                        .update((c) => c.copyWith(appLanguage: v ?? c.appLanguage)),
                  ),
                ),
                SwitchListTile(
                  value: s.autoTranslateChats,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(autoTranslateChats: v)),
                  title: const Text('Auto-translate incoming chats', style: TextStyle(color: Colors.white)),
                ),
                SwitchListTile(
                  value: s.highContrast,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(highContrast: v)),
                  title: const Text('High contrast text', style: TextStyle(color: Colors.white)),
                ),
              ]),

              // 6. Gold, Gifts & Billing
              _sectionHeader('GOLD, GIFTS & BILLING'),
              _card([
                ListTile(
                  title: Text('Balance: ${s.goldBalance} Gold'),
                  subtitle: Text('Receipts: ${s.recentReceiptsCount}', style: const TextStyle(color: _muted)),
                  trailing: OutlinedButton(
                    onPressed: () => SettingsStore.instance.topUpGold(50),
                    child: const Text('+50 Gold'),
                  ),
                ),
                SwitchListTile(
                  value: s.confirmBeforeGoldGifts,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(confirmBeforeGoldGifts: v)),
                  title: const Text('Confirm before sending gold gifts', style: TextStyle(color: Colors.white)),
                ),
              ]),

              // 7. Privacy, Safety & Support
              _sectionHeader('PRIVACY, SAFETY & SUPPORT'),
              _card([
                SwitchListTile(
                  value: s.hideOnlineStatus,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(hideOnlineStatus: v)),
                  title: const Text('Hide online status', style: TextStyle(color: Colors.white)),
                ),
                SwitchListTile(
                  value: s.hideLastSeen,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(hideLastSeen: v)),
                  title: const Text('Hide last seen', style: TextStyle(color: Colors.white)),
                ),
                SwitchListTile(
                  value: s.hideCityLocation,
                  onChanged: (v) => SettingsStore.instance
                      .update((c) => c.copyWith(hideCityLocation: v)),
                  title: const Text('Hide city-level location', style: TextStyle(color: Colors.white)),
                ),
                ListTile(
                  title: Text('Blocked: ${s.blockedUsersCount} • Muted: ${s.mutedUsersCount}'),
                  subtitle: const Text('Safety tips: keep payments inside verified Gold receipts', style: TextStyle(color: _muted)),
                ),
              ]),

              const SizedBox(height: 24),
              AppEndFooter(
                onHelp: () => _confirmActionDialog(
                  title: 'Help & Support',
                  body: 'Need low-bandwidth or SIM-change help? Enable 2G/3G Light Mode and SMS/OTP fallback.',
                  confirmLabel: 'OK',
                  onConfirm: () {},
                ),
                onPrivacy: () => _confirmActionDialog(
                  title: 'Privacy & Safety',
                  body: 'Control visibility of online status, last seen, and city location in Privacy settings above.',
                  confirmLabel: 'OK',
                  onConfirm: () {},
                ),
                onSignOut: () => _confirmActionDialog(
                  title: 'Sign out?',
                  body: 'Pending offline queue items remain saved locally until your next session.',
                  confirmLabel: 'Sign Out',
                  onConfirm: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Signed out locally.')),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
