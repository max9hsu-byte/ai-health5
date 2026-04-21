import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/root_shell.dart';
import 'state/app_state.dart';

void main() {
  final state = AppState();
  runApp(AIHealthFullApp(state: state));
}

class AIHealthFullApp extends StatelessWidget {
  final AppState state;
  const AIHealthFullApp({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Health',
      theme: AppTheme.light,
      home: RootShell(state: state),
    );
  }
}
