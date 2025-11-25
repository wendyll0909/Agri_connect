import 'package:agri_connect/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:agri_connect/main.dart';

void main() {
  testWidgets('App starts successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AgriConnectApp());

    // Verify that our app starts with HomeScreen
    expect(find.byType(HomeScreen), findsOneWidget);
  });
}