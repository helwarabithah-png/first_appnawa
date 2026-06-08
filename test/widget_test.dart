// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:first_appnawa/main.dart';

void main() {
  testWidgets('Home page renders branding and shop button', (WidgetTester tester) async {
    await tester.pumpWidget(const FashionShopApp());

    expect(find.text('THE HN'), findsOneWidget);
    expect(find.text('Minimal Luxury Fashion'), findsOneWidget);
    expect(find.text('Shop Now'), findsOneWidget);
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}
