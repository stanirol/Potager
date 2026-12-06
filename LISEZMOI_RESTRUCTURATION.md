# Potager — archive plate avec publication Web

Cette archive contient le projet Flutter sous forme **plate** : chaque fichier se trouve à la racine du ZIP, sans dossier imbriqué. Les `/` de leur chemin projet sont remplacés par `__`. Le préfixe `github__` représente le répertoire caché `.github/`.

## Restaurer le projet

1. Extraire tous les fichiers dans un dossier vide.
2. Dans ce dossier, exécuter `bash restaurer.sh`.
3. Ouvrir ce dossier comme projet Flutter (le `pubspec.yaml` doit se trouver à sa racine).

Le script restaure les chemins dans `.github/workflows/` également. Il déplace les fichiers plats vers leur emplacement projet ; exécutez-le sur une extraction fraîche de l’archive.

## Publier sur GitHub Pages

1. Restaurer l’arborescence, puis pousser le projet sur la branche `main` du dépôt GitHub.
2. Dans GitHub, ouvrir **Settings > Pages** et choisir **Source = GitHub Actions**.
3. Le workflow `Build and deploy Flutter web to GitHub Pages` se lance à chaque push sur `main`. Il peut aussi être lancé manuellement via **Actions > Run workflow**.
4. Après la fin du déploiement, le site utilisateur est normalement disponible à `https://stanirol.github.io/` lorsque le dépôt s’appelle `stanirol.github.io`. Pour un autre nom de dépôt, le workflow construit l’application avec le sous-chemin `/<nom-du-dépôt>/`.

**Attention :** GitHub Pages sert l’application Flutter déployée à la place du README comme page publique. Le README reste dans le dépôt, mais n’est pas le site affiché.

## Compatibilité Web / photos

L’export JSON utilise des octets via `XFile` plutôt qu’un chemin de fichier temporaire, qui n’est pas disponible de manière portable dans un navigateur. Pour les photos du carnet, le navigateur conserve une représentation encodée des octets; sur mobile, l’application garde le chemin de fichier local existant.

## Correspondance des fichiers plats

| Nom plat | Chemin d’origine |
|---|---|
| `ORDRE_DE_COLLAGE.md` | `ORDRE_DE_COLLAGE.md` |
| `README.md` | `README.md` |
| `analysis_options.yaml` | `analysis_options.yaml` |
| `backend__openapi.yaml` | `backend/openapi.yaml` |
| `backend__schema.sql` | `backend/schema.sql` |
| `github__workflows__android.yml` | `.github/workflows/android.yml` |
| `github__workflows__web.yml` | `.github/workflows/web.yml` |
| `lib__app.dart` | `lib/app.dart` |
| `lib__core__formatters.dart` | `lib/core/formatters.dart` |
| `lib__core__theme.dart` | `lib/core/theme.dart` |
| `lib__data__demo_advices.dart` | `lib/data/demo_advices.dart` |
| `lib__data__demo_catalog.dart` | `lib/data/demo_catalog.dart` |
| `lib__data__demo_communes.dart` | `lib/data/demo_communes.dart` |
| `lib__data__local_store.dart` | `lib/data/local_store.dart` |
| `lib__data__location_repository.dart` | `lib/data/location_repository.dart` |
| `lib__data__weather_provider.dart` | `lib/data/weather_provider.dart` |
| `lib__domain__alert_service.dart` | `lib/domain/alert_service.dart` |
| `lib__domain__calendar_service.dart` | `lib/domain/calendar_service.dart` |
| `lib__domain__climate.dart` | `lib/domain/climate.dart` |
| `lib__domain__models.dart` | `lib/domain/models.dart` |
| `lib__domain__reminder_planner.dart` | `lib/domain/reminder_planner.dart` |
| `lib__main.dart` | `lib/main.dart` |
| `lib__state__app_state.dart` | `lib/state/app_state.dart` |
| `lib__ui__advice_screen.dart` | `lib/ui/advice_screen.dart` |
| `lib__ui__calendar_screen.dart` | `lib/ui/calendar_screen.dart` |
| `lib__ui__garden_screen.dart` | `lib/ui/garden_screen.dart` |
| `lib__ui__home_shell.dart` | `lib/ui/home_shell.dart` |
| `lib__ui__journal_screen.dart` | `lib/ui/journal_screen.dart` |
| `lib__ui__onboarding_screen.dart` | `lib/ui/onboarding_screen.dart` |
| `lib__ui__plant_detail_screen.dart` | `lib/ui/plant_detail_screen.dart` |
| `lib__ui__profile_screen.dart` | `lib/ui/profile_screen.dart` |
| `lib__ui__widgets.dart` | `lib/ui/widgets.dart` |
| `pubspec.yaml` | `pubspec.yaml` |
| `test__advice_safety_test.dart` | `test/advice_safety_test.dart` |
| `test__alert_service_test.dart` | `test/alert_service_test.dart` |
| `test__calendar_service_test.dart` | `test/calendar_service_test.dart` |
| `test__climate_test.dart` | `test/climate_test.dart` |
| `test__export_delete_test.dart` | `test/export_delete_test.dart` |
| `test__location_repository_test.dart` | `test/location_repository_test.dart` |
| `test__reminder_planner_test.dart` | `test/reminder_planner_test.dart` |
