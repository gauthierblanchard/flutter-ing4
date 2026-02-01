import 'package:flutter/material.dart';
import 'package:formation_flutter/model/product.dart';
import 'package:dio/dio.dart'; // Import de Dio
import 'dart:convert'; // Pour jsonDecode
import 'package:formation_flutter/model/api_product.dart'; // Import de nos classes API

class ProductNotifier extends ChangeNotifier {
  Product? _product;
  bool _isLoading = false;
  String? _errorMessage;

  // Getter pour exposer l'objet Product
  Product? get product => _product;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  ProductNotifier() {
    loadProduct(); // Appel dans le constructeur
  }

  // Méthode de chargement asynchrone
  Future<void> loadProduct() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners(); // Notifier le début du chargement

    const String barcode = '5000159484695'; // Exemple de code-barres
    final String apiUrl = 'https://api.formation-flutter.fr/v2/getProduct?barcode=$barcode';

    try {
      final response = await Dio().get(apiUrl);

      if (response.statusCode == 200) {
        // Assurez-vous que la réponse est bien du JSON
        if (response.data is Map<String, dynamic>) {
          final Map<String, dynamic> jsonData = response.data as Map<String, dynamic>;
          final ApiResponseProduct apiResponse = ApiResponseProduct.fromJSON(jsonData);

          if (apiResponse.product != null) {
            _product = apiResponse.product!.toProduct(); // Conversion vers notre modèle Product
          } else {
            _errorMessage = 'Product data is null from API response.';
            _product = null;
          }
        } else {
          _errorMessage = 'API response is not a JSON map.';
          _product = null;
        }
      } else {
        _errorMessage = 'Failed to load product. Status code: ${response.statusCode}';
        _product = null;
      }
    } catch (e) {
      _errorMessage = 'An error occurred: $e';
      _product = null;
      // Log l'erreur pour le debug
      print('Error during product loading: $e');
    } finally {
      _isLoading = false;
      notifyListeners(); // Notifier la fin du chargement (succès ou échec)
    }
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
