import 'dart:async';
enum MessageStatus { queued, sent, delivered, read, failed }
class Message {
  const Message({
    required this.id,
    required this.sender,
    required this.body,
    required this.sentAt,
    required this.isMe,
    this.status = MessageStatus.sent,
  });

  final String id;
  final String sender;
  final String body;
  final DateTime sentAt;
  final bool isMe;
  final MessageStatus status;

  Message copyWith({
    String? id,
    String? sender,
    String? body,
    DateTime? sentAt,
    bool? isMe,
    MessageStatus? status,
  }) {
    return Message(
      id: id ?? this.id,
      sender: sender ?? this.sender,
      body: body ?? this.body,
      sentAt: sentAt ?? this.sentAt,
      isMe: isMe ?? this.isMe,
      status: status ?? this.status,
    );
  }
}
  

class LiveMessageStore {
  LiveMessageStore([List<Message> initialMessages = const <Message>[]])
      : _messages = List<Message>.from(initialMessages) {
    _controller = StreamController<List<Message>>.broadcast(
      onListen: () {
        if (!_controller.isClosed) {
          _controller.add(currentMessages);
        }
      },
    );
    _typingController = StreamController<bool>.broadcast(
      onListen: () {
        if (!_typingController.isClosed) {
          _typingController.add(_isTyping);
        }
      },
    );
  }

  final List<Message> _messages;
  late final StreamController<List<Message>> _controller;
  late final StreamController<bool> _typingController;
  Timer? _replyTimer;
  bool _isTyping = false;

  bool _isOffline = false;

  bool get isOffline => _isOffline;

  void setOffline(bool offline) {
    if (_isOffline == offline) return;
    _isOffline = offline;
    if (!_isOffline) {
      flushQueue();
    }
  }

  void flushQueue() {
    if (_controller.isClosed) return;
    var updated = false;
    for (var i = 0; i < _messages.length; i++) {
      if (_messages[i].status == MessageStatus.queued) {
        _messages[i] = _messages[i].copyWith(status: MessageStatus.sent);
        updated = true;
      }
    }
    if (updated) {
      _controller.add(currentMessages);
    }
  }
  List<Message> get currentMessages => List<Message>.unmodifiable(_messages);

  Stream<List<Message>> get messagesStream => _controller.stream;

  bool get isTyping => _isTyping;

  Stream<bool> get typingStream => _typingController.stream;

  void _setTyping(bool value) {
    if (_isTyping == value || _typingController.isClosed) return;
    _isTyping = value;
    _typingController.add(_isTyping);
  }

  void addMessage(Message message) {
    if (_controller.isClosed) return;
    if (!message.isMe) {
      for (var i = 0; i < _messages.length; i++) {
        if (_messages[i].isMe && _messages[i].status != MessageStatus.read) {
          _messages[i] = _messages[i].copyWith(status: MessageStatus.read);
        }
      }
    }
    final nextMessage = (message.isMe && _isOffline)
    ? message.copyWith(status: MessageStatus.queued)
    : message;
_messages.add(nextMessage);
_controller.add(currentMessages);
  }

  void scheduleSimulatedReply({
    required String sender,
    required String replyText,
    Duration delay = const Duration(seconds: 2),
  }) {
    if (_isOffline) return;
    _replyTimer?.cancel();
    _setTyping(true);
    _replyTimer = Timer(delay, () {
  _setTyping(false);
  if (_controller.isClosed) return;

  for (var i = 0; i < _messages.length; i++) {
    final msg = _messages[i];
    if (msg.isMe && msg.status != MessageStatus.read) {
      _messages[i] = msg.copyWith(status: MessageStatus.read);
    }
  }

  addMessage(
    Message(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      sender: sender,
      body: replyText,
      sentAt: DateTime.now(),
      isMe: false,
    ),
  );
});
  }

  void dispose() {
    _replyTimer?.cancel();
    _isTyping = false;
    if (!_typingController.isClosed) {
      _typingController.close();
    }
    if (!_controller.isClosed) {
      _controller.close();
    }
  }
  static final LiveMessageStore instance = LiveMessageStore();

  List<Message> messagesFor(String threadId) => List.unmodifiable(_messages);

  Stream<List<Message>> streamFor(String threadId) => _controller.stream;
}

class Conversation {
  Conversation({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.participantName,
    List<Message> initialMessages = const <Message>[],
    LiveMessageStore? store,
  }) : store = store ?? LiveMessageStore(initialMessages);

  final String id;
  final String title;
  final String subtitle;
  final String participantName;
  final LiveMessageStore store;

  List<Message> get initialMessages => store.currentMessages;

  void dispose() {
    store.dispose();
  }
}
