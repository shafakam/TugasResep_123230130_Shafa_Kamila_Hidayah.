import 'package:flutter/material.dart';
import 'package:masakin/app_colors.dart';
import 'package:masakin/storage/auth_service.dart';
import 'package:masakin/widget/auth_card.dart';
import 'package:masakin/widget/snackbar_helper.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _authService = AuthService();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    await _authService.register(
      username: _usernameController.text.trim(),
      password: _passwordController.text,
    );
    if (!mounted) return;
    showMasakinMessage(context, 'Akun berhasil dibuat. Silakan login.');
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AuthCard(
      title: 'Bikin akun\nMasakin',
      subtitle: 'Simpan sesi secara lokal dan mulai kumpulkan resep andalan.',
      children: [
        Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.person_outline),
                  hintText: 'Username',
                ),
                validator: (value) => value == null || value.trim().length < 3
                    ? 'Minimal 3 karakter'
                    : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.lock_outline),
                  hintText: 'Password',
                  suffixIcon: IconButton(
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                ),
                validator: (value) => value == null || value.length < 6
                    ? 'Minimal 6 karakter'
                    : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _confirmController,
                obscureText: _obscurePassword,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.verified_user_outlined),
                  hintText: 'Konfirmasi password',
                ),
                validator: (value) => value != _passwordController.text
                    ? 'Konfirmasi password tidak sama'
                    : null,
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: _register,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primaryYellow,
              foregroundColor: AppColors.ink,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Register'),
          ),
        ),
      ],
    );
  }
}
