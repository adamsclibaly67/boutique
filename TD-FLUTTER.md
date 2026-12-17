# TD Flutter — Application Boutique (`ci.uia.boutique`)

## Identification pour le dépôt

- **Nom et Prénoms :** Coulibaly Katie Adam's & Berete Moustapha
- **Filière et Groupe :** Licence 3 MIAGE — Groupe 1
- **Lien du dépôt GitHub :** https://github.com/adamsclibaly67/td-flutter-boutique
- **Email de rendu :** `r4gamia@gmail.com`

---

## Parcours réalisé (7 phases · 16 étapes)

| Phase | Étapes | Fichiers concernés |
| :--- | :--- | :--- |
| **1. Préparer le projet** | Création (`--org ci.uia boutique`), ajout des paquets `http` et `get`, structuration en 5 dossiers | `pubspec.yaml`, `lib/` |
| **2. Les données** | Modèle immuable `Product` et service `ProductApi` avec client injectable et délai maximal | `lib/models/product.dart`, `lib/services/product_api.dart` |
| **3. Premier écran** | Liste des produits, widget `CarteProduit` anti-débordement (`Expanded`, `ellipsis`) | `lib/widgets/carte_produit.dart`, `lib/screens/product_list_screen.dart` |
| **4. L'état avec GetX** | `ProductController`, `AppBinding`, `GetMaterialApp`, `EcranErreur`, vue réactive `Obx` | `lib/controllers/product_controller.dart`, `lib/main.dart`, `lib/widgets/ecran_erreur.dart` |
| **5. Détail produit** | Navigation `Get.to`, méthode `fetchOne(id)`, garde `if (!mounted) return;` | `lib/screens/detail_screen.dart`, `lib/services/product_api.dart` |
| **6. Favoris et panier** | `FavorisController` (`RxSet<int>`), `LignePanier` immuable, `PanierController`, `PanierScreen`, badges `AppBar` | `lib/controllers/favoris_controller.dart`, `lib/models/ligne_panier.dart`, `lib/controllers/panier_controller.dart`, `lib/screens/panier_screen.dart` |
| **7. Tester et publier** | Tests unitaires hors ligne (`MockClient`, contrôleurs, widget) et permission `INTERNET` dans le manifeste principal | `test/`, `android/app/src/main/AndroidManifest.xml` |

---

## Synthèse des 12 erreurs classiques maîtrisées

1. **Oublier `await` devant `get`** → toujours attendre un `Future<Response>` dans une fonction `async`.
2. **Lire le prix comme `double`** → utiliser `(j['price'] as num).toDouble()` pour accepter `int` et `double`.
3. **Créer le `Future` dans `build`** → initialiser la requête dans `initState` ou dans un `GetxController`.
4. **`Text` sans `Expanded` dans une `Row`** → encadrer avec `Expanded`, `maxLines`, et `TextOverflow.ellipsis`.
5. **`ListView` dans une `Column` sans `Expanded`** → borner la hauteur avec `Expanded`.
6. **Contrôleur GetX non enregistré** → déclarer les dépendances dans `AppBinding` via `initialBinding`.
7. **`Get.to` avec `MaterialApp`** → utiliser `GetMaterialApp` à la racine.
8. **`setState` après fermeture de l'écran** → vérifier `if (!mounted) return;` après chaque `await`.
9. **Observable lu hors de `Obx`** → lire les variables `.obs` directement à l'intérieur de la fonction passée à `Obx`.
10. **Modifier un objet dans une `RxList`** → utiliser des objets immuables (`LignePanier.avec`) et remplacer l'élément (`lignes[i] = ...`).
11. **Tester sur le vrai réseau** → injecter `MockClient` pour des tests unitaires rapides et déterministes.
12. **Permission `INTERNET` absente en release** → déclarer `<uses-permission android:name="android.permission.INTERNET"/>` dans `android/app/src/main/AndroidManifest.xml`.

---

## Liste de contrôle avant soumission

- [x] Les 12 fichiers de `lib/` respectent l'architecture en couches (`models`, `services`, `controllers`, `screens`, `widgets`).
- [x] `GetMaterialApp` et `AppBinding` sont configurés à la racine (`lib/main.dart`).
- [x] Chaque `Obx` lit ses observables à l'intérieur de sa fonction.
- [x] Les lignes de panier (`LignePanier`) sont immuables et remplacées à chaque modification.
- [x] La permission `INTERNET` est présente dans `android/app/src/main/AndroidManifest.xml`.
- [x] Renseigner les informations étudiant (Nom, Prénoms, Filière, Groupe, lien GitHub).
- [ ] Pousser le dépôt sur GitHub puis envoyer le lien par email à `r4gamia@gmail.com`.
