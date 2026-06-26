import 'package:flutter/material.dart';
import '../models/emergency_service.dart';
import '../models/emergency_log.dart';
import '../services/location_service.dart';
import '../services/storage_service.dart';
import '../services/call_service.dart';
import '../utils/categorie_style.dart';
import '../widgets/carte_widget.dart';
import 'recap_urgence_screen.dart';

/// Écran détail générique pour un service d'urgence quelconque
/// (hôpital, pharmacie, police, pompier). Affiche ses informations,
/// une mini-carte de localisation, et permet d'appeler directement —
/// l'appel est alors enregistré dans l'historique avec la position GPS
/// de l'utilisateur au moment de l'appel.
class ServiceDetailScreen extends StatelessWidget {
  final EmergencyService service;

  const ServiceDetailScreen({super.key, required this.service});

  Future<void> _appelerEtEnregistrer(BuildContext context) async {
    final position = await LocationService.getCurrentPosition();

    final log = EmergencyLog(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      serviceNom: service.nom,
      serviceTelephone: service.telephone,
      dateHeure: DateTime.now(),
      latitude: position?.latitude,
      longitude: position?.longitude,
    );
    await StorageService.ajouterAuHistorique(log);
    await CallService.appeler(service.telephone);

    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => RecapUrgenceScreen(log: log)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final couleur = CategorieStyle.couleur(service.categorie);

    return Scaffold(
      appBar: AppBar(title: Text(service.nom)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: couleur.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: couleur,
                  radius: 28,
                  child: Icon(
                    CategorieStyle.icone(service.categorie),
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service.nom,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(CategorieStyle.nomAffichage(service.categorie)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            height: 200,
            child: CarteWidget(
              autresMarqueurs: [
                MarqueurCarte(
                  latitude: service.latitude,
                  longitude: service.longitude,
                  icone: CategorieStyle.icone(service.categorie),
                  couleur: couleur,
                ),
              ],
              latitudeUtilisateur: service.latitude,
              longitudeUtilisateur: service.longitude,
              zoom: 15,
            ),
          ),

          const SizedBox(height: 20),

          _LigneDetail(icone: Icons.location_on, texte: service.adresse),
          _LigneDetail(icone: Icons.access_time, texte: service.horaires),
          _LigneDetail(icone: Icons.phone, texte: service.telephone),
          const SizedBox(height: 12),
          Text(
            service.description,
            style: const TextStyle(color: Colors.black87, height: 1.4),
          ),

          const SizedBox(height: 28),

          ElevatedButton.icon(
            onPressed: () => _appelerEtEnregistrer(context),
            icon: const Icon(Icons.call),
            label: const Text('Appeler maintenant'),
            style: ElevatedButton.styleFrom(
              backgroundColor: couleur,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class _LigneDetail extends StatelessWidget {
  final IconData icone;
  final String texte;

  const _LigneDetail({required this.icone, required this.texte});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icone, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Expanded(child: Text(texte)),
        ],
      ),
    );
  }
}
