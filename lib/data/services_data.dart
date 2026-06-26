import '../models/emergency_service.dart';

/// Données simulées localement (pas de backend requis pour ce projet).
/// Les coordonnées correspondent à des zones réelles de Libreville,
/// pour que la carte et les distances affichées soient crédibles.
class ServicesData {
  static List<EmergencyService> all = [
    // --- Hôpitaux ---
    EmergencyService(
      id: 'h1',
      nom: 'CHU de Libreville',
      categorie: 'hopital',
      adresse: 'Owendo, Libreville',
      telephone: '011732200',
      horaires: 'Ouvert 24h/24',
      description:
          'Centre Hospitalier Universitaire, principal hôpital public de référence de la capitale.',
      latitude: 0.3901,
      longitude: 9.4544,
    ),
    EmergencyService(
      id: 'h2',
      nom: 'Hôpital d\'Instruction des Armées Omar Bongo (HIAOBO)',
      categorie: 'hopital',
      adresse: 'Camp de Gaulle, Libreville',
      telephone: '011761000',
      horaires: 'Ouvert 24h/24',
      description: 'Hôpital militaire avec service d\'urgences ouvert au public.',
      latitude: 0.4162,
      longitude: 9.4499,
    ),
    EmergencyService(
      id: 'h3',
      nom: 'Hôpital Pédiatrique d\'Owendo',
      categorie: 'hopital',
      adresse: 'Owendo, Libreville',
      telephone: '011700100',
      horaires: 'Ouvert 24h/24',
      description: 'Hôpital spécialisé dans la prise en charge des enfants.',
      latitude: 0.2967,
      longitude: 9.4983,
    ),

    // --- Cliniques ---
    EmergencyService(
      id: 'c1',
      nom: 'Clinique El Rapha',
      categorie: 'clinique',
      adresse: 'Glass, Libreville',
      telephone: '011736363',
      horaires: '07h00 - 22h00',
      description: 'Clinique privée pluridisciplinaire avec service d\'urgence.',
      latitude: 0.3958,
      longitude: 9.4421,
    ),
    EmergencyService(
      id: 'c2',
      nom: 'Clinique Sainte-Marie',
      categorie: 'clinique',
      adresse: 'Nombakélé, Libreville',
      telephone: '011723456',
      horaires: 'Ouvert 24h/24',
      description: 'Clinique privée avec maternité et service de garde.',
      latitude: 0.3845,
      longitude: 9.4502,
    ),

    // --- Pharmacies ---
    EmergencyService(
      id: 'p1',
      nom: 'Pharmacie de la Gare',
      categorie: 'pharmacie',
      adresse: 'Gare Routière, Libreville',
      telephone: '011742020',
      horaires: '08h00 - 21h00',
      description: 'Pharmacie de garde certains soirs, vérifier le planning affiché.',
      latitude: 0.3927,
      longitude: 9.4477,
    ),
    EmergencyService(
      id: 'p2',
      nom: 'Pharmacie du Carrefour SOGATOL',
      categorie: 'pharmacie',
      adresse: 'Carrefour SOGATOL, Libreville',
      telephone: '011728745',
      horaires: '08h00 - 20h00',
      description: 'Pharmacie de quartier bien achalandée.',
      latitude: 0.3789,
      longitude: 9.4561,
    ),
    EmergencyService(
      id: 'p3',
      nom: 'Pharmacie Awendjé',
      categorie: 'pharmacie',
      adresse: 'Awendjé, Libreville',
      telephone: '011755512',
      horaires: 'Ouvert 24h/24 (garde)',
      description: 'Pharmacie de garde de nuit dans le quartier Awendjé.',
      latitude: 0.4071,
      longitude: 9.4398,
    ),

    // --- Police ---
    EmergencyService(
      id: 'po1',
      nom: 'Commissariat Central de Libreville',
      categorie: 'police',
      adresse: 'Centre-ville, Libreville',
      telephone: '011720037',
      horaires: 'Ouvert 24h/24',
      description: 'Préfecture de police, commissariat central.',
      latitude: 0.3924,
      longitude: 9.4536,
    ),
    EmergencyService(
      id: 'po2',
      nom: 'Commissariat de Belle Vue',
      categorie: 'police',
      adresse: 'Hôtel Anzal, Libreville',
      telephone: '011761880',
      horaires: 'Ouvert 24h/24',
      description: 'Commissariat de quartier proche de Belle Vue.',
      latitude: 0.3811,
      longitude: 9.4615,
    ),

    // --- Pompiers ---
    EmergencyService(
      id: 'pm1',
      nom: 'Sapeurs-Pompiers Libreville 1',
      categorie: 'pompier',
      adresse: 'Glass, Libreville',
      telephone: '18',
      horaires: 'Ouvert 24h/24',
      description: 'Caserne principale des sapeurs-pompiers de Libreville.',
      latitude: 0.3902,
      longitude: 9.4467,
    ),
    EmergencyService(
      id: 'pm2',
      nom: 'Sapeurs-Pompiers Libreville 2',
      categorie: 'pompier',
      adresse: 'Akanda, Libreville',
      telephone: '18',
      horaires: 'Ouvert 24h/24',
      description: 'Caserne secondaire desservant le nord de la ville.',
      latitude: 0.4523,
      longitude: 9.4289,
    ),
  ];

  static List<EmergencyService> parCategorie(String categorie) {
    return all.where((s) => s.categorie == categorie).toList();
  }

  static EmergencyService? parId(String id) {
    try {
      return all.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }
}
