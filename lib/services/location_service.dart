import 'package:geolocator/geolocator.dart';

/// Centralise tout ce qui touche au GPS : permissions, position actuelle,
/// calcul de distance. Toute la complexité du package geolocator est
/// cachée ici, le reste de l'app appelle juste des méthodes simples.
class LocationService {
  /// Vérifie les permissions et renvoie la position actuelle de
  /// l'utilisateur, ou null si la localisation n'est pas disponible
  /// (GPS désactivé, permission refusée...).
  static Future<Position?> getCurrentPosition() async {
    try {
      final serviceActive = await Geolocator.isLocationServiceEnabled();
      if (!serviceActive) {
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return null;
      }

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      return null;
    }
  }

  /// Distance en kilomètres entre la position de l'utilisateur et un
  /// service d'urgence, arrondie à 1 décimale.
  static double distanceEnKm(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    final distanceMetres = Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
    return double.parse((distanceMetres / 1000).toStringAsFixed(1));
  }
}
