import 'package:flutter/material.dart';
import '../data/first_aid_data.dart';
import '../utils/categorie_style.dart';
import 'first_aid_detail_screen.dart';

/// Liste des fiches de premiers secours (malaise, brûlure, accident...).
class FirstAidListScreen extends StatelessWidget {
  const FirstAidListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fiches = FirstAidData.all;

    return Scaffold(
      appBar: AppBar(title: const Text('Premiers secours')),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: fiches.length,
        itemBuilder: (context, index) {
          final fiche = fiches[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.red.withOpacity(0.1),
                child: Icon(
                  CategorieStyle.iconePremiersSecours(fiche.icone),
                  color: Colors.red,
                ),
              ),
              title: Text(
                fiche.titre,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(fiche.symptome),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FirstAidDetailScreen(fiche: fiche),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
