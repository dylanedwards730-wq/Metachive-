# METACHIVE PRO — kit de démarrage Flutter

Ce dossier contient le code source de départ de METACHIVE PRO, conçu pour Android vers Android avec Nearby Connections.

## Création du projet Flutter

Dans un terminal :

```bash
flutter create metachive
cd metachive
```

Copie le contenu de ce dossier dans le projet créé (remplace `lib/`, `pubspec.yaml` et ajoute `assets/`).

Puis :

```bash
flutter pub get
dart run flutter_launcher_icons
flutter analyze
flutter run
```

Pour générer l'APK :

```bash
flutter build apk --release
```

APK attendu : `build/app/outputs/flutter-apk/app-release.apk`

## Permissions Android

Ajoute les permissions du fichier `android_permissions.xml` dans `android/app/src/main/AndroidManifest.xml`, juste sous la balise `<manifest>` et avant `<application>`.

Vérifie aussi que `minSdk` est compatible avec les dépendances et utilise le compileSdk récent recommandé par ta version de Flutter/Android Gradle Plugin.

## Important : premier test

- Installe l'application sur deux vrais téléphones Android.
- Active Bluetooth et les services de localisation si Android ou le téléphone le demande.
- Internet n'est pas requis pour le transfert local.
- Le destinataire doit accepter la connexion sur son téléphone.
- Teste d'abord avec un petit fichier.

Le code est un kit source de départ : il n'a pas été compilé sur tes appareils. Les versions Android, les permissions constructeur et les versions Gradle peuvent nécessiter des ajustements. La fonction de réception enregistre les fichiers dans le dossier privé de l'application `METACHIVE/Received`; ZIP et fichiers extraits sont dans `METACHIVE` dans le stockage privé de l'application.
