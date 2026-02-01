import 'package:flutter/material.dart';
import 'package:cours_ece_2026/lib/widgets/product_inherited_widget.dart';

class ProductHeaderWidget extends StatelessWidget {
  const ProductHeaderWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final product = ProductInheritedWidget.of(context).product;

    return Stack(
      children: [
        // L'image du produit
        Container(
          height: 250, // Hauteur fixe pour l'image, à ajuster si besoin
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
          ),
          clipBehavior: Clip.antiAlias, // Pour que l'image respecte les bords arrondis
          child: Image.network(
            product.imageUrl,
            fit: BoxFit.cover,
            width: double.infinity,
            errorBuilder: (context, error, stackTrace) => const Center(child: Icon(Icons.broken_image)), // Gestion d'erreur pour l'image
          ),
        ),
        // La carte avec le nom et la marque du produit
        Positioned(
          left: 20,
          right: 20,
          top: 30, // Marge supérieure de 30px
          child: Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9), // Une légère opacité pour le fond de la carte
              borderRadius: BorderRadius.circular(10.0), // Bords légèrement arrondis pour la carte
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 5,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  product.brand,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
