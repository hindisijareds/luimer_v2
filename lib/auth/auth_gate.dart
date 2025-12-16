import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'login_page.dart';

// TODO: change this import to your app's real home/root page
import '../main.dart'; // if your Home is here; adjust as needed

class AuthGate extends StatelessWidget {
  final AuthService auth;
  final Widget home;

  const AuthGate({super.key, required this.auth, required this.home});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: auth,
      builder: (_, __) => auth.loggedIn ? home : LoginPage(auth: auth),
    );
  }
}
