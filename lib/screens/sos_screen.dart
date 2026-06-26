import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/location_service.dart';
import '../services/storage_service.dart';
import '../services/call_service.dart';
import '../models/emergency_log.dart';
import '../widgets/carte_widget.dart';
import '../widgets/bouton_sos.dart';
import 'recap_urgence_screen.dart';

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
    final log = EmergencyLog(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      serviceNom: 'Numéro d\'urgence général',
      serviceTelephone: _numeroUrgenceGeneral,
      dateHeure: DateTime.now(),
      latitude: _position?.latitude,
      longitude: _position?.longitude,
    );
    await StorageService.ajouterAuHistorique(log);
    await CallService.appeler(_numeroUrgenceGeneral);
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFCC0000),
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.local_hospital, color: Colors.white, size: 22),
            SizedBox(width: 8),
            Text(
              'GABON URGENCE',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: 'Actualiser ma position',
            onPressed: _chargerPosition,
          ),
        ],
      ),
      body: Column(
        children: [
          // --- Bandeau rouge en haut ---
          Container(
            width: double.infinity,
            color: const Color(0xFFCC0000),
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: const Text(
              '🚨  APPEL D\'URGENCE  •  112  🚨',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
                letterSpacing: 1.2,
              ),
            ),
          ),

          // --- Carte ---
          Padding(
            padding: const EdgeInsets.all(16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFCC0000), width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
                height: 220,
                width: double.infinity,
                child: _chargementPosition
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFCC0000),
                        ),
                      )
                    : CarteWidget(
                        latitudeUtilisateur: _position?.latitude,
                        longitudeUtilisateur: _position?.longitude,
                      ),
              ),
            ),
          ),

          // --- Erreur GPS ---
          if (_erreurPosition)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning_amber, color: Color(0xFFCC0000)),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Position GPS indisponible. Activez la localisation '
                        'pour partager votre position aux secours.',
                        style: TextStyle(fontSize: 13, color: Color(0xFFCC0000)),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          const SizedBox(height: 16),

          // --- Bouton SOS ---
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BoutonSos(onPressed: _declencherSos),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFCC0000),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Appelle le $_numeroUrgenceGeneral',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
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