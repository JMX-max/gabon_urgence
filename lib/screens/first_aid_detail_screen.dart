import 'package:flutter/material.dart';
import '../models/first_aid_tip.dart';
import '../services/call_service.dart';

/// Détail d'une fiche de premiers secours : gestes à faire, gestes à
/// éviter, et bouton d'appel direct du numéro d'urgence adapté.
class FirstAidDetailScreen extends StatelessWidget {
  final FirstAidTip fiche;

  const FirstAidDetailScreen({super.key, required this.fiche});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(fiche.titre)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            fiche.symptome,
            style: const TextStyle(
              fontSize: 15,
              fontStyle: FontStyle.italic,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 24),

          _SectionGestes(
            titre: 'Gestes à faire',
            couleur: Colors.green,
            icone: Icons.check_circle,
            gestes: fiche.gestesAFaire,
          ),

          const SizedBox(height: 20),

          _SectionGestes(
            titre: 'Gestes à éviter',
            couleur: Colors.red,
            icone: Icons.cancel,
            gestes: fiche.gestesAEviter,
          ),

          const SizedBox(height: 32),

          ElevatedButton.icon(
            onPressed: () => CallService.appeler(fiche.numeroAAppeler),
            icon: const Icon(Icons.call),
            label: Text('Appeler le ${fiche.numeroAAppeler}'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionGestes extends StatelessWidget {
  final String titre;
  final Color couleur;
  final IconData icone;
  final List<String> gestes;

  const _SectionGestes({
    required this.titre,
    required this.couleur,
    required this.icone,
    required this.gestes,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titre,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: couleur,
          ),
        ),
        const SizedBox(height: 8),
        ...gestes.map(
          (geste) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icone, color: couleur, size: 18),
                const SizedBox(width: 10),
                Expanded(child: Text(geste)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
