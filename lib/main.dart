import 'package:material_ui/material_ui.dart';

import 'models/message.dart';
import 'screens/chat_screen.dart';
import 'models/app_settings.dart';

void main() {
  runApp(const DiasporaChatApp());
}

class DiasporaChatApp extends StatefulWidget {
  const DiasporaChatApp({super.key});

  @override
  State<DiasporaChatApp> createState() => _DiasporaChatAppState();
}

class _DiasporaChatAppState extends State<DiasporaChatApp> {
  late final LiveMessageStore _primaryStore = LiveMessageStore(
    <Message>[
      Message(
        id: 'seed-1',
        sender: 'Selam',
        body: 'Morning! Ready to test the live message stream on Windows and web?',
        sentAt: DateTime.now().subtract(const Duration(minutes: 2)),
        isMe: false,
      ),
    ],
  );

  late final List<Conversation> _conversations = <Conversation>[
    Conversation(
      id: 'selam',
      title: 'Selam',
      subtitle: 'Morning! Ready to test the live message stream...',
      participantName: 'Selam',
      store: _primaryStore,
    ),
    Conversation(
      id: 'family',
      title: 'Family Group',
      subtitle: 'Sunday call at 4 PM',
      participantName: 'Dawit',
      initialMessages: <Message>[
        Message(
          id: 'fam-1',
          sender: 'Dawit',
          body: 'Are we still doing Sunday call at 4 PM?',
          sentAt: DateTime.now().subtract(const Duration(hours: 1)),
          isMe: false,
        ),
      ],
    ),
    Conversation(
      id: 'community',
      title: 'Edmonton Diaspora',
      subtitle: 'Meetup notes & links',
      participantName: 'Hanna',
      initialMessages: <Message>[
        Message(
          id: 'comm-1',
          sender: 'Hanna',
          body: 'Welcome to the chat—share any event updates here!',
          sentAt: DateTime.now().subtract(const Duration(hours: 3)),
          isMe: false,
        ),
      ],
    ),
  ];

  @override
  void dispose() {
    for (final convo in _conversations) {
      if (!identical(convo.store, _primaryStore)) {
        convo.dispose();
      }
    }
    _primaryStore.dispose();
    super.dispose();
  }
  GabataSettings _gabataSettings = const GabataSettings();

  @override
 Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diaspora Chat - V1',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: ChatScreen(
        store: _primaryStore,
        conversations: _conversations,
        settings: _gabataSettings,
        onSettingsChanged: (next) {
          setState(() {
            _gabataSettings = next;
          });
        },
      ),
    );
  }
}