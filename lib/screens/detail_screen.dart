// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/panier_controller.dart';
import '../models/product.dart';
import '../services/product_api.dart';
import '../widgets/ecran_erreur.dart';

/// Écran affichant le détail d'un produit chargé à la demande par son [id].
class DetailScreen extends StatefulWidget {
  /// Crée l'écran de détail pour le produit d'identifiant [id].
  const DetailScreen({super.key, required this.id});

  /// Identifiant du produit à récupérer sur l'API.
  final int id;

  @override
  State<DetailScreen> createState() => _DetailState();
}

class _DetailState extends State<DetailScreen> {
  Product? _produit;
  String? _erreur;

  @override
  void initState() {
    super.initState();
    _charger();
  }

  /// Charge la fiche produit depuis `ProductApi` tout en protégeant `setState`.
  Future<void> _charger() async {
    setState(() => _erreur = null);
    try {
      final p = await Get.find<ProductApi>().fetchOne(widget.id);
      if (!mounted) return;
      setState(() => _produit = p);
    } catch (e) {
      if (!mounted) return;
      setState(() => _erreur = 'Impossible de charger ce produit');
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = _produit;
    return Scaffold(
      appBar: AppBar(title: const Text('Détail')),
      body: _erreur != null
          ? EcranErreur(message: _erreur!, onRetry: _charger)
          : p == null
              ? const Center(child: CircularProgressIndicator())
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Image.network(
                      p.image,
                      height: 220,
                      errorBuilder: (c, e, s) => const SizedBox(
                        height: 220,
                        child: Center(
                          child: Icon(Icons.image_not_supported, size: 48),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      p.title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text('Prix : ${p.price.toStringAsFixed(2)} \$'),
                    Text('Note : ${p.rate} / 5'),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () {
                        Get.find<PanierController>().ajouter(p);
                        Get.snackbar('Panier', 'Produit ajouté');
                      },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Ajouter au panier'),
                    ),
                  ],
                ),
    );
  }
}
