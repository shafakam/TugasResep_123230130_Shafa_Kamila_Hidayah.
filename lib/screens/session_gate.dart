import 'package:flutter/material.dart';
import 'package:masakin/screens/login_page.dart';
import 'package:masakin/screens/main_shell.dart';
import 'package:masakin/storage/auth_service.dart';
import 'package:masakin/widget/loading_widget.dart';

class SessionGate extends StatefulWidget {
  const SessionGate({super.key});

  @override
  State<SessionGate> createState() => _SessionGateState();
}

class _SessionGateState extends State<SessionGate> {
  final _authService = AuthService();
  bool? _loggedIn;

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final loggedIn = await _authService.isLoggedIn();
    if (!mounted) return;
    setState(() => _loggedIn = loggedIn);
  }

  @override
  Widget build(BuildContext context) {
    if (_loggedIn == null) {
      return const Scaffold(body: LoadingWidget());
    }
    return _loggedIn! ? const MainShell() : const LoginPage();
  }
}
