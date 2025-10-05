# Integration Tests

This directory contains integration tests for the SmartConnect Flutter application using the `integration_test` package.

## Available Tests

### Login Screen Tests (`login_screen_test.dart`)

Comprehensive integration tests for the login functionality including:

1. **UI Element Verification**: Tests that all login form elements are displayed correctly
   - App logo and branding
   - Welcome text
   - Email field with proper labels and icons
   - Password field with visibility toggle
   - Sign In button
   - Forgot Password button
   - Footer text

2. **Form Validation Tests**: Verifies client-side validation
   - Invalid email format validation
   - Password length validation (minimum 8 characters)
   - Required field validation for empty inputs
   - Real-time validation on user interaction

3. **Interactive Elements**: Tests user interactions
   - Password visibility toggle functionality
   - Keyboard navigation (Tab/Next/Done)
   - Form state persistence during screen rotation

4. **Authentication Flow**: Tests login scenarios
   - Valid credentials submission
   - Invalid credentials error handling
   - Error message display
   - Navigation after successful login

5. **Additional Features**: Tests supplementary functionality
   - Forgot password snackbar
   - Responsive layout behavior
   - Form state management

## Running Integration Tests

### Prerequisites

1. Ensure you have Flutter installed and configured
2. Make sure you have a connected device or running emulator
3. Verify the `integration_test` package is included in `pubspec.yaml` (already done)

### Running Tests

#### Run all integration tests:
```bash
flutter test integration_test/
```

#### Run specific test file:
```bash
flutter test integration_test/login_screen_test.dart
```

#### Run with specific device:
```bash
flutter test integration_test/ -d <device-id>
```

#### Run tests with verbose output:
```bash
flutter test integration_test/ -v
```

#### Run tests on Chrome (for web):
```bash
flutter test integration_test/ -d chrome
```

### Android/iOS Specific Commands

#### For Android:
```bash
flutter test integration_test/ -d android
```

#### For iOS:
```bash
flutter test integration_test/ -d ios
```

### Debugging Tests

#### Run tests with debugging enabled:
```bash
flutter test integration_test/ --debug
```

#### Run tests with observatory:
```bash
flutter test integration_test/ --start-paused
```

## Test Configuration Notes

### Backend/API Dependencies

Some tests may require specific backend configurations:

1. **Successful Login Test**: May need valid test credentials or mock authentication
2. **Failed Login Test**: Should work with any invalid credentials
3. **Error Message Tests**: Depend on your backend error response format

### Environment Setup

For consistent test results, consider:

1. **Test Data**: Set up known test accounts in your backend
2. **Mock Services**: Use mocked authentication services for consistent results
3. **Network Conditions**: Tests may behave differently with/without network connectivity

### Customizing Tests

To adapt tests for your specific setup:

1. **Update Credentials**: Change test email/password in successful login tests
2. **Error Messages**: Adjust expected error messages to match your backend responses
3. **Navigation Flow**: Update navigation expectations based on your app's routing
4. **Timeouts**: Adjust wait times based on your backend response times

## Troubleshooting

### Common Issues

1. **Tests timing out**: Increase wait times in `pumpAndSettle()` calls
2. **Elements not found**: Verify widget keys or text content matches expectations
3. **Network errors**: Ensure backend is running or use mocked services
4. **Platform differences**: Some tests may behave differently on different platforms

### Debug Tips

1. Add `await tester.pump()` calls to see intermediate states
2. Use `printToConsole()` to debug widget tree
3. Add screenshots with `await binding.takeScreenshot()`
4. Use `finder.evaluate()` to debug finder issues

## Adding New Tests

When adding new integration tests:

1. Follow the existing test structure and naming conventions
2. Group related tests using `group()` functions
3. Use descriptive test names that explain the scenario
4. Include setup and teardown if needed
5. Add comprehensive assertions
6. Document any special requirements or dependencies

## CI/CD Integration

These tests can be integrated into CI/CD pipelines:

```yaml
# Example GitHub Actions step
- name: Run Integration Tests
  run: |
    flutter test integration_test/
  env:
    FLUTTER_TEST_DEVICE_ID: emulator-5554
```

## Performance Considerations

Integration tests are slower than unit tests because they:
- Start the full application
- Interact with real UI elements  
- May make network requests
- Run on actual devices/emulators

Consider running them:
- On pull requests
- Before releases
- On a schedule (nightly builds)
- On specific branches only