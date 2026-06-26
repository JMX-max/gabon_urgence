import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

/// Widget carte réutilisable basé sur flutter_map (OpenStreetMap).
/// Affiche la position de l'utilisateur (marqueur bleu) et,
/// optionnellement, une liste d'autres marqueurs (services d'urgence).
///
/// On utilise flutter_map + OpenStreetMap plutôt que google_maps_flutter
/// car ce dernier nécessite une clé API Google (et une carte bancaire),
/// ce qui n'est pas pratique pour un projet étudiant.
class CarteWidget extends StatelessWidget {
  final double? latitudeUtilisateur;
  final double? longitudeUtilisateur;
  final List<MarqueurCarte> autresMarqueurs;
  final double zoom;

  const CarteWidget({
    super.key,
    this.latitudeUtilisateur,
    this.longitudeUtilisateur,
    this.autresMarqueurs = const [],
    this.zoom = 14,
  });

  @override
  Widget build(BuildContext context) {
    final aPosition = latitudeUtilisateur != null && longitudeUtilisateur != null;

    // Centre par défaut : Libreville, si on n'a pas encore la position GPS.
    final centre = aPosition
        ? LatLng(latitudeUtilisateur!, longitudeUtilisateur!)
        : LatLng(0.3924, 9.4536);

    final marqueurs = <Marker>[
      if (aPosition)
        Marker(
          point: centre,
          width: 50,
          height: 50,
          child: const _MarqueurUtilisateur(),
        ),
      ...autresMarqueurs.map(
        (m) => Marker(
          point: LatLng(m.latitude, m.longitude),
          width: 44,
          height: 44,
          child: GestureDetector(
            onTap: m.onTap,
            child: Icon(m.icone, color: m.couleur, size: 36),
          ),
        ),
      ),
    ];

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: FlutterMap(
        options: MapOptions(
          initialCenter: centre,
          initialZoom: zoom,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.gabon.urgence',
          ),
          MarkerLayer(markers: marqueurs),
        ],
      ),
    );
  }
}

class MarqueurCarte {
  final double latitude;
  final double longitude;
  final IconData icone;
  final Color couleur;
  final VoidCallback? onTap;

  MarqueurCarte({
    required this.latitude,
    required this.longitude,
    required this.icone,
    required this.couleur,
    this.onTap,
  });
}

class _MarqueurUtilisateur extends StatelessWidget {
  const _MarqueurUtilisateur();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.blue.withOpacity(0.25),
      ),
      child: const Center(
        child: Icon(Icons.my_location, color: Colors.blue, size: 28),
      ),
    );
  }
}
