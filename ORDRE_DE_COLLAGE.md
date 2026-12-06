# Ordre conseillé de collage dans l’éditeur GitHub

Depuis la racine du dépôt, créer/coller les fichiers dans cet ordre. Les fichiers d’infrastructure peuvent être ajoutés à la fin ; le code applicatif suit les dépendances internes, puis les tests.

1. `pubspec.yaml`
2. `analysis_options.yaml`
3. `backend/schema.sql`
4. `backend/openapi.yaml`
5. `lib/domain/models.dart`
6. `lib/domain/climate.dart`
7. `lib/domain/calendar_service.dart`
8. `lib/domain/alert_service.dart`
9. `lib/domain/reminder_planner.dart`
10. `lib/data/demo_catalog.dart`
11. `lib/data/demo_advices.dart`
12. `lib/data/demo_communes.dart`
13. `lib/data/location_repository.dart`
14. `lib/data/weather_provider.dart`
15. `lib/data/local_store.dart`
16. `lib/core/formatters.dart`
17. `lib/core/theme.dart`
18. `lib/state/app_state.dart`
19. `lib/ui/widgets.dart`
20. `lib/ui/plant_detail_screen.dart`
21. `lib/ui/garden_screen.dart`
22. `lib/ui/calendar_screen.dart`
23. `lib/ui/advice_screen.dart`
24. `lib/ui/journal_screen.dart`
25. `lib/ui/profile_screen.dart`
26. `lib/ui/onboarding_screen.dart`
27. `lib/ui/home_shell.dart`
28. `lib/app.dart`
29. `lib/main.dart`
30. `test/climate_test.dart`
31. `test/calendar_service_test.dart`
32. `test/alert_service_test.dart`
33. `test/reminder_planner_test.dart`
34. `test/location_repository_test.dart`
35. `test/advice_safety_test.dart`
36. `test/export_delete_test.dart`
37. `.github/workflows/android.yml`
38. `README.md`

Créer chaque chemin comme un nouveau fichier à la racine, en respectant exactement les noms et répertoires (notamment le point initial de `.github`). Le workflow génère les fichiers de plateforme Android pendant l’exécution CI.
