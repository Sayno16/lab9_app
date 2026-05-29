import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab9_app/main.dart';

void main() {

  testWidgets('Button appears on screen', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    expect(find.byKey(Key("button")), findsOneWidget);
  });

  testWidgets('Text input works correctly', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    await tester.enterText(find.byKey(Key("textField")), "Hello");
    await tester.tap(find.byKey(Key("button")));
    await tester.pump();

    expect(find.text("Hello"), findsWidgets);
  });

  testWidgets('Navigation works properly', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    await tester.tap(find.byKey(Key("navigate")));
    await tester.pumpAndSettle();

    expect(find.text("Welcome to the Universe 🌌"), findsOneWidget);
  });

}