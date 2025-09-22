// lib/features/auth/presentation/sign_in_page.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../auth/data/auth_repository.dart';
import 'sign_up_page.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  final _repo = AuthRepository();

  Future<void> _signIn() async {
    setState(() { _loading = true; _error = null; });
    try {
      await _repo.signIn(email: _email.text, password: _password.text);
    } on FirebaseAuthException catch (e) {
      setState(() { _error = e.message; });
    } catch (e) {
      setState(() { _error = e.toString(); });
    } finally {
      if (mounted) setState(() { _loading = false; });
    }
  }

  Future<void> _reset() async {
    if (_email.text.isEmpty) {
      setState(() { _error = 'Введите E-mail для восстановления'; });
      return;
    }
    try {
      await _repo.sendPasswordReset(email: _email.text);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Письмо для сброса пароля отправлено')),
        );
      }
    } on FirebaseAuthException catch (e) {
      setState(() { _error = e.message; });
    } catch (e) {
      setState(() { _error = e.toString(); });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Вход')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _email, decoration: const InputDecoration(labelText: 'E-mail')),
            const SizedBox(height: 12),
            TextField(controller: _password, decoration: const InputDecoration(labelText: 'Пароль'), obscureText: true),
            const SizedBox(height: 12),
            if (_error != null) Text(_error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _loading ? null : _signIn,
              child: _loading ? const CircularProgressIndicator() : const Text('Войти'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _loading ? null : () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SignUpPage()));
              },
              child: const Text('Создать аккаунт'),
            ),
            TextButton(
              onPressed: _loading ? null : _reset,
              child: const Text('Забыли пароль?'),
            ),
          ],
        ),
      ),
    );
  }
}
