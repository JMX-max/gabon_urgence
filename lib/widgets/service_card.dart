import 'package:flutter/material.dart';
import '../models/emergency_service.dart';
import '../utils/categorie_style.dart';

/// Carte d'affichage générique pour un service d'urgence dans une liste.
/// Réutilisée pour hôpitaux, pharmacies, police et pompiers afin
/// d'éviter de dupliquer le même code pour chaque catégorie.
class ServiceCard extends StatelessWidget {
  final EmergencyService service;
  final double? distanceKm;
  final VoidCallback onTap;

  const ServiceCard({
    super.key,
    required this.service,
    required this.onTap,
    this.distanceKm,
  });

  @override
  Widget build(BuildContext context) {
    final couleur = CategorieStyle.couleur(service.categorie);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: couleur.withOpacity(0.15),
          child: Icon(CategorieStyle.icone(service.categorie), color: couleur),
        ),
        title: Text(
          service.nom,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          distanceKm != null
              ? '${service.adresse} • ${distanceKm!} km'
              : service.adresse,
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
