import 'package:integration_test/integration_test.dart';

import 'login_screen_test.dart' as login_screen_test;
import 'test_helpers.dart';

void main() async {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  
  // Load test data from environment file before running any tests
  await TestDataHelper.loadTestData();
  
  // Run all integration tests
  login_screen_test.main();
}