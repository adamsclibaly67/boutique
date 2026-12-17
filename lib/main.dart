// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/favoris_controller.dart';
import 'controllers/panier_controller.dart';
import 'controllers/product_controller.dart';
import 'screens/product_list_screen.dart';
import 'services/product_api.dart';

/// Point d'entrée de l'application Boutique.
void main() => runApp(const BoutiqueApp());

/// Enregistre les services et contrôleurs GetX partagés au démarrage.
class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProductApi());
    Get.put(ProductController(Get.find<ProductApi>()));
    Get.put(FavorisController());
    Get.put(PanierController());
  }
}

/// Widget racine configurant Material 3, le thème et l'injection GetX.
class BoutiqueApp extends StatelessWidget {
  /// Crée l'application racine [BoutiqueApp].
  const BoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Boutique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      initialBinding: AppBinding(),
      home: const ProductListScreen(),
    );
  }
}
