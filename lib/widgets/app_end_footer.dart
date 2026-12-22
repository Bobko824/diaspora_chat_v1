import 'package:flutter/material.dart';

class AppEndFooter extends StatelessWidget {
  final String versionLabel;
  final String regionLabel;
  final VoidCallback onHelp;
  final VoidCallback onPrivacy;
  final VoidCallback onSignOut;

  const AppEndFooter({
    super.key,
    this.versionLabel = 'Diaspora · Habesha Gold v1.0',
    this.regionLabel = 'Windows Desktop Preview',
    required this.onHelp,
    required this.onPrivacy,
    required this.onSignOut,
  });

  @override
  Widget build(BuildContext context) {
    final muted = Colors.white.withValues(alpha: 0.55);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Divider(color: Colors.white.withValues(alpha: 0.12)),
          const SizedBox(height: 14),
          Text(
            versionLabel,
            style: TextStyle(
              color: muted,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            regionLabel,
            style: TextStyle(color: muted, fontSize: 11),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            children: [
              TextButton(onPressed: onHelp, child: const Text('Help')),
              TextButton(onPressed: onPrivacy, child: const Text('Privacy')),
              TextButton(
                onPressed: onSignOut,
                child: const Text('Sign Out'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}