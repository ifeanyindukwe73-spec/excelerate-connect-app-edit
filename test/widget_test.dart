// Basic widget test for Excelerate Connect app
import 'package:excelerate_connect/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:excelerate_connect/main.dart';
import 'package:excelerate_connect/services/data_service.dart';
import 'package:excelerate_connect/providers/auth_provider.dart';
import 'package:excelerate_connect/providers/program_provider.dart';
import 'package:excelerate_connect/providers/user_provider.dart';

void main() {
  testWidgets('App launches with login screen', (WidgetTester tester) async {
    // Initialize data service
    final dataService = DataService();
    await dataService.loadData();

    // Build our app and trigger a frame
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider(dataService)),
          ChangeNotifierProvider(create: (_) => ProgramProvider(dataService)),
          ChangeNotifierProvider(create: (_) => UserProvider(dataService)),
        ],
        child: const ExcelerateApp(),
      ),
    );

    // Wait for initial frame
    await tester.pumpAndSettle();

    // Verify that login screen elements are present
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Sign in to continue your learning journey'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('Login screen has email and password fields',
          (WidgetTester tester) async {
        final dataService = DataService();
        await dataService.loadData();

        await tester.pumpWidget(
          MultiProvider(
            providers: [
              ChangeNotifierProvider(create: (_) => AuthProvider(dataService)),
              ChangeNotifierProvider(create: (_) => ProgramProvider(dataService)),
              ChangeNotifierProvider(create: (_) => UserProvider(dataService)),
            ],
            child: const ExcelerateApp(),
          ),
        );

        await tester.pumpAndSettle();

        // Check for email field
        expect(find.widgetWithText(TextFormField, 'Email address'), findsOneWidget);

        // Check for password field
        expect(find.widgetWithText(TextFormField, 'Password'), findsOneWidget);
      });
}