# Boutique — Application Flutter (API REST & GetX)

Application mobile e-commerce réalisée dans le cadre du **TD Programmation mobile Android avec Flutter (Licence 3 · UIA MIAGE)**.  
Elle consomme l'API REST publique `https://fakestoreapi.com/products` avec une architecture en couches, la gestion d'état réactive **GetX**, la navigation sans contexte, les favoris et un panier immuable.

---

## Informations Étudiant (Rendu TD)

- **Nom & Prénoms :** Coulibaly Katie Adam's, Ballo Lou Esther & Berete Moustapha
- **Filière & Groupe :** Licence 3 MIAGE — Groupe 1
- **Lien GitHub :** https://github.com/adamsclibaly67/boutique
- **Contact enseignant :** `r4gamia@gmail.com`

> Voir également le fichier [TD-FLUTTER.md](TD-FLUTTER.md) pour le récapitulatif complet des étapes du TD et des 12 erreurs étudiées.

---

## Architecture du projet

```text
lib/
├── main.dart                         # Point d'entrée, GetMaterialApp & AppBinding
├── models/
│   ├── product.dart                  # Modèle Product immuable + fromJson sécurisé
│   └── ligne_panier.dart             # Modèle LignePanier immuable (méthode avec())
├── services/
│   └── product_api.dart              # Client HTTP (fetchAll, fetchOne) avec client injectable
├── controllers/
│   ├── product_controller.dart       # État produits, chargement, erreur & rafraîchissement
│   ├── favoris_controller.dart       # Gestion des favoris (RxSet<int>)
│   └── panier_controller.dart        # Gestion du panier (RxList<LignePanier>, total)
├── screens/
│   ├── product_list_screen.dart      # Catalogue réactif (Obx), pull-to-refresh & badges AppBar
│   ├── detail_screen.dart            # Fiche produit détaillée, montage vérifié (mounted) & ajout panier
│   └── panier_screen.dart            # Panier interactif (-, +, vider, total en temps réel)
└── widgets/
    ├── carte_produit.dart            # Carte produit cliquable avec cœur favori réactif
    └── ecran_erreur.dart             # Écran d'erreur réutilisable avec bouton « Réessayer »

test/
├── product_api_test.dart             # Tests unitaires ProductApi avec MockClient (sans réseau)
├── panier_controller_test.dart       # Tests unitaires PanierController
└── widget_test.dart                  # Tests FavorisController & widget EcranErreur
```

---

## Fonctionnalités

- **Catalogue produits** : chargement depuis `fakestoreapi.com/products`, indicateur de chargement, gestion des erreurs avec bouton *Réessayer*, et rafraîchissement par glissement (*Pull-to-Refresh*).
- **Détail d'un produit** : chargement à la demande (`GET /products/{id}`), protection contre les appels `setState` après destruction (`if (!mounted) return;`), ajout au panier avec confirmation via `Get.snackbar`.
- **Favoris partagés** : ajout/retrait instantané depuis les cartes produits et badge dynamique dans l'`AppBar`.
- **Panier immuable** : ajout, incrémentation (`+`), décrémentation (`-`), suppression automatique à quantité 0, vidage complet, et calcul réactif du total.
- **Configuration Release Android** : permission `android.permission.INTERNET` déclarée dans `android/app/src/main/AndroidManifest.xml`.

---

## Commandes utiles

```bash
# 1. Installer les dépendances
flutter pub get

# 2. Analyser le code statiquement
flutter analyze

# 3. Exécuter les tests unitaires et widgets (hors ligne)
flutter test

# 4. Lancer en mode debug sur émulateur ou appareil connecté
flutter run

# 5. Construire l'APK release
flutter build apk --release
```
