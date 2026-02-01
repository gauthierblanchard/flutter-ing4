import 'package:flutter/material.dart';
import 'package:formation_flutter/l10n/app_localizations.dart';
import 'package:formation_flutter/model/product.dart';
import 'package:formation_flutter/res/app_colors.dart';
import 'package:formation_flutter/res/app_icons.dart';
import 'package:formation_flutter/res/app_theme_extension.dart';
import 'package:provider/provider.dart'; // Import de Provider
import 'package:formation_flutter/product_provider.dart'; // Import de ProductNotifier et LoadingProductWidget

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  static const double IMAGE_HEIGHT = 300.0;

  @override
  Widget build(BuildContext context) {
    // Utilisation de Consumer pour écouter les changements du ProductNotifier
    return Scaffold(
      body: Consumer<ProductNotifier>(
        builder: (context, productNotifier, child) {
          if (productNotifier.isLoading) {
            return const LoadingProductWidget(); // Afficher l'indicateur de chargement
          }

          if (productNotifier.errorMessage != null) {
            // Afficher un message d'erreur si le chargement a échoué
            return Center(
              child: Text(
                productNotifier.errorMessage!,
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            );
          }

          final product = productNotifier.product;

          if (product == null) {
            // Cas où le produit est null mais pas de chargement en cours ni d'erreur (inattendu mais possible)
            return const Center(child: Text('No product data available.'));
          }

          // Version avec contenu (succès)
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    // Image du produit
                    PositionedDirectional(
                      top: 0.0,
                      start: 0.0,
                      end: 0.0,
                      height: IMAGE_HEIGHT,
                      child: Image.network(
                        product.picture ?? product.barcode ?? '', // Utilisation de product.picture ou barcode pour l'URL
                        fit: BoxFit.cover,
                        cacheHeight:
                            (IMAGE_HEIGHT * MediaQuery.devicePixelRatioOf(context))
                                .toInt(),
                        errorBuilder: (context, error, stackTrace) => const Center(child: Icon(Icons.broken_image)),
                      ),
                    ),
                    // Carte avec nom et marque
                    PositionedDirectional(
                      top: IMAGE_HEIGHT - 16.0,
                      start: 0.0,
                      end: 0.0,
                      bottom: 0.0,
                      child: Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(16.0),
                          ),
                          color: Colors.white,
                        ),
                        padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 20.0,
                          vertical: 30.0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name ?? 'No Name',
                              style: context.theme.title1,
                            ),
                            Text(
                              product.brands?.first ?? 'No Brand',
                              style: context.theme.title2,
                            ),
                            // Utilisation du widget Scores et passage des données du produit
                            Scores(product: product),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// Le widget Scores et ses sous-widgets (_Nutriscore, _NovaGroup, _GreenScore)
// ont déjà été mis à jour pour accepter un objet Product et utiliser ses données.
// Ils sont donc prêts à être utilisés ici.

class Scores extends StatelessWidget {
  const Scores({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 44,
                // Utilisation du nutriscore du produit
                child: _Nutriscore(nutriscore: product.nutriScore ?? ProductNutriScore.unknown),
              ),
              const VerticalDivider(),
              Expanded(
                flex: 56,
                // Utilisation du novaScore du produit
                child: _NovaGroup(novaScore: product.novaScore ?? ProductNovaScore.unknown),
              ),
            ],
          ),
        ),
        const Divider(),
        // Utilisation du greenScore du produit
        _GreenScore(greenScore: product.greenScore ?? ProductGreenScore.unknown),
      ],
    );
  }
}

// Ces classes (_Nutriscore, _NovaGroup, _GreenScore) ne nécessitent pas de modifications
// car elles acceptent déjà les enums et utilisent les traductions/ressources.

class _Nutriscore extends StatelessWidget {
  const _Nutriscore({required this.nutriscore});

  final ProductNutriScore nutriscore;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          AppLocalizations.of(context)!.nutriscore,
          style: context.theme.title3,
        ),
        const SizedBox(height: 5.0),
        Image.asset(_findAssetName(), height: 42.0),
      ],
    );
  }

  String _findAssetName() {
    return switch (nutriscore) {
      ProductNutriScore.A => 'res/drawables/nutriscore_a.png',
      ProductNutriScore.B => 'res/drawables/nutriscore_b.png',
      ProductNutriScore.C => 'res/drawables/nutriscore_c.png',
      ProductNutriScore.D => 'res/drawables/nutriscore_d.png',
      ProductNutriScore.E => 'res/drawables/nutriscore_e.png',
      ProductNutriScore.unknown => 'res/drawables/nutriscore_unknown.png', // Ajout d'un placeholder pour unknown
    };
  }
}

class _NovaGroup extends StatelessWidget {
  const _NovaGroup({required this.novaScore});

  final ProductNovaScore novaScore;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          AppLocalizations.of(context)!.nova_group,
          style: context.theme.title3,
        ),
        const SizedBox(height: 5.0),
        Text(_findLabel(), style: const TextStyle(color: AppColors.grey2)),
      ],
    );
  }

  String _findLabel() {
    return switch (novaScore) {
      ProductNovaScore.group1 =>
        'Aliments non transformés ou transformés minimalement',
      ProductNovaScore.group2 => 'Ingrédients culinaires transformés',
      ProductNovaScore.group3 => 'Aliments transformés',
      ProductNovaScore.group4 =>
        'Produits alimentaires et boissons ultra-transformés',
      ProductNovaScore.unknown => 'Score non calculé',
    };
  }
}

class _GreenScore extends StatelessWidget {
  const _GreenScore({required this.greenScore});

  final ProductGreenScore greenScore;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          AppLocalizations.of(context)!.greenscore,
          style: context.theme.title3,
        ),
        const SizedBox(height: 5.0),
        Row(
          children: <Widget>[
            Icon(_findIcon(), color: _findIconColor()),
            const SizedBox(width: 10.0),
            Expanded(
              child: Text(
                _findLabel(),
                style: const TextStyle(color: AppColors.grey2),
              ),
            ),
          ],
        ),
      ],
    );
  }

  IconData _findIcon() {
    return switch (greenScore) {
      ProductGreenScore.APlus => AppIcons.ecoscore_a_plus,
      ProductGreenScore.A => AppIcons.ecoscore_a,
      ProductGreenScore.B => AppIcons.ecoscore_b,
      ProductGreenScore.C => AppIcons.ecoscore_c,
      ProductGreenScore.D => AppIcons.ecoscore_d,
      ProductGreenScore.E => AppIcons.ecoscore_e,
      ProductGreenScore.F => AppIcons.ecoscore_f,
      ProductGreenScore.unknown => AppIcons.ecoscore_e, // Fallback
    };
  }

  Color _findIconColor() {
    return switch (greenScore) {
      ProductGreenScore.APlus => AppColors.greenScoreAPlus,
      ProductGreenScore.A => AppColors.greenScoreA,
      ProductGreenScore.B => AppColors.greenScoreB,
      ProductGreenScore.C => AppColors.greenScoreC,
      ProductGreenScore.D => AppColors.greenScoreD,
      ProductGreenScore.E => AppColors.greenScoreE,
      ProductGreenScore.F => AppColors.greenScoreF,
      ProductGreenScore.unknown => Colors.transparent,
    };
  }

  String _findLabel() {
    return switch (greenScore) {
      ProductGreenScore.APlus => 'Très faible impact environnemental',
      ProductGreenScore.A => 'Très faible impact environnemental',
      ProductGreenScore.B => 'Faible impact environnemental',
      ProductGreenScore.C => "Impact modéré sur l'environnement",
      ProductGreenScore.D => 'Impact environnemental élevé',
      ProductGreenScore.E => 'Impact environnemental très élevé',
      ProductGreenScore.F => 'Impact environnemental très élevé',
      ProductGreenScore.unknown => 'Score non calculé',
    };
  }
}
