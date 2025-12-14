// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flexpark/main.dart';

void main() {
  testWidgets('welcome screen navigates into map', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text("Let's Go"), findsOneWidget);

    await tester.tap(find.text("Let's Go"));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.account_circle), findsOneWidget);
  });

  testWidgets('user menu shows options and navigates to bookings', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text("Let's Go"));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.account_circle));
    await tester.pumpAndSettle();

    expect(find.text('Quick actions'), findsOneWidget);
    expect(find.text('My Bookings'), findsOneWidget);

    await tester.tap(find.text('My Bookings'));
    await tester.pumpAndSettle();

    expect(find.text('My Bookings'), findsWidgets);
  });
}
