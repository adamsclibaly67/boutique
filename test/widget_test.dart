import 'package:boutique/controllers/favoris_controller.dart';
import 'package:boutique/controllers/panier_controller.dart';
import 'package:boutique/controllers/product_controller.dart';
import 'package:boutique/screens/product_list_screen.dart';
import 'package:boutique/services/product_api.dart';
import 'package:boutique/widgets/ecran_erreur.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  tearDown(Get.reset);

  test('FavorisController ajoute et retire un produit', () {
    final favoris = FavorisController();
    expect(favoris.nombre, 0);
    expect(favoris.estFavori(1), isFalse);

    favoris.basculer(1);
    expect(favoris.nombre, 1);
    expect(favoris.estFavori(1), isTrue);

    favoris.basculer(1);
    expect(favoris.nombre, 0);
    expect(favoris.estFavori(1), isFalse);
  });

  testWidgets('EcranErreur affiche le message et déclenche onRetry', (
    tester,
  ) async {
    var relances = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: EcranErreur(
            message: 'Impossible de charger les produits',
            onRetry: () => relances++,
          ),
        ),
      ),
    );

    expect(find.text('Impossible de charger les produits'), findsOneWidget);
    await tester.tap(find.text('Réessayer'));
    await tester.pump();
    expect(relances, 1);
  });

  testWidgets('ProductListScreen affiche les produits et gère les favoris', (
    tester,
  ) async {
    final client = MockClient(
      (requete) async => http.Response(
        '[{"id":1,"title":"Sac à dos","price":109.95,"category":"bags",'
        '"image":"","rating":{"rate":3.9,"count":120}}]',
        200,
      ),
    );
    final api = ProductApi(client: client);
    Get.put(api);
    Get.put(ProductController(api));
    Get.put(FavorisController());
    Get.put(PanierController());

    await tester.pumpWidget(const GetMaterialApp(home: ProductListScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Boutique'), findsOneWidget);
    expect(find.text('Sac à dos'), findsOneWidget);
    expect(find.text('109.95 \$'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsNWidgets(2));
    expect(find.text('1'), findsOneWidget);
  });
}
