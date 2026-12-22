import 'package:flutter/material.dart';
import '../models/app_settings.dart';
import '../widgets/app_end_footer.dart';
class GabataSettingsScreen extends StatefulWidget {
  const GabataSettingsScreen({
    super.key,
    required this.initialSettings,
    this.onSettingsChanged,
  });

  final GabataSettings initialSettings;
  final ValueChanged<GabataSettings>? onSettingsChanged;

  @override
  State<GabataSettingsScreen> createState() => _GabataSettingsScreenState();
}

class _GabataSettingsScreenState extends State<GabataSettingsScreen> {
  late GabataSettings _settings;

  @override
  void initState() {
    super.initState();
    _settings = widget.initialSettings;
  }

  void _update(GabataSettings next) {
    setState(() {
      _settings = next;
    });
    widget.onSettingsChanged?.call(next);
  }

  void _toggleFutureFeature(String key, bool value) {
    final nextMap = Map<String, bool>.from(_settings.futureFeaturesEnabled)
      ..[key] = value;
    _update(_settings.copyWith(futureFeaturesEnabled: nextMap));
  }
void _openHelpSheet() {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          'Habesha Gold Help: check Notifications, Privacy, or Gold balance settings.',
        ),
      ),
    );
  }

  void _openPrivacySheet() {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          'Privacy & Blocked Users: manage visibility and blocked accounts here.',
        ),
      ),
    );
  }

  Future<void> _confirmSignOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text(
          'Sign out of your Habesha Gold session on this device?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      // TODO: Clear persisted session state here.
    }
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final futureMap = _settings.futureFeaturesEnabled;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gabata Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          _SectionHeader(title: 'Diaspora Community', theme: theme),
          ListTile(
            leading: const Icon(Icons.public),
            title: const Text('Region Focus'),
            subtitle: Text(_settings.regionFocus.label),
            trailing: DropdownButton<DiasporaRegion>(
              value: _settings.regionFocus,
              underline: const SizedBox.shrink(),
              onChanged: (region) {
                if (region != null) {
                  _update(_settings.copyWith(regionFocus: region));
                }
              },
              items: DiasporaRegion.values
                  .map(
                    (region) => DropdownMenuItem<DiasporaRegion>(
                      value: region,
                      child: Text(region.label),
                    ),
                  )
                  .toList(),
            ),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.diversity_3),
            title: const Text('Women-Only Circle Focus'),
            subtitle: const Text(
              'Prioritize women community circles and safety guidelines',
            ),
            value: _settings.womenCircleOnly,
            onChanged: (value) {
              _update(_settings.copyWith(womenCircleOnly: value));
            },
          ),
          const Divider(),
          _SectionHeader(title: 'Chat & Privacy', theme: theme),
          SwitchListTile(
            secondary: const Icon(Icons.done_all),
            title: const Text('Show Read Receipts'),
            subtitle: const Text('Display Sent and Read check indicators'),
            value: _settings.showReadReceipts,
            onChanged: (value) {
              _update(_settings.copyWith(showReadReceipts: value));
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.keyboard),
            title: const Text('Show Typing Indicator'),
            subtitle: const Text('Display live typing status in conversations'),
            value: _settings.showTypingIndicator,
            onChanged: (value) {
              _update(_settings.copyWith(showTypingIndicator: value));
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.view_agenda_outlined),
            title: const Text('Compact Message Bubbles'),
            subtitle: const Text('Tighter vertical spacing for dense threads'),
            value: _settings.compactBubbles,
            onChanged: (value) {
              _update(_settings.copyWith(compactBubbles: value));
            },
          ),
          SwitchListTile(
              secondary: const Icon(Icons.visibility_off_outlined),
              title: const Text('Hide Online Status'),
              subtitle: const Text('Keep your presence hidden on slower connections'),
              value: _settings.hideOnlineStatus,
              onChanged: (value) {
                _update(_settings.copyWith(hideOnlineStatus: value));
              },
            ),
            SwitchListTile(
              secondary: const Icon(Icons.shield_outlined),
              title: const Text('Strict In-App Chat Only'),
              subtitle: const Text(
                'Block phone number sharing and outside chat requests',
              ),
              value: _settings.strictInAppChatOnly,
              onChanged: (value) {
                _update(_settings.copyWith(strictInAppChatOnly: value));
              },
            ),
          const Divider(),
          _SectionHeader(title: 'Upcoming & Future Capabilities', theme: theme),
          SwitchListTile(
            secondary: const Icon(Icons.mic_none),
            title: const Text('Voice Notes'),
            subtitle: const Text('Future audio message recording and playback'),
            value: futureMap['voice_notes'] ?? false,
            onChanged: (value) => _toggleFutureFeature('voice_notes', value),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.forum_outlined),
            title: const Text('Circles & Channels'),
            subtitle: const Text('Future broadcast channels and topic rooms'),
            value: futureMap['circles_channels'] ?? false,
            onChanged: (value) => _toggleFutureFeature('circles_channels', value),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.cloud_sync_outlined),
            title: const Text('Cloud Backup & Restore'),
            subtitle: const Text('Future cross-device sync and history import'),
            value: futureMap['cloud_backup_sync'] ?? false,
            onChanged: (value) => _toggleFutureFeature('cloud_backup_sync', value),
          ),
          SwitchListTile(
              secondary: const Icon(Icons.shield_outlined),
              title: const Text('Community Moderation Tools'),
              subtitle: const Text(
                'Safety guards and circle reporting controls',
              ),
              value: futureMap['community_moderation'] ?? true,
              onChanged: (value) =>
                  _toggleFutureFeature('community_moderation', value),
            ),
            const Divider(),
            _SectionHeader(title: 'Linked Devices', theme: theme),
            ListTile(
              leading: const Icon(Icons.qr_code_2),
              title: const Text('Link a Device (QR)'),
              subtitle: Text(
                _settings.pendingPairingCode != null
                    ? 'Pairing code: ${_settings.pendingPairingCode}'
                    : '${_settings.linkedDeviceCount} linked device(s)',
              ),
              trailing: _settings.pendingPairingCode == null
                  ? TextButton(
                      onPressed: () {
                        final code =
                            'GAB-${DateTime.now().millisecondsSinceEpoch % 1000000}';
                        _update(
                          _settings.copyWith(pendingPairingCode: code),
                        );
                      },
                      child: const Text('Generate QR Code'),
                    )
                  : Wrap(spacing: 4,
                      children: [
                        TextButton(
                          onPressed: () {
                            _update(
                              _settings.copyWith(
                                linkedDeviceCount:
                                    _settings.linkedDeviceCount + 1,
                                clearPendingPairingCode: true,
                              ),
                            );
                          },
                          child: const Text('Confirm'),
                        ),
                        TextButton(
                          onPressed: () {
                            _update(
                              _settings.copyWith(
                                clearPendingPairingCode: true,
                              ),
                            );
                          },
                          child: const Text('Cancel'),
                        ),
                      ],
                    ),
                  ),
                AppEndFooter(
              versionLabel: 'Diaspora · Habesha Gold v1.0',
              regionLabel: 'Windows Desktop Preview',
              onHelp: _openHelpSheet,
              onPrivacy: _openPrivacySheet,
              onSignOut: _confirmSignOut,
            ),
          ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.theme});

  final String title;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
