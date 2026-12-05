import 'package:flutter/material.dart';

import '../models/call_event.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    required this.onOpenChats,
  });

  final CallEventController controller;
  final VoidCallback onOpenChats;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final events = controller.events;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quick Actions',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        FilledButton.icon(
                          onPressed: () => controller.startOutgoingCall(
                            peerName: 'Selam',
                            callType: CallType.voice,
                          ),
                          icon: const Icon(Icons.call),
                          label: const Text('Call Selam'),
                        ),
                        FilledButton.tonalIcon(
                          onPressed: () => controller.startOutgoingCall(
                            peerName: 'Selam',
                            callType: CallType.video,
                          ),
                          icon: const Icon(Icons.videocam),
                          label: const Text('Video Call'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => controller.receiveIncomingCall(
                            peerName: 'Dawit',
                            callType: CallType.voice,
                          ),
                          icon: const Icon(Icons.ring_volume),
                          label: const Text('Test Incoming Call'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => controller.recordMessageEvent(
                            peerName: 'Dawit',
                            preview: 'New message received',
                          ),
                          icon: const Icon(Icons.mark_email_unread_outlined),
                          label: const Text('Test Msg Event'),
                        ),
                        TextButton.icon(
                          onPressed: onOpenChats,
                          icon: const Icon(Icons.chat_bubble_outline),
                          label: const Text('Open Chats'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Recent Calls & Events',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (events.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No call or message events yet.'),
                ),
              )
            else
              ...events.map(
                (event) => Card(
                  child: ListTile(
                    leading: Icon(_iconForKind(event.kind)),
                    title: Text(event.peerName),
                    subtitle: Text(event.summary),
                    trailing: Text(
                      '${event.timestamp.hour.toString().padLeft(2, '0')}:'
                      '${event.timestamp.minute.toString().padLeft(2, '0')}',
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  IconData _iconForKind(ActivityKind kind) {
    switch (kind) {
      case ActivityKind.outgoingCall:
        return Icons.call_made;
      case ActivityKind.incomingCall:
        return Icons.call_received;
      case ActivityKind.missedCall:
        return Icons.call_missed;
      case ActivityKind.incomingMessage:
        return Icons.chat;
    }
  }
}
