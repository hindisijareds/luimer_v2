import 'package:flutter/foundation.dart';

class AuthService extends ChangeNotifier {
  bool _loggedIn = false;
  String? _email;

  bool get loggedIn => _loggedIn;
  String? get email => _email;

  Future<void> login(String email, String password) async {
    // Fake delay
    await Future.delayed(const Duration(milliseconds: 400));

    // Simple validation example
    if (email.trim().isEmpty || password.length < 6) {
      throw Exception("Invalid email or password (min 6 chars).");
    }

    _loggedIn = true;
    _email = email.trim();
    notifyListeners();
  }

  Future<void> register(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 400));

    if (email.trim().isEmpty || password.length < 6) {
      throw Exception("Invalid email or password (min 6 chars).");
    }

    // Auto-login after register
    _loggedIn = true;
    _email = email.trim();
    notifyListeners();
  }

  void logout() {
    _loggedIn = false;
    _email = null;
    notifyListeners();
  }
}
