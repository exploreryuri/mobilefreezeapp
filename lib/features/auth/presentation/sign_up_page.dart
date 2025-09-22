// lib/features/auth/presentation/sign_up_page.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../auth/data/auth_repository.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _password2 = TextEditingController();
  bool _loading = false;
  String? _error;

  final _repo = AuthRepository();

  Future<void> _signUp() async {
    if (_password.text != _password2.text) {
      setState(() { _error = 'Пароли не совпадают'; });
      return;
    }
    if (_password.text.length < 6) {
      setState(() { _error = 'Пароль должен быть не короче 6 символов'; });
      return;
    }
    setState(() { _loading = true; _error = null; });
    try {
      await _repo.signUp(email: _email.text, password: _password.text);
      if (mounted) Navigator.of(context).pop(); // вернёмся на SignIn, но уже залогинены
    } on FirebaseAuthException catch (e) {
      setState(() { _error = e.message; });
    } catch (e) {
      setState(() { _error = e.toString(); });
    } finally {
      if (mounted) setState(() { _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Регистрация')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _email, decoration: const InputDecoration(labelText: 'E-mail')),
            const SizedBox(height: 12),
            TextField(controller: _password, decoration: const InputDecoration(labelText: 'Пароль'), obscureText: true),
            const SizedBox(height: 12),
            TextField(controller: _password2, decoration: const InputDecoration(labelText: 'Повторите пароль'), obscureText: true),
            const SizedBox(height: 12),
            if (_error != null) Text(_error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _loading ? null : _signUp,
              child: _loading ? const CircularProgressIndicator() : const Text('Зарегистрироваться'),
            ),
          ],
        ),
      ),
    );
  }
}
