import 'package:flutter/material.dart';
import 'safe_avatar.dart';

class MemberProfileSheet extends StatelessWidget {
  const MemberProfileSheet({
    super.key,
    required this.name,
    this.avatarUrl,
    this.subtitle,
    this.phoneOrHandle,
    required this.onDirectChat,
    this.onVoiceCall,
    this.onVideoCall,
    this.onAddContact,
    this.onInfo,
    this.onVerifySecurity,
  });

  final String name;
  final String? avatarUrl;
  final String? subtitle;
  final String? phoneOrHandle;
  final VoidCallback onDirectChat;
  final VoidCallback? onVoiceCall;
  final VoidCallback? onVideoCall;
  final VoidCallback? onAddContact;
  final VoidCallback? onInfo;
  final VoidCallback? onVerifySecurity;

  @override
  Widget build(BuildContext context) {
    final cleanName = name.trim().isEmpty ? 'Member' : name.trim();
    final cleanAvatar = avatarUrl?.trim();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(          
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: SafeAvatar(
                radius: 26,
                imageUrl: (cleanAvatar != null && cleanAvatar.isNotEmpty)
                    ? cleanAvatar
                    : null,
                fallbackText: cleanName,
              ),
              title: Text(cleanName),
              subtitle: Text(
                subtitle?.trim().isNotEmpty == true
                    ? subtitle!.trim()
                    : (phoneOrHandle ?? 'Member profile'),
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.chat_bubble_outline),
              title: const Text('Direct Chat'),
              onTap: () {
                Navigator.pop(context);
                onDirectChat();
              },
            ),
            ListTile(
              leading: const Icon(Icons.call_outlined),
              title: const Text('Voice Call'),
              onTap: () {
                Navigator.pop(context);
                onVoiceCall?.call();
              },
            ),
            ListTile(
              leading: const Icon(Icons.videocam_outlined),
              title: const Text('Video Call'),
              onTap: () {
                Navigator.pop(context);
                onVideoCall?.call();
              },
            ),
            ListTile(
              leading: const Icon(Icons.person_add_alt_1_outlined),
              title: const Text('Add to Contacts'),
              onTap: () {
                Navigator.pop(context);
                onAddContact?.call();
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('Info'),
              onTap: () {
                Navigator.pop(context);
                onInfo?.call();
              },
            ),
            ListTile(
              leading: const Icon(Icons.verified_user_outlined),
              title: const Text('Verify Security'),
              onTap: () {
                Navigator.pop(context);
                onVerifySecurity?.call();
              },
            ),
          ],
        ),
      ),
    );
  }
}