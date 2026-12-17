import 'product.dart';

/// Ligne immuable du panier associant un [Product] à sa quantité.
class LignePanier {
  /// Crée une ligne de panier pour [produit] avec [quantite] unités.
  const LignePanier(this.produit, this.quantite);

  /// Produit concerné par cette ligne.
  final Product produit;

  /// Quantité commandée.
  final int quantite;

  /// Retourne une nouvelle instance avec la quantité mise à jour [q].
  ///
  /// L'immutabilité permet à `RxList` de notifier `Obx` lors du remplacement.
  LignePanier avec(int q) => LignePanier(produit, q);
}
