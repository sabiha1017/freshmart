import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freshmart/main.dart';

void main() {
  testWidgets('FreshMart app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FreshMartApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
