import 'package:flutter/material.dart';
import '../utils/categorie_style.dart';
import 'service_list_screen.dart';

/// Page d'accueil de l'onglet "Services" : grille de raccourcis vers
/// chaque catégorie de service d'urgence (hôpitaux, pharmacies, police,
/// pompiers, cliniques).
class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  static const _categories = ['hopital', 'clinique', 'pharmacie', 'police', 'pompier'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gabon Urgence')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Trouver un service à proximité',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1.1,
                ),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final categorie = _categories[index];
                  final couleur = CategorieStyle.couleur(categorie);

                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ServiceListScreen(categorie: categorie),
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: couleur.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: couleur.withOpacity(0.3)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            CategorieStyle.icone(categorie),
                            size: 40,
                            color: couleur,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            CategorieStyle.nomAffichage(categorie),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
