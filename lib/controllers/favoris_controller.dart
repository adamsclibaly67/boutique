import 'package:get/get.dart';

/// Contrôleur GetX partagé gérant les identifiants des produits favoris.
class FavorisController extends GetxController {
  /// Ensemble observable d'identifiants sans doublon.
  final ids = <int>{}.obs;

  /// Retourne `true` si le produit [id] est marqué comme favori.
  bool estFavori(int id) => ids.contains(id);

  /// Nombre total de produits favoris.
  int get nombre => ids.length;

  /// Ajoute le produit [id] aux favoris s'il est absent, ou le retire sinon.
  void basculer(int id) {
    if (!ids.remove(id)) ids.add(id);
  }
}
