import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/emergency_log.dart';
import '../models/emergency_contact.dart';

/// Gère toute la persistance locale de l'application avec
/// shared_preferences : l'historique des appels d'urgence et la liste
/// des contacts personnels. Tout est stocké en JSON sous forme de texte.
class StorageService {
  static const _cleHistorique = 'historique_appels';
  static const _cleContacts = 'contacts_personnels';

  // ---------- Historique des appels ----------

  static Future<List<EmergencyLog>> getHistorique() async {
    final prefs = await SharedPreferences.getInstance();
    final liste = prefs.getStringList(_cleHistorique) ?? [];
    return liste
        .map((e) => EmergencyLog.fromJson(jsonDecode(e)))
        .toList()
        .reversed
        .toList(); // les plus récents en premier
  }

  static Future<void> ajouterAuHistorique(EmergencyLog log) async {
    final prefs = await SharedPreferences.getInstance();
    final liste = prefs.getStringList(_cleHistorique) ?? [];
    liste.add(jsonEncode(log.toJson()));
    await prefs.setStringList(_cleHistorique, liste);
  }

  static Future<void> viderHistorique() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cleHistorique);
  }

  // ---------- Contacts personnels ----------

  static Future<List<EmergencyContact>> getContacts() async {
    final prefs = await SharedPreferences.getInstance();
    final liste = prefs.getStringList(_cleContacts) ?? [];
    return liste
        .map((e) => EmergencyContact.fromJson(jsonDecode(e)))
        .toList();
  }

  static Future<void> ajouterContact(EmergencyContact contact) async {
    final prefs = await SharedPreferences.getInstance();
    final liste = prefs.getStringList(_cleContacts) ?? [];
    liste.add(jsonEncode(contact.toJson()));
    await prefs.setStringList(_cleContacts, liste);
  }

  static Future<void> supprimerContact(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final liste = prefs.getStringList(_cleContacts) ?? [];
    final nouvelleListe = liste.where((e) {
      final json = jsonDecode(e);
      return json['id'] != id;
    }).toList();
    await prefs.setStringList(_cleContacts, nouvelleListe);
  }
}
