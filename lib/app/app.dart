import 'package:flutter/material.dart';
import 'theme.dart';
import '../features/auth/presentation/auth_gate.dart';

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AppToLife',
      theme: lightTheme,
      home: const AuthGate(),
      // при желании: routerConfig: goRouter,
    );
  }
}
