import 'package:flutter/material.dart';
import 'package:formation_flutter/l10n/app_localizations.dart';
import 'package:formation_flutter/res/app_colors.dart';
import 'package:formation_flutter/res/app_theme_extension.dart';
import 'package:formation_flutter/screens/product_page.dart';
import 'package:cours_ece_2026/lib/model/product.dart'; // Import de la classe Product
import 'package:cours_ece_2026/lib/widgets/product_inherited_widget.dart'; // Import de notre InheritedWidget

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final Product product = Product.generateProduct(); // Génération d'un produit avec des fausses données

    return ProductInheritedWidget(
      product: product,
      child: MaterialApp(
        title: 'Flutter Demo',
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          extensions: [OffThemeExtension.defaultValues()],
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.nutriscoreA), // Correction de la syntaxe
          fontFamily: 'Avenir',
          textTheme: const TextTheme(headlineMedium: TextStyle()), // Ajout de const pour TextStyle()
        ),
        debugShowCheckedModeBanner: false,
        home: const ProductPage(),
      ),
    );
  }
}
