import 'package:flutter/material.dart';
import 'package:formation_flutter/model/product.dart';

class ProductNotifier extends ChangeNotifier {
  Product? _product;

  // Getter pour exposer l'objet Product
  Product? get product => _product;

  ProductNotifier() {
    // Étape 6 : Appeler loadProduct() dans le constructeur
    loadProduct();
  }

  // Méthode de chargement pour initialiser l'objet avec des fausses données
  void loadProduct() {
    _product = Product.generateProduct();
    // Pensez bien à notifier que le ChangeNotifier a changé
    notifyListeners();
  }
}

// Widget pour la version chargement
class LoadingProductWidget extends StatelessWidget {
  const LoadingProductWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}
