class AuthService {
  // Singleton instance
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  // In-memory user data storage
  final Map<String, String> _users = {};

  /// Registers a new user with email and password.
  void register(String email, String password) {
    _users[email] = password;
  }

  /// Verifies if a user with the given email and password exists.
  bool login(String email, String password) {
    if (_users.containsKey(email)) {
      return _users[email] == password;
    }
    return false;
  }
}
