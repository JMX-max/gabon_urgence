/// Représente un service d'urgence (hôpital, pharmacie, police, pompiers...).
/// La latitude/longitude permettent de l'afficher sur la carte et de
/// calculer la distance par rapport à l'utilisateur.
class EmergencyService {
  final String id;
  final String nom;
  final String categorie; // 'hopital', 'clinique', 'pharmacie', 'police', 'pompier'
  final String adresse;
  final String telephone;
  final String horaires;
  final String description;
  final double latitude;
  final double longitude;

  EmergencyService({
    required this.id,
    required this.nom,
    required this.categorie,
    required this.adresse,
    required this.telephone,
    required this.horaires,
    required this.description,
    required this.latitude,
    required this.longitude,
  });
}
