import 'dart:io';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class TestDataHelper {
  static bool _isLoaded = false;
  
  /// Loads environment variables from the test_data.env file
  static Future<void> loadTestData() async {
    if (_isLoaded) return;
    
    final envFile = File('integration_test/test_data.env');
    if (await envFile.exists()) {
      await dotenv.load(fileName: 'integration_test/test_data.env');
      _isLoaded = true;
    } else {
      throw Exception('Test data file not found: integration_test/test_data.env');
    }
  }
  
  /// Gets test organization admin credentials
  static TestCredentials get adminCredentials => TestCredentials(
    email: dotenv.env['TEST_ORG2_ADMIN_EMAIL'] ?? 'admin@test-org-beta.com',
    password: dotenv.env['TEST_ORG2_ADMIN_PASSWORD'] ?? 'TestAdmin123!',
  );
  
  /// Gets test organization user credentials
  static TestCredentials get userCredentials => TestCredentials(
    email: dotenv.env['TEST_ORG2_USER_EMAIL'] ?? 'user@test-org-beta.com',
    password: dotenv.env['TEST_ORG2_USER_PASSWORD'] ?? 'TestUser123!',
  );
  
  /// Gets test organization client credentials
  static TestCredentials get clientCredentials => TestCredentials(
    email: dotenv.env['TEST_ORG2_CLIENT_EMAIL'] ?? 'client@test-org-beta.com',
    password: dotenv.env['TEST_ORG2_CLIENT_PASSWORD'] ?? 'TestClient123!',
  );
  
  /// Gets invalid credentials for testing error cases
  static TestCredentials get invalidCredentials => const TestCredentials(
    email: 'invalid@example.com',
    password: 'wrongpassword',
  );
}

class TestCredentials {
  final String email;
  final String password;
  
  const TestCredentials({
    required this.email,
    required this.password,
  });
}