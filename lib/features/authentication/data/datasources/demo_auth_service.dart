class DemoAuthService {
  bool _isAuthenticated = false;

  bool get isAuthenticated => _isAuthenticated;

  void signIn() {
    _isAuthenticated = true;
  }

  void signOut() {
    _isAuthenticated = false;
  }
}
