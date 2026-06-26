import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/location_service.dart';
import '../services/storage_service.dart';
import '../services/call_service.dart';
import '../models/emergency_log.dart';
import '../widgets/carte_widget.dart';
import '../widgets/bouton_sos.dart';
import 'recap_urgence_screen.dart';

/// Écran principal d'urgence : affiche la carte avec la position de
/// l'utilisateur et propose un bouton SOS qui appelle le numéro
/// d'urgence général, enregistre l'appel dans l'historique local
/// (service + heure + position GPS), puis ouvre l'écran récapitulatif
/// à donner aux secours.
class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> {
  Position? _position;
  bool _chargementPosition = true;
  bool _erreurPosition = false;

  static const String _numeroUrgenceGeneral = '112';

  @override
  void initState() {
    super.initState();
    _chargerPosition();
  }

  Future<void> _chargerPosition() async {
    setState(() {
      _chargementPosition = true;
      _erreurPosition = false;
    });

    final position = await LocationService.getCurrentPosition();

    setState(() {
      _position = position;
      _chargementPosition = false;
      _erreurPosition = position == null;
    });
  }

  Future<void> _declencherSos() async {
    // 1. Enregistrer l'appel dans l'historique local avant de composer,
    //    pour être certain que la trace existe même si l'utilisateur
    //    quitte l'app juste après l'appel.
    final log = EmergencyLog(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      serviceNom: 'Numéro d\'urgence général',
      serviceTelephone: _numeroUrgenceGeneral,
      dateHeure: DateTime.now(),
      latitude: _position?.latitude,
      longitude: _position?.longitude,
    );
    await StorageService.ajouterAuHistorique(log);

    // 2. Lancer l'appel téléphonique natif.
    await CallService.appeler(_numeroUrgenceGeneral);

    // 3. Ouvrir l'écran récapitulatif "Infos à donner aux secours".
    if (mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => RecapUrgenceScreen(log: log)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Urgence'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualiser ma position',
            onPressed: _chargerPosition,
          ),
        ],
      ),
      body: Column(
        children: [
          // --- Carte ---
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              height: 260,
              width: double.infinity,
              child: _chargementPosition
                  ? const Center(child: CircularProgressIndicator())
                  : CarteWidget(
                      latitudeUtilisateur: _position?.latitude,
                      longitudeUtilisateur: _position?.longitude,
                    ),
            ),
          ),

          if (_erreurPosition)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning_amber, color: Colors.orange),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Position GPS indisponible. Activez la localisation '
                        'pour partager votre position aux secours.',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          const SizedBox(height: 24),

          // --- Bouton SOS ---
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BoutonSos(onPressed: _declencherSos),
                const SizedBox(height: 16),
                Text(
                  'Appelle le $_numeroUrgenceGeneral',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                const Text(
                  'Ta position sera enregistrée automatiquement',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
