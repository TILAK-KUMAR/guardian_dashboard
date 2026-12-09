
import 'package:flutter_test/flutter_test.dart';
import 'package:guardian_dashboard/features/authentication/data/datasources/demo_auth_service.dart';

void main() {
  late DemoAuthService authService;

  setUp(() {
    authService = DemoAuthService();
  });

  test('should be unauthenticated initially', () {
    expect(authService.isAuthenticated, false);
  });

  test('should authenticate after sign in', () {
    authService.signIn();

    expect(authService.isAuthenticated, true);
  });

  test('should unauthenticate after sign out', () {
    authService.signIn();
    authService.signOut();

    expect(authService.isAuthenticated, false);
  });
}
