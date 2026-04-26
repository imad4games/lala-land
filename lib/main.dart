import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const LalaLandApp());
}

class LalaLandApp extends StatelessWidget {
  const LalaLandApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lala Land',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xFF6C63FF),
          onPrimary: Colors.white,
          secondary: Color(0xFFFFD700),
          onSecondary: Colors.black,
          error: Colors.red,
          onError: Colors.white,
          surface: Colors.white,
          onSurface: Colors.black,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}