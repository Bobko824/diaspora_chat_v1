import 'package:flutter/material.dart';

import '../models/call_event.dart';

class CallOverlayScreen extends StatelessWidget {
  const CallOverlayScreen({
    super.key,
    required this.session,
    this.avatarUrl,
    required this.onAccept,
    required this.onConnectDemo,
    required this.onDeclineOrEnd,
    required this.onToggleMute,
    required this.onToggleSpeaker,
    this.onOpenChat,
  });

  final CallSession session;
  final String? avatarUrl;
  final VoidCallback onAccept;
  final VoidCallback onConnectDemo;
  final VoidCallback onDeclineOrEnd;
  final VoidCallback onToggleMute;
  final VoidCallback onToggleSpeaker;
  final VoidCallback? onOpenChat;

  @override
  Widget build(BuildContext context) {
    final isVideo = session.callType == CallType.video;

    final statusText = switch (session.phase) {
      CallPhase.incomingRinging =>
        isVideo ? 'Incoming video call...' : 'Incoming voice call...',
      CallPhase.outgoingRinging =>
        isVideo ? 'Video calling...' : 'Calling...',
      CallPhase.connected =>
        isVideo ? 'Video call connected' : 'Connected',
      CallPhase.idle || CallPhase.ended => 'Call ended',
    };

    return SizedBox.expand(
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildBackgroundLayer(context, isVideo: isVideo),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(height: 16),
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundImage: (avatarUrl != null && avatarUrl!.isNotEmpty)
                            ? NetworkImage(avatarUrl!)
                            : null,
                        child: (avatarUrl == null || avatarUrl!.isEmpty)
                            ? Icon(
                                isVideo ? Icons.videocam : Icons.person,
                                size: 40,
                              )
                            : null,
                      ),
                      const SizedBox(height: 16),
                      if (isVideo) ...[
                        Container(
                          width: double.infinity,
                          height: 180,
                          decoration: BoxDecoration(
                            color: Colors.black87,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Theme.of(context)
                                  .colorScheme
                                  .primary
                                  .withValues(alpha: 0.6),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.videocam,
                                size: 42,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                session.phase == CallPhase.connected
                                    ? 'Video feed active · ${session.peerName}'
                                    : 'Preparing video call with ${session.peerName}...',
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                      Text(
                        session.peerName,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        statusText,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      if (session.phase == CallPhase.incomingRinging) ...[
                        Wrap(
                          spacing: 16,
                          runSpacing: 12,
                          alignment: WrapAlignment.center,
                          children: [
                            FilledButton.icon(
                              onPressed: onAccept,
                              icon: const Icon(Icons.call),
                              label: const Text('Accept'),
                            ),
                            OutlinedButton.icon(
                              onPressed: onDeclineOrEnd,
                              icon: const Icon(Icons.call_end),
                              label: const Text('Decline'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                      ] else if (session.phase == CallPhase.outgoingRinging) ...[
                        OutlinedButton(
                          onPressed: onConnectDemo,
                          child: const Text('Simulate Answer'),
                        ),
                        const SizedBox(height: 24),
                      ],
                      Wrap(
                        spacing: 16,
                        runSpacing: 12,
                        alignment: WrapAlignment.center,
                        children: [
                          FilledButton.tonalIcon(
                            onPressed: onToggleMute,
                            icon: Icon(
                              session.isMuted ? Icons.mic_off : Icons.mic,
                            ),
                            label: Text(session.isMuted ? 'Unmute' : 'Mute'),
                          ),
                          FilledButton.tonalIcon(
                            onPressed: onToggleSpeaker,
                            icon: Icon(
                              session.isSpeakerOn
                                  ? Icons.volume_up
                                  : Icons.volume_down,
                            ),
                            label: Text(
                              session.isSpeakerOn ? 'Speaker On' : 'Speaker',
                            ),
                          ),
                          if (onOpenChat != null)
                            FilledButton.tonalIcon(
                              onPressed: onOpenChat,
                              icon: const Icon(Icons.chat_bubble_outline),
                              label: const Text('Chat'),
                            ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      FloatingActionButton.extended(
                        heroTag: 'hangup_call',
                        backgroundColor: Theme.of(context).colorScheme.error,
                        foregroundColor: Theme.of(context).colorScheme.onError,
                        onPressed: onDeclineOrEnd,
                        icon: const Icon(Icons.call_end),
                        label: const Text('End Call'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundLayer(BuildContext context, {required bool isVideo}) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isVideo
              ? const [Color(0xFF1A1025), Color(0xFF0B0711)]
              : const [Color(0xFF2B1838), Color(0xFF120A19)],
        ),
      ),
    );
  }
}