import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../data/services_data.dart';
import '../services/location_service.dart';
import '../utils/categorie_style.dart';
import '../widgets/service_card.dart';
import 'service_detail_screen.dart';

/// Écran générique affichant la liste des services d'urgence d'UNE
/// catégorie (hôpitaux, pharmacies, police ou pompiers). Un seul écran
/// paramétré par `categorie` remplace 4 écrans presque identiques :
/// ça réduit la duplication de code et facilite la maintenance.
class ServiceListScreen extends StatefulWidget {
  final String categorie;

  const ServiceListScreen({super.key, required this.categorie});

  @override
  State<ServiceListScreen> createState() => _ServiceListScreenState();
}

class _ServiceListScreenState extends State<ServiceListScreen> {
  Position? _position;

  @override
  void initState() {
    super.initState();
    _chargerPosition();
  }

  Future<void> _chargerPosition() async {
    final position = await LocationService.getCurrentPosition();
    if (mounted) setState(() => _position = position);
  }

  @override
  Widget build(BuildContext context) {
    final services = ServicesData.parCategorie(widget.categorie);
    final couleur = CategorieStyle.couleur(widget.categorie);

    // Tri par distance si on a la position de l'utilisateur, pour que
    // les services les plus proches apparaissent en premier.
    final servicesTries = [...services];
    if (_position != null) {
      servicesTries.sort((a, b) {
        final distA = LocationService.distanceEnKm(
          _position!.latitude,
          _position!.longitude,
          a.latitude,
          a.longitude,
        );
        final distB = LocationService.distanceEnKm(
          _position!.latitude,
          _position!.longitude,
          b.latitude,
          b.longitude,
        );
        return distA.compareTo(distB);
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(CategorieStyle.nomAffichage(widget.categorie)),
        backgroundColor: couleur.withOpacity(0.1),
      ),
      body: servicesTries.isEmpty
          ? const Center(child: Text('Aucun service disponible.'))
          : ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 16),
              itemCount: servicesTries.length,
              itemBuilder: (context, index) {
                final service = servicesTries[index];
                final distance = _position != null
                    ? LocationService.distanceEnKm(
                        _position!.latitude,
                        _position!.longitude,
                        service.latitude,
                        service.longitude,
                      )
                    : null;

                return ServiceCard(
                  service: service,
                  distanceKm: distance,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ServiceDetailScreen(service: service),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
