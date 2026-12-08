import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:life_os/app/life_os_app.dart';

void main() {
  testWidgets('shows Today and all five destinations', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: LifeOsApp()));
    await tester.pumpAndSettle();

    expect(find.text('Daily quests'), findsOneWidget);
    for (final label in ['Today', 'Vision', 'Mission', 'Journal', 'Stats']) {
      expect(find.widgetWithText(NavigationDestination, label), findsOneWidget);
    }
  });
}

