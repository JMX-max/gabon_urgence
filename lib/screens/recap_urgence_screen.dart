import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/emergency_log.dart';
import '../services/call_service.dart';

/// Écran affiché juste après un appel d'urgence. Récapitule les
/// informations utiles à donner aux secours (service appelé, heure,
/// position GPS) et permet de partager rapidement la position par SMS
/// ou via un lien Google Maps copiable.
class RecapUrgenceScreen extends StatelessWidget {
  final EmergencyLog log;

  const RecapUrgenceScreen({super.key, required this.log});

  @override
  Widget build(BuildContext context) {
    final formatHeure = DateFormat('dd/MM/yyyy à HH:mm').format(log.dateHeure);

    return Scaffold(
      appBar: AppBar(title: const Text('Infos à donner aux secours')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 56),
            const SizedBox(height: 12),
            const Text(
              'Appel enregistré',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            _LigneInfo(label: 'Service appelé', valeur: log.serviceNom),
            _LigneInfo(label: 'Numéro', valeur: log.serviceTelephone),
            _LigneInfo(label: 'Heure de l\'appel', valeur: formatHeure),
            _LigneInfo(
              label: 'Position GPS',
              valeur: log.aUnePosition
                  ? '${log.latitude!.toStringAsFixed(5)}, ${log.longitude!.toStringAsFixed(5)}'
                  : 'Non disponible',
            ),

            const SizedBox(height: 32),

            if (log.aUnePosition) ...[
              ElevatedButton.icon(
                onPressed: () {
                  final message =
                      'URGENCE - Ma position : ${log.lienGoogleMaps}';
                  CallService.envoyerSms('', message);
                },
                icon: const Icon(Icons.sms),
                label: const Text('Partager ma position par SMS'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => CallService.ouvrirLien(log.lienGoogleMaps!),
                icon: const Icon(Icons.map),
                label: const Text('Ouvrir ma position sur Google Maps'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ] else
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  'Décris oralement ton emplacement précis aux secours '
                  '(quartier, repères proches).',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              ),

            const Spacer(),

            TextButton(
              onPressed: () => Navigator.popUntil(
                context,
                (route) => route.isFirst,
              ),
              child: const Text('Retour à l\'accueil'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LigneInfo extends StatelessWidget {
  final String label;
  final String valeur;

  const _LigneInfo({required this.label, required this.valeur});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              valeur,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
