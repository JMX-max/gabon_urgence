import 'package:flutter/material.dart';
import 'sos_screen.dart';
import 'accueil_screen.dart';
import 'first_aid_list_screen.dart';
import 'historique_screen.dart';
import 'contacts_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _ongletActif = 0;

  final List<Widget> _pages = const [
    SosScreen(),
    AccueilScreen(),
    FirstAidListScreen(),
    HistoriqueScreen(),
    ContactsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _ongletActif, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _ongletActif,
        onDestinationSelected: (i) => setState(() => _ongletActif = i),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFCC0000),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.sos, color: Color(0xFFCC0000)),
            selectedIcon: Icon(Icons.sos, color: Colors.white),
            label: 'SOS',
          ),
          NavigationDestination(
            icon: Icon(Icons.apps, color: Color(0xFFCC0000)),
            selectedIcon: Icon(Icons.apps, color: Colors.white),
            label: 'Services',
          ),
          NavigationDestination(
            icon: Icon(Icons.medical_information, color: Color(0xFFCC0000)),
            selectedIcon: Icon(Icons.medical_information, color: Colors.white),
            label: 'Secours',
          ),
          NavigationDestination(
            icon: Icon(Icons.history, color: Color(0xFFCC0000)),
            selectedIcon: Icon(Icons.history, color: Colors.white),
            label: 'Historique',
          ),
          NavigationDestination(
            icon: Icon(Icons.contacts, color: Color(0xFFCC0000)),
            selectedIcon: Icon(Icons.contacts, color: Colors.white),
            label: 'Contacts',
          ),
        ],
      ),
    );
  }
}