// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:customscrollview/main.dart';

void main() {
  testWidgets('Floating App Bar smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app bar title is present.
    expect(find.text('Floating App Bar'), findsOneWidget);

    // Verify that list items are present.
    expect(find.text('Item #0'), findsOneWidget);

    // Scroll down the list.
    await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -300.0));
    await tester.pumpAndSettle();

    // Verify that the first item is no longer visible after scrolling.
    expect(find.text('Item #0'), findsNothing);
  });
}
