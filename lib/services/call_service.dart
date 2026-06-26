import 'package:url_launcher/url_launcher.dart';

/// Centralise le déclenchement d'un appel téléphonique natif et la
/// génération de liens de partage (Google Maps, SMS).
class CallService {
  /// Ouvre l'application téléphone avec le numéro pré-rempli.
  static Future<bool> appeler(String numero) async {
    final uri = Uri(scheme: 'tel', path: numero);
    if (await canLaunchUrl(uri)) {
      return await launchUrl(uri);
    }
    return false;
  }

  /// Ouvre l'application SMS avec un message pré-rempli contenant
  /// la position de l'utilisateur (utilisé pour "Partager ma position").
  static Future<bool> envoyerSms(String numero, String message) async {
    final uri = Uri(
      scheme: 'sms',
      path: numero,
      queryParameters: {'body': message},
    );
    if (await canLaunchUrl(uri)) {
      return await launchUrl(uri);
    }
    return false;
  }

  /// Ouvre un lien (ex: lien Google Maps) dans le navigateur ou
  /// l'application Maps installée.
  static Future<bool> ouvrirLien(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
    return false;
  }
}
