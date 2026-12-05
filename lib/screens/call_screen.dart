import 'package:flutter/material.dart';

import '../models/call_event.dart';

class CallOverlayScreen extends StatelessWidget {
  const CallOverlayScreen({
    super.key,
    required this.session,
    required this.onAccept,
    required this.onConnectDemo,
    required this.onDeclineOrEnd,
    required this.onToggleMute,
    required this.onToggleSpeaker,
  });

  final CallSession session;
  final VoidCallback onAccept;
  final VoidCallback onConnectDemo;
  final VoidCallback onDeclineOrEnd;
  final VoidCallback onToggleMute;
  final VoidCallback onToggleSpeaker;

  @override
  Widget build(BuildContext context) {
    final isIncoming = session.phase == CallPhase.incomingRinging;
    final isOutgoingRinging = session.phase == CallPhase.outgoingRinging;

    final statusText = switch (session.phase) {
      CallPhase.incomingRinging =>
        session.callType == CallType.video
            ? 'Incoming video call...'
            : 'Incoming voice call...',
      CallPhase.outgoingRinging => 'Calling...',
      CallPhase.connected => 'Connected',
      CallPhase.idle || CallPhase.ended => 'Call ended',
    };

    return SizedBox.expand(
      child: Material(
        color: Theme.of(context).colorScheme.surface,
        child: SafeArea(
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
                      child: Icon(
                        session.callType == CallType.video
                            ? Icons.videocam
                            : Icons.person,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      session.peerName,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      statusText,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    if (isOutgoingRinging) ...[
                      const SizedBox(height: 16),
                      OutlinedButton(
                        onPressed: onConnectDemo,
                        child: const Text('Simulate Answer'),
                      ),
                    ],
                  ],
                ),
                if (isIncoming)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      FloatingActionButton.extended(
                        heroTag: 'decline_call',
                        backgroundColor: Theme.of(context).colorScheme.error,
                        foregroundColor: Theme.of(context).colorScheme.onError,
                        onPressed: onDeclineOrEnd,
                        icon: const Icon(Icons.call_end),
                        label: const Text('Decline'),
                      ),
                      FloatingActionButton.extended(
                        heroTag: 'accept_call',
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        onPressed: onAccept,
                        icon: const Icon(Icons.call),
                        label: const Text('Accept'),
                      ),
                    ],
                  )
                else
                  Column(
                    children: [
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
      ),
    );
  }
}
