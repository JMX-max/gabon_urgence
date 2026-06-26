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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(centerTitle: true),
      ),
      home: const MainScreen(),
    );
  }
}
