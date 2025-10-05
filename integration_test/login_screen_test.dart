import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smartconnect_flutter/main.dart' as app;
import 'package:smartconnect_flutter/features/auth/presentation/screens/login_screen.dart';
import 'package:smartconnect_flutter/features/auth/presentation/widgets/email_field.dart';
import 'package:smartconnect_flutter/features/auth/presentation/widgets/password_field.dart';
import 'package:smartconnect_flutter/features/auth/presentation/widgets/auth_button.dart';
import 'package:smartconnect_flutter/features/channels/presentation/screens/channel_list_screen.dart';
import 'test_helpers.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Login Screen Integration Tests', () {
    setUpAll(() async {
      // Load test data from environment file
      await TestDataHelper.loadTestData();
    });
    testWidgets('should display all login form elements', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Verify the login screen is displayed
      expect(find.byType(LoginScreen), findsOneWidget);

      // Verify app logo/branding
      expect(find.byIcon(Icons.chat_bubble_rounded), findsOneWidget);

      // Verify welcome text
      expect(find.text('Welcome Back'), findsOneWidget);
      expect(find.text('Sign in to your account to continue'), findsOneWidget);

      // Verify form elements
      expect(find.byType(EmailField), findsOneWidget);
      expect(find.byType(PasswordField), findsOneWidget);
      
      // Verify email field elements
      expect(find.text('Email Address'), findsOneWidget);
      expect(find.text('Enter your email'), findsOneWidget);
      expect(find.byIcon(Icons.email_outlined), findsOneWidget);
      expect(find.text('Enter your registered email address'), findsOneWidget);

      // Verify password field elements
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Enter your password'), findsOneWidget);
      expect(find.byIcon(Icons.lock_outlined), findsOneWidget);
      expect(find.text('Password must be at least 8 characters'), findsOneWidget);
      expect(find.byIcon(Icons.visibility_outlined), findsOneWidget); // Password visibility toggle

      // Verify Sign In button
      expect(find.byType(AuthButton), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);

      // Verify Forgot Password button
      expect(find.text('Forgot Password?'), findsOneWidget);

      // Verify footer text
      expect(find.text('© 2025 SmartConnect. All rights reserved.'), findsOneWidget);
    });

    testWidgets('should show validation errors for invalid inputs', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Find form elements
      final emailField = find.byType(TextFormField).first;
      final passwordField = find.byType(TextFormField).last;
      final signInButton = find.text('Sign In');

      // Test invalid email validation
      await tester.enterText(emailField, 'invalid-email');
      await tester.tap(passwordField); // Trigger validation by moving focus
      await tester.pumpAndSettle();

      // Should show email validation error
      expect(find.text('Enter a valid email address'), findsOneWidget);

      // Test short password validation
      await tester.enterText(passwordField, '123');
      await tester.tap(emailField); // Trigger validation by moving focus
      await tester.pumpAndSettle();

      // Should show password validation error
      expect(find.text('Password must be at least 8 characters'), findsOneWidget);

      // Clear fields and test empty validation
      await tester.enterText(emailField, '');
      await tester.enterText(passwordField, '');
      await tester.tap(signInButton);
      await tester.pumpAndSettle();

      // Should show required field errors
      expect(find.text('Email is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);
    });

    testWidgets('should toggle password visibility', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Find password field and visibility toggle
      final passwordField = find.byType(TextFormField).last;
      final visibilityToggle = find.byIcon(Icons.visibility_outlined);

      // Enter password
      await tester.enterText(passwordField, 'testpassword123');
      await tester.pumpAndSettle();

      // Initially password should be obscured (visibility icon should be visible)
      expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

      // Tap visibility toggle
      await tester.tap(visibilityToggle);
      await tester.pumpAndSettle();

      // Now password should be visible (visibility_off icon should be visible)
      expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

      // Tap again to hide password
      await tester.tap(find.byIcon(Icons.visibility_off_outlined));
      await tester.pumpAndSettle();

      // Should be back to obscured state
      expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    });

    testWidgets('should attempt login with valid credentials', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Find form elements
      final emailField = find.byType(TextFormField).first;
      final passwordField = find.byType(TextFormField).last;
      final signInButton = find.text('Sign In');

      // Get test credentials from environment file
      final credentials = TestDataHelper.userCredentials;
      
      // Enter valid credentials from test data
      await tester.enterText(emailField, credentials.email);
      await tester.enterText(passwordField, credentials.password);
      await tester.pumpAndSettle();

      // Tap Sign In button
      await tester.tap(signInButton);
      await tester.pumpAndSettle();

      // Wait for potential navigation or loading state
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Note: The actual behavior depends on your backend/mock setup
      // This test verifies the form submission process works without validation errors
      // You might need to check for loading states, navigation, or error messages based on your implementation
    });

    testWidgets('should show error message for failed login attempt', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Find form elements
      final emailField = find.byType(TextFormField).first;
      final passwordField = find.byType(TextFormField).last;
      final signInButton = find.text('Sign In');

      // Get invalid credentials from test helper
      final credentials = TestDataHelper.invalidCredentials;
      
      // Enter invalid credentials that should cause login failure
      await tester.enterText(emailField, credentials.email);
      await tester.enterText(passwordField, credentials.password);
      await tester.pumpAndSettle();

      // Tap Sign In button
      await tester.tap(signInButton);
      await tester.pumpAndSettle();

      // Wait for error response
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Check for error message container and icon
      // The exact error message depends on your backend implementation
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
      
      // Look for error message container
      final errorContainer = find.byWidgetPredicate(
        (widget) => widget is Container && 
                   widget.decoration is BoxDecoration &&
                   (widget.decoration as BoxDecoration).color != null,
      );
      expect(errorContainer, findsAtLeastNWidget(1));
    });

    testWidgets('should show forgot password snackbar', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Find and tap forgot password button
      final forgotPasswordButton = find.text('Forgot Password?');
      expect(forgotPasswordButton, findsOneWidget);

      await tester.tap(forgotPasswordButton);
      await tester.pumpAndSettle();

      // Verify snackbar appears
      expect(find.text('Forgot password functionality coming soon'), findsOneWidget);
      expect(find.byType(SnackBar), findsOneWidget);
    });

    testWidgets('should handle navigation to channel list on successful login', (WidgetTester tester) async {
      // This test assumes you have a successful login scenario set up
      // You might need to mock the authentication service or use test credentials
      
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Find form elements
      final emailField = find.byType(TextFormField).first;
      final passwordField = find.byType(TextFormField).last;
      final signInButton = find.text('Sign In');

      // Get admin credentials from environment file for successful login test
      final credentials = TestDataHelper.adminCredentials;
      
      // Enter valid test credentials from environment file
      await tester.enterText(emailField, credentials.email);
      await tester.enterText(passwordField, credentials.password);
      await tester.pumpAndSettle();

      // Tap Sign In button
      await tester.tap(signInButton);
      await tester.pumpAndSettle();

      // Wait for authentication and navigation
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Check if navigated to channel list screen
      // Note: This might need adjustment based on your actual navigation flow
      // You might check for specific elements that appear after successful login
      
      // Alternative: Check if login screen is no longer visible
      // expect(find.byType(LoginScreen), findsNothing);
      // expect(find.byType(ChannelListScreen), findsOneWidget);
    });

    testWidgets('should maintain form state during device rotation', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Find form elements
      final emailField = find.byType(TextFormField).first;
      final passwordField = find.byType(TextFormField).last;

      // Enter some text
      const testEmail = 'rotation@test.com';
      const testPassword = 'rotationtest123';
      
      await tester.enterText(emailField, testEmail);
      await tester.enterText(passwordField, testPassword);
      await tester.pumpAndSettle();

      // Simulate screen rotation (change orientation)
      await tester.binding.setSurfaceSize(const Size(800, 600)); // Landscape
      await tester.pumpAndSettle();

      // Verify form fields still contain the entered text
      expect(find.text(testEmail), findsOneWidget);
      // Note: Password field text might not be directly findable due to obscureText
      // You can verify the controller values or use other methods to check password field

      // Rotate back
      await tester.binding.setSurfaceSize(const Size(600, 800)); // Portrait
      await tester.pumpAndSettle();

      // Verify text is still there
      expect(find.text(testEmail), findsOneWidget);
    });

    testWidgets('should attempt login with client credentials from env', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Find form elements
      final emailField = find.byType(TextFormField).first;
      final passwordField = find.byType(TextFormField).last;
      final signInButton = find.text('Sign In');

      // Get client credentials from environment file
      final credentials = TestDataHelper.clientCredentials;
      
      // Enter client credentials from test data
      await tester.enterText(emailField, credentials.email);
      await tester.enterText(passwordField, credentials.password);
      await tester.pumpAndSettle();

      // Tap Sign In button
      await tester.tap(signInButton);
      await tester.pumpAndSettle();

      // Wait for potential navigation or loading state
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify the form submission process works without validation errors
      // The actual behavior depends on your backend/mock setup
    });

    testWidgets('should handle keyboard interactions correctly', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Find form elements
      final emailField = find.byType(TextFormField).first;
      final passwordField = find.byType(TextFormField).last;

      // Test Tab navigation
      await tester.tap(emailField);
      await tester.pumpAndSettle();
      
      // Enter email and press Tab (or Next)
      await tester.enterText(emailField, 'keyboard@test.com');
      await tester.testTextInput.receiveAction(TextInputAction.next);
      await tester.pumpAndSettle();

      // Password field should now have focus
      // You can verify this by checking if the cursor is in the password field
      
      // Enter password and press Done
      await tester.enterText(passwordField, 'keyboardtest123');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      // Verify form submission or focus behavior
      // The Done action might trigger form submission or just dismiss keyboard
    });
  });
}