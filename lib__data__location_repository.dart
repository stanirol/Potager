import '../domain/models.dart';
import 'demo_communes.dart';

abstract interface class LocationRepository {
  Future<List<Commune>> search(String query);
}

/// En production, connecter à l’API Adresse data.gouv.fr (https://api-adresse.data.gouv.fr/).
class DemoLocationRepository implements LocationRepository {
  @override
  Future<List<Commune>> search(String query) async {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return demoCommunes
        .where(
          (c) =>
              c.name.toLowerCase().contains(q) ||
              c.postalCode.startsWith(q) ||
              c.departement == q,
        )
        .take(8)
        .toList();
  }
}
