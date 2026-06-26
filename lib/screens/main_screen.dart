import 'package:flutter/material.dart';
import 'sos_screen.dart';
import 'accueil_screen.dart';
import 'first_aid_list_screen.dart';
import 'historique_screen.dart';
import 'contacts_screen.dart';

/// Page racine de l'application : navigation par onglets entre les
/// 5 grandes sections de l'app.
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
        destinations: const [
          NavigationDestination(icon: Icon(Icons.sos), label: 'SOS'),
          NavigationDestination(icon: Icon(Icons.apps), label: 'Services'),
          NavigationDestination(
              icon: Icon(Icons.medical_information), label: 'Secours'),
          NavigationDestination(icon: Icon(Icons.history), label: 'Historique'),
          NavigationDestination(icon: Icon(Icons.contacts), label: 'Contacts'),
        ],
      ),
    );
  }
}
