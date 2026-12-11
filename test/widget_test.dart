import 'package:diaspora_chat_v1/main.dart';
import 'package:diaspora_chat_v1/models/message.dart';
import 'package:diaspora_chat_v1/models/app_settings.dart';
import 'package:diaspora_chat_v1/screens/chat_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/material.dart' as fm;
import 'package:diaspora_chat_v1/screens/settings_screen.dart';

void main() {
  testWidgets('renders app and switches conversations on wide layout', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1200, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const DiasporaChatApp());
    await tester.pump();

    await tester.tap(find.text('Chats'));
    await tester.pumpAndSettle();
    expect(find.text('Conversations'), findsOneWidget);
    expect(find.text('Family Group'), findsOneWidget);
    expect(find.text('Canadian Group'), findsOneWidget);

    await tester.tap(find.text('Family Group'));
    await tester.pumpAndSettle();

    expect(find.text('Diaspora Chat - V1 · Family Group'), findsOneWidget);
  });

  testWidgets('sends message and receives simulated reply', (tester) async {
    final store = LiveMessageStore(<Message>[
      Message(
        id: 'init-1',
        sender: 'Selam',
        body: 'Hello there!',
        sentAt: DateTime(2026, 12, 2, 11, 0),
        isMe: false,
      ),
    ]);
    addTearDown(store.dispose);

    await tester.binding.setSurfaceSize(const Size(1200, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(fm.MaterialApp(home: ChatScreen(store: store)));
    await tester.pump();

    final inputFinder = find.byType(EditableText).last;
    expect(inputFinder, findsOneWidget);

    await tester.enterText(inputFinder, 'Checking in!');
    await tester.tap(find.text('Send'));
    await tester.pump();

    expect(find.text('Checking in!'), findsOneWidget);
    expect(find.text('Sent'), findsOneWidget);
    expect(find.byIcon(Icons.done), findsOneWidget);
    expect(find.byIcon(Icons.done_all), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(
      find.text('Got "Checking in!" — streaming updates look smooth!'),
      findsOneWidget,
    );
    expect(find.text('Read'), findsOneWidget);
    expect(find.text('Sent'), findsNothing);
    expect(find.byIcon(Icons.done_all), findsOneWidget);
    expect(find.byIcon(Icons.done), findsNothing);
  });
  testWidgets('marks multiple outgoing messages as Read on reply', (
    tester,
  ) async {
    final store = LiveMessageStore(<Message>[
      Message(
        id: 'init-1',
        sender: 'Selam',
        body: 'Hello there!',
        sentAt: DateTime(2026, 12, 2, 11, 0),
        isMe: false,
      ),
    ]);
    addTearDown(store.dispose);

    await tester.binding.setSurfaceSize(const Size(1200, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(fm.MaterialApp(home: ChatScreen(store: store)));
    await tester.pump();

    final inputFinder = find.byType(EditableText).last;
    expect(inputFinder, findsOneWidget);

    await tester.enterText(inputFinder, 'First message');
    await tester.tap(find.text('Send'));
    await tester.pump();

    await tester.enterText(inputFinder, 'Second message');
    await tester.tap(find.text('Send'));
    await tester.pump();

    expect(find.text('First message'), findsOneWidget);
    expect(find.text('Second message'), findsOneWidget);
    expect(find.text('Sent'), findsNWidgets(2));
    expect(find.byIcon(fm.Icons.done), findsNWidgets(2));
    expect(find.byIcon(fm.Icons.done_all), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(find.text('Read'), findsNWidgets(2));
    expect(find.text('Sent'), findsNothing);
    expect(find.byIcon(Icons.done_all), findsNWidgets(2));
    expect(find.byIcon(Icons.done), findsNothing);
  });

  testWidgets('opens GabataSettingsScreen from NavigationBar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DiasporaChatApp());
    await tester.pumpAndSettle();

    final settingsTab = find.descendant(
      of: find.byType(fm.NavigationBar),
      matching: find.byIcon(fm.Icons.settings_outlined),
    );
    expect(settingsTab, findsOneWidget);

    await tester.tap(settingsTab);
    await tester.pumpAndSettle();

    expect(find.byType(GabataSettingsScreen), findsOneWidget);
  });
  testWidgets('displays QR pairing code and handles Confirm and Cancel', (
    WidgetTester tester,
  ) async {
    GabataSettings latestSettings = const GabataSettings(
      pendingPairingCode: 'GAB-305272',
    );

    await tester.pumpWidget(
     fm.MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            return GabataSettingsScreen(
              initialSettings: latestSettings,
              onSettingsChanged: (updated) {
                setState(() {
                  latestSettings = updated;
                });
              },
            );
          },
        ),
      ),
    );

    await tester.scrollUntilVisible(find.text('Link a Device (QR)'), 200);
    await tester.pumpAndSettle();

    expect(find.text('Link a Device (QR)'), findsOneWidget);
    expect(find.textContaining('GAB-305272'), findsOneWidget);

    final cancelButton = find.widgetWithText(fm.TextButton, 'Cancel');
    expect(cancelButton, findsOneWidget);
    await tester.tap(cancelButton);
    await tester.pumpAndSettle();

    expect(latestSettings.pendingPairingCode, isNull);
  });
  testWidgets('handles Confirm on Link a Device (QR) pairing flow', (
    WidgetTester tester,
  ) async {
    GabataSettings latestSettings = const GabataSettings(
      pendingPairingCode: 'GAB-305272',
    );
     await tester.binding.setSurfaceSize(const Size(1200, 800));
     addTearDown(() => tester.binding.setSurfaceSize(null));
     await tester.pumpWidget(
        fm.MaterialApp(
        key: const ValueKey('qr_pairing_test_app'),
        home: StatefulBuilder(
          builder: (context, setState) {
            return GabataSettingsScreen(
              initialSettings: latestSettings,
              onSettingsChanged: (updated) {
                setState(() {
                  latestSettings = updated;
                });
              },
            );
          },
        ),
      ),
    );

  final confirmButton = find.widgetWithText(fm.TextButton, 'Confirm');
    await tester.scrollUntilVisible(
      confirmButton,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(confirmButton, findsOneWidget);
    await tester.tap(confirmButton);
    await tester.pumpAndSettle();

  expect(latestSettings.pendingPairingCode, isNull);
});
}
