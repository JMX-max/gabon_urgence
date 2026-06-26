/// Représente un appel d'urgence enregistré localement : quel service,
/// à quelle heure, et à quelle position GPS l'utilisateur se trouvait.
/// C'est ce modèle qui permet de "garder une trace" de chaque urgence
/// et de retrouver les infos à donner aux secours après l'appel.
class EmergencyLog {
  final String id;
  final String serviceNom;
  final String serviceTelephone;
  final DateTime dateHeure;
  final double? latitude;
  final double? longitude;

  EmergencyLog({
    required this.id,
    required this.serviceNom,
    required this.serviceTelephone,
    required this.dateHeure,
    this.latitude,
    this.longitude,
  });

  bool get aUnePosition => latitude != null && longitude != null;

  /// Lien Google Maps généré à partir de la position enregistrée.
  /// Ce lien peut être copié ou envoyé par SMS aux secours.
  String? get lienGoogleMaps {
    if (!aUnePosition) return null;
    return 'https://maps.google.com/?q=$latitude,$longitude';
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'serviceNom': serviceNom,
        'serviceTelephone': serviceTelephone,
        'dateHeure': dateHeure.toIso8601String(),
        'latitude': latitude,
        'longitude': longitude,
      };

  factory EmergencyLog.fromJson(Map<String, dynamic> json) => EmergencyLog(
        id: json['id'],
        serviceNom: json['serviceNom'],
        serviceTelephone: json['serviceTelephone'],
        dateHeure: DateTime.parse(json['dateHeure']),
        latitude: json['latitude'],
        longitude: json['longitude'],
      );
}
