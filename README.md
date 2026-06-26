# 🚨 Gabon Urgence

Application mobile cross-platform (Android / iOS) d'assistance en cas
d'urgence au Gabon, développée avec **Flutter**.

Projet réalisé dans le cadre du Projet Tutoré "Réalisation d'une application
mobile" — 2ème année IT.

## 🎯 Fonctionnalités

- **SOS rapide** : un bouton SOS qui appelle le numéro d'urgence général
  (112), géolocalise l'utilisateur et enregistre automatiquement l'appel
  dans un historique local.
- **Carte interactive** : affichage de la position GPS de l'utilisateur et
  des services d'urgence à proximité (OpenStreetMap via `flutter_map`,
  aucune clé API requise).
- **Annuaire des services d'urgence** : hôpitaux, cliniques, pharmacies,
  police et pompiers, triés par distance, avec coordonnées et horaires.
- **Fiches premiers secours** : gestes à faire / à éviter pour les
  situations courantes (malaise, brûlure, hémorragie, accident,
  étouffement, agression).
- **Historique des appels** : conserve localement la liste des appels
  d'urgence passés (service, heure, position GPS), avec lien vers
  Google Maps.
- **Contacts personnels** : ajout, appel et suppression de contacts
  d'urgence personnels (famille, amis, voisins).
- **Partage de position** : après un appel, un écran récapitulatif permet
  d'envoyer sa position par SMS ou de l'ouvrir dans Google Maps.

## 🛠️ Technologies utilisées

| Outil | Usage |
|---|---|
| Flutter & Dart | Framework principal |
| `geolocator` | Récupération de la position GPS |
| `flutter_map` + `latlong2` | Carte interactive (OpenStreetMap) |
| `shared_preferences` | Persistance locale (historique, contacts) |
| `url_launcher` | Déclenchement des appels et SMS |
| `intl` | Formatage des dates |

## 📂 Structure du projet

```
lib/
├── main.dart                  # Point d'entrée
├── models/                    # Classes de données
├── data/                      # Données simulées (services, premiers secours)
├── services/                  # Logique métier (géoloc, stockage, appels)
├── screens/                   # Écrans de l'application
└── widgets/                   # Composants réutilisables (carte, cartes de service...)
```

## 🚀 Installation et lancement

```bash
flutter pub get
flutter run
```

## 👥 Équipe

- Membre 1 — [à compléter]
- Membre 2 — [à compléter]
- Membre 3 — [à compléter]

## 📸 Captures d'écran

_À ajouter avant la soutenance._
