import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'models/app_settings.dart';
import 'models/call_event.dart';
import 'models/message.dart';
import 'screens/call_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(const DiasporaChatApp());
}

class DiasporaChatApp extends StatefulWidget {
  const DiasporaChatApp({super.key});

  @override
  State<DiasporaChatApp> createState() => _DiasporaChatAppState();
}

class _DiasporaChatAppState extends State<DiasporaChatApp> {
  late final CallEventController _callController = CallEventController();
  late final LiveMessageStore _primaryStore = LiveMessageStore(<Message>[
    Message(
      id: 'seed-1',
      sender: 'Selam',
      body:
          'Morning! Ready to test the live message stream on Windows and web?',
      sentAt: DateTime.now().subtract(const Duration(minutes: 2)),
      isMe: false,
    ),
  ]);

  late final List<Conversation> _conversations = <Conversation>[
    Conversation(
      id: 'conv-selam',
      title: 'Selam',
      participantName: 'Selam',
      subtitle: 'Direct chat · Live sync ready',
      store: _primaryStore,
    ),
    Conversation(
      id: 'conv-family',
      title: 'Family Group',
      participantName: 'Dawit',
      subtitle: 'Weekend planning & voice notes',
      store: LiveMessageStore(<Message>[
        Message(
          id: 'fam-1',
          sender: 'Dawit',
          body: 'Are we connecting on voice or video this weekend?',
          sentAt: DateTime.now().subtract(const Duration(minutes: 15)),
          isMe: false,
        ),
      ]),
    ),
  ];

  GabataSettings _gabataSettings = const GabataSettings();
  int _selectedTabIndex = 0;

  void _handleSettingsChanged(GabataSettings next) {
    setState(() {
      _gabataSettings = next;
    });
  }

  @override
  void dispose() {
    _callController.dispose();
    for (final convo in _conversations) {
      if (!identical(convo.store, _primaryStore)) {
        convo.dispose();
      }
    }
    _primaryStore.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomeScreen(
        controller: _callController,
        onOpenChats: () => setState(() => _selectedTabIndex = 1),
      ),
      ChatScreen(
        store: _primaryStore,
        conversations: _conversations,
        settings: _gabataSettings,
        onSettingsChanged: _handleSettingsChanged,
      ),
      GabataSettingsScreen(
        initialSettings: _gabataSettings,
        onSettingsChanged: _handleSettingsChanged,
      ),
    ];

    final safeIndex = _selectedTabIndex.clamp(0, pages.length - 1);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Diaspora Chat',
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const <Locale>[Locale('en')],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: Scaffold(
        body: pages[safeIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: safeIndex,
          onDestinationSelected: (index) {
            setState(() {
              _selectedTabIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline),
              selectedIcon: Icon(Icons.chat_bubble),
              label: 'Chats',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
      builder: (context, child) {
        return AnimatedBuilder(
          animation: _callController,
          builder: (context, _) {
            final activeCall = _callController.activeCall;
            return Stack(
              fit: StackFit.expand,
              children: [
                if (child != null) child,
                if (activeCall != null)
                  Positioned.fill(
                    child: CallOverlayScreen(
                      session: activeCall,
                      onAccept: _callController.acceptIncomingCall,
                      onConnectDemo: _callController.connectOutgoingCall,
                      onDeclineOrEnd: _callController.declineOrEndCall,
                      onToggleMute: _callController.toggleMute,
                      onToggleSpeaker: _callController.toggleSpeaker,
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }
}
