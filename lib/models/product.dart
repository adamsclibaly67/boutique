/// Modèle immuable représentant un produit de l'API Fake Store.
class Product {
  /// Identifiant unique du produit.
  final int id;

  /// Titre du produit.
  final String title;

  /// Prix unitaire en dollars.
  final double price;

  /// Catégorie du produit.
  final String category;

  /// URL de l'image du produit.
  final String image;

  /// Note moyenne sur 5.
  final double rate;

  /// Crée une instance immuable de [Product].
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.image,
    required this.rate,
  });

  /// Construit un [Product] depuis un objet JSON décodé.
  factory Product.fromJson(Map<String, dynamic> j) {
    final rating = j['rating'] as Map<String, dynamic>?;
    return Product(
      id: j['id'] as int,
      title: j['title'] as String,
      // L'API peut renvoyer un int ou un double selon le produit : conversion via num.
      price: (j['price'] as num).toDouble(),
      category: j['category'] as String,
      image: j['image'] as String,
      rate: (rating?['rate'] as num?)?.toDouble() ?? 0,
    );
  }
}
