import 'package:flutter/material.dart';

/// Centralise l'apparence (couleur + icône) associée à chaque catégorie
/// de service d'urgence. Évite de dupliquer ces correspondances dans
/// chaque écran qui affiche un service.
class CategorieStyle {
  static IconData icone(String categorie) {
    switch (categorie) {
      case 'hopital':
        return Icons.local_hospital;
      case 'clinique':
        return Icons.medical_services;
      case 'pharmacie':
        return Icons.local_pharmacy;
      case 'police':
        return Icons.local_police;
      case 'pompier':
        return Icons.fire_truck;
      default:
        return Icons.help_outline;
    }
  }

  static Color couleur(String categorie) {
    switch (categorie) {
      case 'hopital':
        return Colors.red;
      case 'clinique':
        return Colors.pink;
      case 'pharmacie':
        return Colors.green;
      case 'police':
        return Colors.blue;
      case 'pompier':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  static String nomAffichage(String categorie) {
    switch (categorie) {
      case 'hopital':
        return 'Hôpitaux';
      case 'clinique':
        return 'Cliniques';
      case 'pharmacie':
        return 'Pharmacies';
      case 'police':
        return 'Police';
      case 'pompier':
        return 'Pompiers';
      default:
        return 'Services';
    }
  }

  static IconData iconePremiersSecours(String icone) {
    switch (icone) {
      case 'malaise':
        return Icons.sick;
      case 'brulure':
        return Icons.local_fire_department;
      case 'hemorragie':
        return Icons.bloodtype;
      case 'accident':
        return Icons.car_crash;
      case 'etouffement':
        return Icons.air;
      case 'securite':
        return Icons.shield;
      default:
        return Icons.medical_information;
    }
  }
}
