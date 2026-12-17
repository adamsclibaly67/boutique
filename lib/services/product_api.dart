import 'dart:convert';
import 'dart:io' show HttpException;

import 'package:http/http.dart' as http;

import '../models/product.dart';

/// Service HTTP chargé de récupérer les produits depuis `fakestoreapi.com`.
class ProductApi {
  /// Crée le service avec un client injectable (utile pour `MockClient` en test).
  ProductApi({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static final _base = Uri.parse('https://fakestoreapi.com/products');
  static const _delai = Duration(seconds: 10);

  /// Exécute un GET avec délai maximal et valide le statut HTTP 200.
  Future<dynamic> _getJson(Uri uri) async {
    final rep = await _client.get(uri).timeout(_delai);
    if (rep.statusCode != 200) {
      throw HttpException('Erreur ${rep.statusCode}');
    }
    return jsonDecode(rep.body);
  }

  /// Récupère la liste complète des produits.
  Future<List<Product>> fetchAll() async {
    final data = await _getJson(_base) as List<dynamic>;
    return data
        .map((j) => Product.fromJson(j as Map<String, dynamic>))
        .toList();
  }

  /// Récupère le détail d'un produit à partir de son identifiant [id].
  Future<Product> fetchOne(int id) async {
    final data = await _getJson(Uri.parse('$_base/$id'));
    return Product.fromJson(data as Map<String, dynamic>);
  }
}
