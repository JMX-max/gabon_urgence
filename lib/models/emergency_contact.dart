/// Représente un contact personnel (parent, ami, voisin...) que
/// l'utilisateur peut appeler rapidement en cas d'urgence.
class EmergencyContact {
  final String id;
  final String nom;
  final String telephone;
  final String relation;

  EmergencyContact({
    required this.id,
    required this.nom,
    required this.telephone,
    required this.relation,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'nom': nom,
        'telephone': telephone,
        'relation': relation,
      };

  factory EmergencyContact.fromJson(Map<String, dynamic> json) =>
      EmergencyContact(
        id: json['id'],
        nom: json['nom'],
        telephone: json['telephone'],
        relation: json['relation'],
      );
}
