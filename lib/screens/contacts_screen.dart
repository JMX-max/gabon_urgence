import 'package:flutter/material.dart';
import '../models/emergency_contact.dart';
import '../services/storage_service.dart';
import '../services/call_service.dart';

/// Liste des contacts personnels d'urgence (famille, amis, voisins).
/// Permet d'ajouter, d'appeler et de supprimer un contact.
/// Persistance locale avec shared_preferences.
class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  List<EmergencyContact> _contacts = [];
  bool _chargement = true;

  @override
  void initState() {
    super.initState();
    _charger();
  }

  Future<void> _charger() async {
    final liste = await StorageService.getContacts();
    setState(() {
      _contacts = liste;
      _chargement = false;
    });
  }

  Future<void> _ouvrirFormulaireAjout() async {
    final nomController = TextEditingController();
    final telController = TextEditingController();
    final relationController = TextEditingController();

    final ajoute = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ajouter un contact'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nomController,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: telController,
              decoration: const InputDecoration(labelText: 'Téléphone'),
              keyboardType: TextInputType.phone,
            ),
            TextField(
              controller: relationController,
              decoration: const InputDecoration(
                labelText: 'Relation (ex: Père, Voisin...)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nomController.text.trim().isEmpty ||
                  telController.text.trim().isEmpty) {
                return;
              }
              Navigator.pop(context, true);
            },
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );

    if (ajoute == true) {
      final contact = EmergencyContact(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        nom: nomController.text.trim(),
        telephone: telController.text.trim(),
        relation: relationController.text.trim().isEmpty
            ? 'Contact'
            : relationController.text.trim(),
      );
      await StorageService.ajouterContact(contact);
      _charger();
    }
  }

  Future<void> _supprimer(String id) async {
    await StorageService.supprimerContact(id);
    _charger();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes contacts d\'urgence')),
      floatingActionButton: FloatingActionButton(
        onPressed: _ouvrirFormulaireAjout,
        child: const Icon(Icons.person_add),
      ),
      body: _chargement
          ? const Center(child: CircularProgressIndicator())
          : _contacts.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Aucun contact ajouté. Appuie sur + pour ajouter '
                      'un proche à contacter rapidement en cas d\'urgence.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: _contacts.length,
                  itemBuilder: (context, index) {
                    final contact = _contacts[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            contact.nom.isNotEmpty ? contact.nom[0] : '?',
                          ),
                        ),
                        title: Text(contact.nom),
                        subtitle: Text('${contact.relation} • ${contact.telephone}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.call, color: Colors.green),
                              onPressed: () =>
                                  CallService.appeler(contact.telephone),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline,
                                  color: Colors.red),
                              onPressed: () => _supprimer(contact.id),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
