# 📋 INSTRUCTIONS POUR FINALISER LE PROJET

Ce fichier explique tout ce qu'il faut faire MANUELLEMENT après avoir
récupéré le code (le code seul ne suffit pas, Android et iOS ont besoin
de permissions explicites pour utiliser le GPS).

---

## ÉTAPE 1 — Remplacer le dossier lib/

1. Dans ton projet Flutter existant (`mon_projet/`), supprime tout le
   contenu du dossier `lib/`.
2. Copie-colle tout le contenu du dossier `lib/` de ce zip à la place.
3. Remplace aussi ton `pubspec.yaml` par celui fourni (ou copie les
   lignes de `dependencies:` dans le tien si tu as déjà des choses dedans).

## ÉTAPE 2 — Installer les nouvelles dépendances

Dans le terminal, à la racine de ton projet :

```bash
flutter pub get
```

Si une erreur de version apparaît (ex: conflit avec un package déjà
présent), dis-moi le message d'erreur exact, je l'ajusterai.

## ÉTAPE 3 — Ajouter les permissions Android (OBLIGATOIRE)

Ouvre le fichier `android/app/src/main/AndroidManifest.xml`.

Ajoute ces lignes **À L'INTÉRIEUR de la balise `<manifest>`, juste AVANT
la balise `<application>`** :

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.CALL_PHONE"/>
```

⚠️ Sans ces lignes, l'application plantera ou refusera silencieusement
d'accéder au GPS.

Exemple de structure finale (à adapter, ne pas tout remplacer) :

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.CALL_PHONE"/>

    <application
        android:label="gabon_urgence"
        ...>
        ...
    </application>
</manifest>
```

## ÉTAPE 4 — Ajouter les permissions iOS (si vous testez sur iPhone/simulateur iOS)

Ouvre le fichier `ios/Runner/Info.plist`.

Ajoute ces lignes **À L'INTÉRIEUR de la balise `<dict>` principale**,
n'importe où avant la balise `</dict>` finale :

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Gabon Urgence a besoin de votre position pour vous localiser auprès des secours.</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>Gabon Urgence a besoin de votre position pour vous localiser auprès des secours.</string>
```

Si vous ne testez QUE sur Android ce soir, cette étape peut attendre,
mais il faudra la faire avant la soutenance (l'app doit tourner sur les
deux plateformes).

## ÉTAPE 5 — Tester

```bash
flutter clean
flutter pub get
flutter run
```

Sélectionne ton émulateur Android quand la liste apparaît.

### Comment simuler une position GPS sur l'émulateur Android

L'émulateur n'a pas de vrai GPS. Pour tester la géolocalisation :

1. Avec l'émulateur lancé, ouvre les **trois points (...)** dans la
   barre d'outils de l'émulateur (Extended Controls).
2. Va dans **Location**.
3. Entre une latitude/longitude (par exemple `0.3924` / `9.4536` pour
   Libreville) et clique sur **Send**.
4. Reviens dans l'app et appuie sur le bouton de rafraîchissement (icône
   🔄 en haut à droite de l'écran SOS).

Si tu testes sur un vrai téléphone, le GPS réel fonctionnera directement
(autorise la permission quand elle est demandée).

## ÉTAPE 6 — Problèmes fréquents

| Problème | Solution |
|---|---|
| `flutter pub get` échoue avec un conflit de version | Copie-moi le message d'erreur exact |
| La carte reste grise/blanche | Vérifie que l'émulateur a accès à Internet (tuiles OpenStreetMap chargées en ligne) |
| "Position GPS indisponible" reste affiché | Vérifie permission ACCESS_FINE_LOCATION + active la localisation sur l'émulateur (étape 5) |
| L'appel ne se déclenche pas sur l'émulateur | Normal : l'émulateur Android n'a pas d'app téléphone par défaut sur certaines images système. Teste sur un vrai téléphone si possible, ou vérifie que l'image système installée inclut Google Play (Pixel + Play Store, pas juste Pixel "AOSP") |
| Erreur Gradle au build | Vérifie `java -version` (Java 11 ou 17 requis, voir guide de cours page 11) |

## ÉTAPE 7 — Avant de committer sur GitHub

- [ ] Ajoute un `.gitignore` standard Flutter (normalement déjà créé par
      `flutter create`, vérifie qu'il existe à la racine)
- [ ] Vérifie que les 3 membres du groupe ont accès au dépôt
- [ ] Complète la section "Équipe" du README.md avec vos vrais noms
- [ ] Prenez des captures d'écran de l'app et ajoutez-les au README
      (critère noté sur la grille)
