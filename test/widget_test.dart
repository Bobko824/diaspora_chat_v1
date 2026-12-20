import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:diaspora_chat_v1/screens/chat_screen.dart';
import 'package:diaspora_chat_v1/screens/home_screen.dart';

void main() {
  testWidgets('HabeshaGoldChatScreen opens profile sheet and sends a message', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: HabeshaGoldChatScreen()),
    );

    await tester.enterText(find.byType(TextField), 'Selam from test');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pump();

    expect(find.text('Selam from test'), findsOneWidget);

    await tester.tap(find.text('Selam Tadessy'));
    await tester.pumpAndSettle();

    expect(find.text('Selam Tadessy, 26'), findsOneWidget);
  });

  testWidgets('HabeshaHomeScreen renders discovery grid and navigates tabs', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HabeshaHomeScreen()));

    expect(find.text('Habesha Gold'), findsOneWidget);
    expect(find.text('100 Gold'), findsOneWidget);

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();

    expect(find.text('Favorites'), findsWidgets);
  });
}