import 'package:flutter/material.dart';
import 'log_in_page.dart';
import 'sing_in_page.dart'; // ✅ corrected filename case

/// Switch between Login and Signup screens
class AuthSwitcher extends StatefulWidget {
  final bool startWithLogin; // ✅ allow resetting

  const AuthSwitcher({super.key, this.startWithLogin = true});

  @override
  State<AuthSwitcher> createState() => _AuthSwitcherState();
}

class _AuthSwitcherState extends State<AuthSwitcher> {
  late bool showLogin;

  @override
  void initState() {
    super.initState();
    showLogin = widget.startWithLogin; // ✅ always reset on widget rebuild
  }

  void _togglePage() {
    setState(() => showLogin = !showLogin);
  }

  @override
  Widget build(BuildContext context) {
    return showLogin
        ? LoginPage(onSwitchToSignUp: _togglePage)
        : SignUpPage(onSwitchToLogin: _togglePage);
  }
}
