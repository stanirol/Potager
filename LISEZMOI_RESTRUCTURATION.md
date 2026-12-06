# Restructuration de l’archive Potager

Cette archive ZIP est **plate** : tous ses fichiers sont à la racine, sans sous-dossier ni dossier racine `potager/`. Les noms plats codent leur chemin d’origine en remplaçant chaque `/` par `__`. Le dossier caché `.github/` est représenté par le préfixe `github__`.

## Correspondance des fichiers

| Nom plat | Chemin d’origine |
|---|---|
| `github__workflows__android.yml` | `.github/workflows/android.yml` |
| `ORDRE_DE_COLLAGE.md` | `ORDRE_DE_COLLAGE.md` |
| `README.md` | `README.md` |
| `analysis_options.yaml` | `analysis_options.yaml` |
| `backend__openapi.yaml` | `backend/openapi.yaml` |
| `backend__schema.sql` | `backend/schema.sql` |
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

## Recréer l’arborescence sur GitHub

Pour chaque fichier du projet, dans GitHub, choisir **Add file > Create new file**, saisir le **chemin d’origine complet** (colonne de droite) dans le champ du nom, puis coller le contenu du fichier plat correspondant (colonne de gauche). Répéter pour chaque entrée du tableau.

Un script `restaurer.sh` est inclus pour restaurer automatiquement les chemins localement : exécuter `bash restaurer.sh` depuis le dossier où les fichiers plats ont été extraits.

**Important :** les imports du code supposent l’arborescence d’origine. Il faut donc remettre chaque fichier à son chemin d’origine pour que le projet compile. Les imports Dart n’ont pas été modifiés.
