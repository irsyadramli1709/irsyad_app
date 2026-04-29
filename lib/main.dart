import 'package:flutter/material.dart';
import 'globals.dart';
import 'auth_screens.dart';

void main() {
  runApp(const SolaraXApp());
}

class SolaraXApp extends StatelessWidget {
  const SolaraXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'solaraX Pro',
          themeMode: currentMode,
          theme: ThemeData(
            fontFamily: 'Poppins',
            primarySwatch: Colors.green,
            brightness: Brightness.light,
            scaffoldBackgroundColor: const Color(0xFFF4F7F6),
            cardColor: Colors.white,
            appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFF4F7F6), foregroundColor: Colors.black87, elevation: 0),
          ),
          darkTheme: ThemeData(
            fontFamily: 'Poppins',
            primarySwatch: Colors.green,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF121212),
            cardColor: const Color(0xFF1E1E1E),
            appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF121212), foregroundColor: Colors.white, elevation: 0),
          ),
          home: const LoginScreen(),
        );
      },
    );
  }
}