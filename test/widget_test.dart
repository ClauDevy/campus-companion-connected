import 'package:campus_companion_connected/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Home shows the app title and welcome card',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CampusCompanionApp());

    expect(find.text('Campus Companion'), findsOneWidget);
    expect(find.text('Welcome to the Connected Campus Hub'), findsOneWidget);
  });

  testWidgets('Drawer opens and lists Home and About',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CampusCompanionApp());

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('About'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });
}
