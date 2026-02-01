import 'package:flutter/material.dart';
import 'package:cours_ece_2026/lib/model/product.dart'; // Assurez-vous que ce chemin est correct

class ProductInheritedWidget extends InheritedWidget {
  const ProductInheritedWidget({
    super.key,
    required this.product,
    required super.child,
  });

  final Product product;

  static ProductInheritedWidget? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ProductInheritedWidget>();
  }

  static ProductInheritedWidget of(BuildContext context) {
    final ProductInheritedWidget? result = maybeOf(context);
    assert(result != null, 'No ProductInheritedWidget found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(ProductInheritedWidget oldWidget) {
    return product != oldWidget.product;
  }
}
