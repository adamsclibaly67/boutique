import 'package:get/get.dart';

import '../models/ligne_panier.dart';
import '../models/product.dart';

/// Contrôleur GetX partagé gérant les lignes du panier et le total.
class PanierController extends GetxController {
  /// Lignes observables du panier.
  final lignes = <LignePanier>[].obs;

  /// Nombre total d'articles dans le panier.
  int get nombre => lignes.fold<int>(0, (n, l) => n + l.quantite);

  /// Montant total du panier en dollars.
  double get total =>
      lignes.fold<double>(0, (s, l) => s + l.produit.price * l.quantite);

  /// Ajoute une unité du produit [p] au panier.
  void ajouter(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i < 0) {
      lignes.add(LignePanier(p, 1));
    } else {
      lignes[i] = lignes[i].avec(lignes[i].quantite + 1);
    }
  }

  /// Retire une unité du produit [p] et supprime la ligne si la quantité atteint 0.
  void retirer(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i < 0) return;
    final q = lignes[i].quantite - 1;
    if (q == 0) {
      lignes.removeAt(i);
    } else {
      lignes[i] = lignes[i].avec(q);
    }
  }

  /// Supprime tous les articles du panier.
  void vider() => lignes.clear();
}
