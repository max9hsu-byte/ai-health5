import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/root_shell.dart';
import 'state/app_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final state = AppState();
  runApp(AIHealthMergedApp(state: state));
}

class AIHealthMergedApp extends StatelessWidget {
  final AppState state;
  const AIHealthMergedApp({super.key, required this.state});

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
