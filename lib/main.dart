import 'package:flutter/material.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const GabonUrgenceApp());
}

class GabonUrgenceApp extends StatelessWidget {
  const GabonUrgenceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gabon Urgence',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xFFCC0000),       // Rouge ambulance
          onPrimary: Colors.white,
          secondary: Color(0xFFFF1A1A),     // Rouge vif pour accents
          onSecondary: Colors.white,
          error: Color(0xFF8B0000),         // Rouge foncé erreurs
          onError: Colors.white,
          surface: Colors.white,
          onSurface: Color(0xFF1A1A1A),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Color(0xFFCC0000),
          foregroundColor: Colors.white,
          elevation: 4,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFCC0000),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: Color(0xFFCC0000),
            fontWeight: FontWeight.bold,
          ),
          headlineMedium: TextStyle(
            color: Color(0xFFCC0000),
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle(color: Color(0xFF1A1A1A)),
          bodyMedium: TextStyle(color: Color(0xFF1A1A1A)),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFFCC0000),
        ),
      ),
      home: const MainScreen(),
    );
  }
}