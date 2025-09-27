import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mina_app/main.dart';

void main() {
  testWidgets('Login screen test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Verify that the login screen is shown
    expect(find.text('مرحباً بك 👋'), findsOneWidget);
    expect(find.text('اسم المستخدم'), findsOneWidget);
    expect(find.text('كلمة المرور'), findsOneWidget);
    expect(find.text('تسجيل الدخول'), findsOneWidget);

    // Enter username and password
    await tester.enterText(find.byType(TextField).at(0), 'user');
    await tester.enterText(find.byType(TextField).at(1), '1234');

    // Tap the login button
    await tester.tap(find.text('تسجيل الدخول'));
    await tester.pumpAndSettle();

    // Verify that we navigate to home screen
    expect(find.text('مرحبا user'), findsOneWidget);
    expect(find.text('العناصر'), findsOneWidget);
  });

  testWidgets('Login with wrong credentials', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Enter wrong username and password
    await tester.enterText(find.byType(TextField).at(0), 'wrong');
    await tester.enterText(find.byType(TextField).at(1), 'wrong');

    // Tap the login button
    await tester.tap(find.text('تسجيل الدخول'));
    await tester.pump();

    // Verify error message
    expect(find.text('بيانات الدخول غير صحيحة'), findsOneWidget);
  });
}
