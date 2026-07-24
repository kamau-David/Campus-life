import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'state/app_state.dart';

void main() => runApp(const CampusLifeApp());

class CampusLifeApp extends StatelessWidget {
  const CampusLifeApp({super.key});

  ThemeData _theme(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF0B6E4F),
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) {
        return MaterialApp(
          title: 'Campus Life',
          debugShowCheckedModeBanner: false,
          themeMode: AppState.instance.themeMode,
          theme: _theme(Brightness.light),
          darkTheme: _theme(Brightness.dark),
          home: const LoginScreen(),
        );
      },
    );
  }
}
