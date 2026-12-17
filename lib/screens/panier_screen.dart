// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/panier_controller.dart';

/// Écran affichant les articles du panier, leurs quantités et le montant total.
class PanierScreen extends StatelessWidget {
  /// Crée l'écran du panier.
  const PanierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = Get.find<PanierController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon panier'),
        actions: [
          Obx(
            () => p.lignes.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    tooltip: 'Vider le panier',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: p.vider,
                  ),
          ),
        ],
      ),
      body: Obx(() {
        if (p.lignes.isEmpty) {
          return const Center(child: Text('Votre panier est vide'));
        }
        return ListView(
          children: [
            for (final l in p.lignes)
              ListTile(
                title: Text(l.produit.title, maxLines: 1),
                subtitle: Text(
                  '${l.quantite} × ${l.produit.price.toStringAsFixed(2)} \$',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () => p.retirer(l.produit),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () => p.ajouter(l.produit),
                    ),
                  ],
                ),
              ),
          ],
        );
      }),
      bottomNavigationBar: Obx(
        () => Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Total : ${p.total.toStringAsFixed(2)} \$',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
      ),
    );
  }
}
