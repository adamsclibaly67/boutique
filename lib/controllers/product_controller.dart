import 'package:get/get.dart';

import '../models/product.dart';
import '../services/product_api.dart';

/// Contrôleur GetX gérant la liste des produits, le chargement et les erreurs.
class ProductController extends GetxController {
  /// Injecte le service [ProductApi] fourni par `AppBinding`.
  ProductController(this._api);

  final ProductApi _api;

  /// Liste observable des produits chargés.
  final produits = <Product>[].obs;

  /// Indique si une requête de chargement est en cours.
  final chargement = false.obs;

  /// Message d'erreur lisible pour l'utilisateur, ou `null` si tout va bien.
  final erreur = RxnString();

  @override
  void onInit() {
    super.onInit();
    rafraichir();
  }

  /// Recharge tous les produits depuis l'API.
  Future<void> rafraichir() async {
    chargement.value = true;
    erreur.value = null;
    try {
      produits.assignAll(await _api.fetchAll());
    } catch (e) {
      erreur.value = 'Impossible de charger les produits';
    } finally {
      chargement.value = false;
    }
  }
}
