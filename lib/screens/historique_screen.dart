import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/emergency_log.dart';
import '../services/storage_service.dart';
import '../services/call_service.dart';

/// Affiche l'historique local des appels d'urgence passés depuis
/// l'application : service appelé, heure, et position GPS au moment
/// de l'appel (persisté avec shared_preferences).
class HistoriqueScreen extends StatefulWidget {
  const HistoriqueScreen({super.key});

  @override
  State<HistoriqueScreen> createState() => _HistoriqueScreenState();
}

class _HistoriqueScreenState extends State<HistoriqueScreen> {
  List<EmergencyLog> _historique = [];
  bool _chargement = true;

  @override
  void initState() {
    super.initState();
    _charger();
  }

  Future<void> _charger() async {
    final liste = await StorageService.getHistorique();
    setState(() {
      _historique = liste;
      _chargement = false;
    });
  }

  Future<void> _viderHistorique() async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Vider l\'historique ?'),
        content: const Text('Cette action est irréversible.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Vider', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirme == true) {
      await StorageService.viderHistorique();
      _charger();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historique des appels'),
        actions: [
          if (_historique.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Vider l\'historique',
              onPressed: _viderHistorique,
            ),
        ],
      ),
      body: _chargement
          ? const Center(child: CircularProgressIndicator())
          : _historique.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Aucun appel d\'urgence enregistré pour le moment.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: _historique.length,
                  itemBuilder: (context, index) {
                    final log = _historique[index];
                    final heure =
                        DateFormat('dd/MM/yyyy à HH:mm').format(log.dateHeure);

                    return Card(
                      margin:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      child: ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: Color(0x1AFF0000),
                          child: Icon(Icons.call_made, color: Colors.red),
                        ),
                        title: Text(log.serviceNom),
                        subtitle: Text(
                          '$heure${log.aUnePosition ? " • position enregistrée" : ""}',
                        ),
                        trailing: log.aUnePosition
                            ? IconButton(
                                icon: const Icon(Icons.map_outlined),
                                tooltip: 'Voir sur la carte',
                                onPressed: () =>
                                    CallService.ouvrirLien(log.lienGoogleMaps!),
                              )
                            : null,
                      ),
                    );
                  },
                ),
    );
  }
}
