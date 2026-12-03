import 'package:material_ui/material_ui.dart';

import '../models/message.dart';
import '../models/app_settings.dart';
import 'settings_screen.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({
    super.key,
    required this.store,
    this.conversations = const <Conversation>[],
    this.initialConversationIndex = 0,
    this.settings = const GabataSettings(),
    this.onSettingsChanged,
  });

  final LiveMessageStore store;
  final List<Conversation> conversations;
  final int initialConversationIndex;
  final GabataSettings settings;
  final ValueChanged<GabataSettings>? onSettingsChanged;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final Conversation _fallbackConversation = Conversation(
    id: 'default',
    title: 'Selam',
    subtitle: 'Direct message',
    participantName: 'Selam',
    store: widget.store,
  );
  late int _selectedIndex;
final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  List<Conversation> get _filteredItems {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return _items;
    return _items.where((convo) {
      return convo.title.toLowerCase().contains(q) ||
          convo.subtitle.toLowerCase().contains(q) ||
          convo.participantName.toLowerCase().contains(q);
    }).toList();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
      final filtered = _filteredItems;
      if (filtered.isNotEmpty && _selectedIndex >= filtered.length) {
        _selectedIndex = 0;
      }
    });
  }
  Future<void> _openSettings() async {
  final updated = await Navigator.of(context).push<GabataSettings>(
    MaterialPageRoute(
      builder: (_) => GabataSettingsScreen(
       initialSettings: widget.settings,
        onSettingsChanged: widget.onSettingsChanged,
      ),
    ),
  );
  if (updated != null) {
    widget.onSettingsChanged?.call(updated);
  }
}
  List<Conversation> get _items {
    if (widget.conversations.isNotEmpty) {
      return widget.conversations;
    }
    return <Conversation>[_fallbackConversation];
  }

  LiveMessageStore get _activeStore {
    if (widget.conversations.isNotEmpty) {
      return _items[_selectedIndex].store;
    }
    return widget.store;
  }

  Conversation get _activeConversation => _items[_selectedIndex];

  @override
  void initState() {
    super.initState();
    final maxIndex = widget.conversations.isEmpty
        ? 0
        : widget.conversations.length - 1;
    _selectedIndex = widget.initialConversationIndex.clamp(0, maxIndex);
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _selectConversation(int index, {bool closeDrawer = false}) {
    if (index == _selectedIndex) {
      if (closeDrawer && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
      return;
    }
    setState(() {
      _selectedIndex = index;
    });
    _scrollToBottom();
    if (closeDrawer && Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  void _sendMessage() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    final store = _activeStore;
    final replySender = _activeConversation.participantName;

    store.addMessage(
      Message(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        sender: 'You',
        body: text,
        sentAt: DateTime.now(),
        isMe: true,
      ),
    );

    _textController.clear();
    _scrollToBottom();

    store.scheduleSimulatedReply(
      sender: replySender,
      replyText: 'Got "$text" — streaming updates look smooth!',
    );
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _formatTime(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  Widget _buildSidebar({required bool inDrawer}) {
    final List<Conversation> visibleItems = _filteredItems;
    return SizedBox(
      width: 280,
      child: Material(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                child: Text(
                  'Conversations',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
                child: TextField(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                  decoration: InputDecoration(
                    hintText: 'Search chats...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              _onSearchChanged('');
                            },
                          )
                        : null,
                    isDense: true,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView.builder(
                  itemCount: visibleItems.length,
                  itemBuilder: (BuildContext context, int index) {
                    final Conversation convo = visibleItems[index];
                    final int actualIndex = _items.indexOf(convo);
                    final bool selected =
                        actualIndex != -1 && actualIndex == _selectedIndex;
                    return ListTile(
                      selected: selected,
                      leading: CircleAvatar(
                        child: Text(
                          convo.title.isNotEmpty
                              ? convo.title[0].toUpperCase()
                              : '?',
                        ),
                      ),
                      title: Text(convo.title),
                      subtitle: Text(
                        convo.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        if (actualIndex != -1) {
                          _selectConversation(
                            actualIndex,
                            closeDrawer: inDrawer,
                          );
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChatPane({required bool showDrawerButton}) {
    final LiveMessageStore store = _activeStore;
    return Scaffold(
      appBar: AppBar(
        leading: showDrawerButton
            ? Builder(
                builder: (BuildContext context) => IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              )
            : null,
        title: Text('Diaspora Chat - V1 · ${_activeConversation.title}'),
      actions: [
        IconButton(
          icon: const Icon(Icons.settings),
          tooltip: 'Settings',
          onPressed: _openSettings,
        ),
      ],
    ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<List<Message>>(
              key: ValueKey<String>(_activeConversation.id),
              stream: store.messagesStream,
              initialData: store.currentMessages,
              builder: (
                BuildContext context,
                AsyncSnapshot<List<Message>> snapshot,
              ) {
                final List<Message> messages =
                    snapshot.data ?? store.currentMessages;
                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount: messages.length,
                  itemBuilder: (BuildContext context, int index) {
                    final Message message = messages[index];
                    final Alignment alignment = message.isMe
                        ? Alignment.centerRight
                        : Alignment.centerLeft;
                    final Color bubbleColor = message.isMe
                        ? Theme.of(context).colorScheme.primaryContainer
                        : Theme.of(context).colorScheme.surfaceContainerHighest;

                    return Align(
                      alignment: alignment,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        constraints: const BoxConstraints(maxWidth: 420),
                        decoration: BoxDecoration(
                          color: bubbleColor,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                          crossAxisAlignment: message.isMe
                              ? CrossAxisAlignment.end
                              : CrossAxisAlignment.start,
                          children: [
                            if (!message.isMe)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Text(
                                  message.sender,
                                  style: Theme.of(context).textTheme.labelMedium,
                                ),
                              ),
                            Text(message.body),
                            const SizedBox(height: 4),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _formatTime(message.sentAt),
              style: Theme.of(context).textTheme.labelSmall,
            ),
            if (message.isMe) ...[
              const SizedBox(width: 6),
              Builder(
                builder: (context) {
                  final isRead = message.status == MessageStatus.read;
                  final statusColor = isRead
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).textTheme.labelSmall?.color;
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isRead ? 'Read' : 'Sent',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: statusColor,
                              fontWeight:
                                  isRead ? FontWeight.w600 : FontWeight.normal,
                            ),
                      ),
                      const SizedBox(width: 3),
                      Icon(
                        isRead ? Icons.done_all : Icons.done,
                        size: 14,
                        color: statusColor,
                      ),
                    ],
                  );
                },
              ),
            ],
          ],
        ),
                        
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          StreamBuilder<bool>(
            key: ValueKey<String>('typing-${_activeConversation.id}'),
            stream: store.typingStream,
            initialData: store.isTyping,
            builder: (
              BuildContext context,
              AsyncSnapshot<bool> snapshot,
            ) {
              final bool typing = snapshot.data ?? false;
              if (!typing) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '${_activeConversation.participantName} is typing...',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                ),
              );
            },
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: const InputDecoration(
                        hintText: 'Write a message...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  FilledButton.icon(
                    onPressed: _sendMessage,
                    icon: const Icon(Icons.send),
                    label: const Text('Send'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool isWide = constraints.maxWidth >= 800;
        if (isWide) {
          return Scaffold(
            body: Row(
              children: [
                _buildSidebar(inDrawer: false),
                const VerticalDivider(width: 1),
                Expanded(
                  child: _buildChatPane(showDrawerButton: false),
                ),
              ],
            ),
          );
        }

        return Scaffold(
          drawer: Drawer(
            child: _buildSidebar(inDrawer: true),
          ),
          body: _buildChatPane(showDrawerButton: true),
        );
      },
    );
  }
}