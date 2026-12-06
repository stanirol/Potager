# Potager — MVP mobile

Application Flutter en français pour suivre un potager bio : cultures, calendrier saisonnier, conseils de prévention, journal, alertes météo de démonstration et préférences.

## Hypothèses et choix techniques

- Dart 3, Flutter, Material 3, Provider pour l’état et SharedPreferences pour le stockage JSON local.
- Une installation commence par un profil et un premier jardin avec commune choisie dans un catalogue fictif de démonstration de communes réelles. Pas de demande GPS.
- Les dates du calendrier, tâches et alertes sont toujours indicatives ; elles ne remplacent pas l’observation du jardin ni les conseils locaux.
- Le catalogue comprend plus de 25 plantes. Les suggestions de conseils sont générales, privilégient la prévention et ne proposent pas de produits de synthèse.
- Aucune clé secrète, API météo réelle, compte serveur, diagnostic photo ou communauté n’est inclus.

## Écrans et parcours

1. **Bienvenue** : prénom facultatif, nom du jardin et commune (recherche par nom/code postal). La localisation est expliquée et facultative.
2. **Mon jardin** : alertes (au plus deux affichées), cultures, prochaines tâches ; ajout d’une culture depuis le catalogue.
3. **Calendrier** : périodes de semis, plantations, entretien et récolte, filtres mois/catégorie et ajout au jardin.
4. **Conseils** : thèmes, niveau d’approche, badge de vérification spécialiste lorsque nécessaire.
5. **Journal** : plantation, tâche, observation, récolte, date et photo facultative.
6. **Profil** : jardins, interrupteurs d’alertes/rappels, confidentialité, export JSON et suppression avec confirmation.

## Modèle de données

- `UserSettings` contient préférences et consentements.
- Un utilisateur peut posséder plusieurs `Garden`; chaque jardin référence une `Commune`.
- `Garden` possède des `GardenCrop`, `GardenTask` et `JournalEntry`.
- Les `Plant` du catalogue ont plusieurs fenêtres `PlantPeriod`; les `Advice` portent thème, niveau, confiance et éventuel contrôle spécialiste.
- `WeatherSnapshot` contient les jours prévus, la source, la date de mise à jour et l’indicateur de démonstration ; `WeatherAlert` groupe les plantes par type et jour.
- Stockage local : JSON SharedPreferences. Le schéma SQL propose les relations côté futur backend ; les tables ont des contraintes de suppression en cascade et les alertes sont uniques par jardin/type/date.

## Simulé et à connecter

- **Météo** : `DemoWeatherProvider`, déterministe par code postal et explicitement étiqueté « Données de démonstration » ; aucune donnée réelle.
- **Géocodage** : `DemoLocationRepository` interroge un petit catalogue embarqué. Remplacer par l’API Adresse de data.gouv.fr.
- **Authentification, API et synchronisation** : contrats de base dans `backend/openapi.yaml`, non implémentés.
- **Notifications push/locales** : moteur de planification pur dans `ReminderPlanner`; intégration native requise.
- **GPS** : non activé. Si ajouté, demander le consentement au moment utile.
- **Photos** : choix facultatif dans la galerie et URI locale ; déclarer les permissions nécessaires et compléter la gestion de cycle de vie avant diffusion.

## Lancer le projet

Si les dossiers de plateformes ne sont pas présents, depuis le dossier racine du projet :

```sh
flutter create .
flutter pub get
flutter run
flutter test
```

Pour générer Android/iOS, installez Flutter 3.x récent et les toolchains correspondantes. Le code Dart a été reformaté avec Dart 3.14.2. Flutter n’était pas installé dans l’environnement de préparation : `flutter pub get`, `flutter analyze` et `flutter test` n’y ont pas été exécutés. Le workflow GitHub Actions fourni génère le squelette Android puis compile un APK debug.

## Permissions à déclarer avant publication

Les permissions exactes varient avec les plugins/versions ciblés. N’ajouter que celles des fonctionnalités activées et expliquer l’usage en français.

- **Android** : `POST_NOTIFICATIONS` pour les rappels locaux (Android 13+), `ACCESS_COARSE_LOCATION` seulement si le GPS est ensuite activé, permissions de caméra si la capture est proposée. Le flux actuel utilise le sélecteur galerie.
- **iOS** (`Info.plist`) : `NSLocationWhenInUseUsageDescription` : « Votre position permet d’adapter les repères saisonniers à votre jardin. » ; `NSPhotoLibraryUsageDescription` : « Choisissez une photo pour illustrer une note de votre carnet de jardin. » ; `NSCameraUsageDescription` : « Prenez une photo pour illustrer une note de votre carnet de jardin. »

## Prochaines étapes

1. API d’authentification sécurisée et synchronisation multi-appareils.
2. Géocodage, météo fiable, horodatage/cache et provenance des données.
3. Notifications locales configurables et gestion des autorisations.
4. Tests d’accessibilité, sauvegarde, migrations de schéma et essais sur appareils.
5. Diagnostic photo et communauté envisageables en v2, avec garde-fous et modération ; ils ne font pas partie de ce MVP.
