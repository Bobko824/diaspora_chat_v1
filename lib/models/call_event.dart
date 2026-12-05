import 'package:flutter/foundation.dart';

enum CallType { voice, video }

enum CallPhase { idle, outgoingRinging, incomingRinging, connected, ended }

enum ActivityKind { outgoingCall, incomingCall, missedCall, incomingMessage }

class ActivityEvent {
  const ActivityEvent({
    required this.id,
    required this.peerName,
    required this.kind,
    required this.summary,
    required this.timestamp,
    this.callType = CallType.voice,
  });

  final String id;
  final String peerName;
  final ActivityKind kind;
  final String summary;
  final DateTime timestamp;
  final CallType callType;
}

class CallSession {
  const CallSession({
    required this.id,
    required this.peerName,
    required this.callType,
    required this.phase,
    this.isMuted = false,
    this.isSpeakerOn = false,
    this.elapsedSeconds = 0,
  });

  final String id;
  final String peerName;
  final CallType callType;
  final CallPhase phase;
  final bool isMuted;
  final bool isSpeakerOn;
  final int elapsedSeconds;

  CallSession copyWith({
    String? id,
    String? peerName,
    CallType? callType,
    CallPhase? phase,
    bool? isMuted,
    bool? isSpeakerOn,
    int? elapsedSeconds,
  }) {
    return CallSession(
      id: id ?? this.id,
      peerName: peerName ?? this.peerName,
      callType: callType ?? this.callType,
      phase: phase ?? this.phase,
      isMuted: isMuted ?? this.isMuted,
      isSpeakerOn: isSpeakerOn ?? this.isSpeakerOn,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
    );
  }
}

class CallEventController extends ChangeNotifier {
  CallEventController({List<ActivityEvent>? initialEvents})
    : _events = List<ActivityEvent>.from(
        initialEvents ??
            <ActivityEvent>[
              ActivityEvent(
                id: 'evt-1',
                peerName: 'Selam',
                kind: ActivityKind.incomingMessage,
                summary: 'Sent a message in Chats',
                timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
              ),
            ],
      );

  final List<ActivityEvent> _events;
  CallSession? _activeCall;

  List<ActivityEvent> get events => List<ActivityEvent>.unmodifiable(_events);
  CallSession? get activeCall => _activeCall;

  void startOutgoingCall({
    required String peerName,
    CallType callType = CallType.voice,
  }) {
    _activeCall = CallSession(
      id: 'call-${DateTime.now().microsecondsSinceEpoch}',
      peerName: peerName,
      callType: callType,
      phase: CallPhase.outgoingRinging,
    );
    _recordEvent(
      peerName: peerName,
      kind: ActivityKind.outgoingCall,
      summary: callType == CallType.video
          ? 'Outgoing video call'
          : 'Outgoing voice call',
      callType: callType,
    );
    notifyListeners();
  }

  void receiveIncomingCall({
    required String peerName,
    CallType callType = CallType.voice,
  }) {
    _activeCall = CallSession(
      id: 'call-${DateTime.now().microsecondsSinceEpoch}',
      peerName: peerName,
      callType: callType,
      phase: CallPhase.incomingRinging,
    );
    notifyListeners();
  }

  void acceptIncomingCall() {
    final current = _activeCall;
    if (current == null) return;
    _activeCall = current.copyWith(phase: CallPhase.connected);
    _recordEvent(
      peerName: current.peerName,
      kind: ActivityKind.incomingCall,
      summary: current.callType == CallType.video
          ? 'Answered video call'
          : 'Answered voice call',
      callType: current.callType,
    );
    notifyListeners();
  }

  void connectOutgoingCall() {
    final current = _activeCall;
    if (current == null || current.phase != CallPhase.outgoingRinging) return;
    _activeCall = current.copyWith(phase: CallPhase.connected);
    notifyListeners();
  }

  void declineOrEndCall() {
    final current = _activeCall;
    if (current == null) return;
    if (current.phase == CallPhase.incomingRinging) {
      _recordEvent(
        peerName: current.peerName,
        kind: ActivityKind.missedCall,
        summary: current.callType == CallType.video
            ? 'Missed video call'
            : 'Missed voice call',
        callType: current.callType,
      );
    }
    _activeCall = null;
    notifyListeners();
  }

  void toggleMute() {
    final current = _activeCall;
    if (current == null) return;
    _activeCall = current.copyWith(isMuted: !current.isMuted);
    notifyListeners();
  }

  void toggleSpeaker() {
    final current = _activeCall;
    if (current == null) return;
    _activeCall = current.copyWith(isSpeakerOn: !current.isSpeakerOn);
    notifyListeners();
  }

  void recordMessageEvent({required String peerName, required String preview}) {
    _recordEvent(
      peerName: peerName,
      kind: ActivityKind.incomingMessage,
      summary: preview,
    );
    notifyListeners();
  }

  void _recordEvent({
    required String peerName,
    required ActivityKind kind,
    required String summary,
    CallType callType = CallType.voice,
  }) {
    _events.insert(
      0,
      ActivityEvent(
        id: 'evt-${DateTime.now().microsecondsSinceEpoch}',
        peerName: peerName,
        kind: kind,
        summary: summary,
        timestamp: DateTime.now(),
        callType: callType,
      ),
    );
  }
}
