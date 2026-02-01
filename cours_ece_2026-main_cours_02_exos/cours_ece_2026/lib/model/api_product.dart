class ApiResponseProduct {
  final ApiProduct? product;
  final String? barcode;

  ApiResponseProduct({
    this.product,
    this.barcode,
  });

  ApiResponseProduct.fromJSON(Map<String, dynamic> json)
    : product = json['product'] != null ? ApiProduct.fromJSON(json['product']) : null,
      barcode = json['barcode'] as String?;
}

class ApiProduct {
  final String? name;
  final String? barcode;
  final String? quantity;
  final List<String>? brands;
  final List<String>? manufacturingCountries;
  final String? nutriscoreGrade;
  final Map<String, dynamic>? nutriscoreLevels;
  final String? novaScore;
  final String? ecoscoreScore;
  final String? ecoscoreData;
  final List<String>? ingredients;
  final String? ingredientsText;
  final List<String>? traces;
  final List<String>? allergens;
  final Map<String, dynamic>? additives;
  final Map<String, dynamic>? nutrientLevels;
  final Map<String, dynamic>? nutritionFacts;

  ApiProduct({
    this.name,
    this.barcode,
    this.quantity,
    this.brands,
    this.manufacturingCountries,
    this.nutriscoreGrade,
    this.nutriscoreLevels,
    this.novaScore,
    this.ecoscoreScore,
    this.ecoscoreData,
    this.ingredients,
    this.ingredientsText,
    this.traces,
    this.allergens,
    this.additives,
    this.nutrientLevels,
    this.nutritionFacts,
  });

  ApiProduct.fromJSON(Map<String, dynamic> json)
    : name = json['product_name'] as String?,
      barcode = json['code'] as String?,
      quantity = json['quantity'] as String?,
      brands = (json['brands'] as String?)?.split(','),
      manufacturingCountries = (json['manufacturing_places_tags'] as List?)?.cast<String>() ,
      nutriscoreGrade = json['nutriscore_grade'] as String?,
      nutriscoreLevels = json['nutriscore_data'] as Map<String, dynamic>?,
      novaScore = json['nova_group'] as String?,
      ecoscoreScore = json['ecoscore_score_fr'] as String?,
      ecoscoreData = json['ecoscore_data'] as String?,
      ingredients = (json['ingredients_tags'] as List?)?.cast<String>() ,
      ingredientsText = json['ingredients_text'] as String?,
      traces = (json['traces_tags'] as List?)?.cast<String>() ,
      allergens = (json['allergens_tags'] as List?)?.cast<String>() ,
      additives = json['additives_tags'] as Map<String, dynamic>?,
      nutrientLevels = json['nutrient_levels'] as Map<String, dynamic>?,
      nutritionFacts = json['nutrition_facts'] as Map<String, dynamic>?;

  // Méthode pour convertir ApiProduct en Product (notre modèle existant)
  Product toProduct() {
    // Conversion des enums et des données plus complexes
    final ProductNutriScore? nutriScoreEnum = ProductNutriScore.values.firstWhere(
      (e) => e.name.toLowerCase() == nutriscoreGrade?.toLowerCase(),
      orElse: () => ProductNutriScore.unknown,
    );

    final ProductNovaScore? novaScoreEnum = ProductNovaScore.values.firstWhere(
      (e) => e.name.toLowerCase() == novaScore?.toLowerCase().replaceAll('_', ''),
      orElse: () => ProductNovaScore.unknown,
    );

    final ProductGreenScore? greenScoreEnum = _parseEcoscore(ecoscoreScore);

    return Product(
      barcode: barcode ?? '',
      name: name,
      // altName: ?,
      picture: 'https://images.openfoodfacts.org/images/products/${barcode}/front.400.jpg', // Image par défaut si non fournie par l'API
      quantity: quantity,
      brands: brands,
      manufacturingCountries: manufacturingCountries,
      nutriScore: nutriScoreEnum,
      // Passer les niveaux si nécessaire (plus complexe, pour l'instant on ignore)
      nutriscoreLevels: null,
      novaScore: novaScoreEnum,
      greenScore: greenScoreEnum,
      ingredients: ingredients,
      ingredientsWithAllergens: ingredientsText,
      traces: traces,
      allergens: allergens,
      additives: null, // Peut nécessiter un mapping plus poussé
      nutrientLevels: null, // Peut nécessiter un mapping plus poussé
      nutritionFacts: null, // Peut nécessiter un mapping plus poussé
      // Le reste des champs de Product non présents dans l'API simplifié
      ingredientsFromPalmOil: null,
      containsPalmOil: null,
      isVegan: null,
      isVegetarian: null,
    );
  }

  // Helper pour convertir le score Ecoscore en enum
  ProductGreenScore? _parseEcoscore(String? score) {
    if (score == null) return ProductGreenScore.unknown;
    switch (score.toLowerCase()) {
      case 'a+': return ProductGreenScore.APlus;
      case 'a': return ProductGreenScore.A;
      case 'b': return ProductGreenScore.B;
      case 'c': return ProductGreenScore.C;
      case 'd': return ProductGreenScore.D;
      case 'e': return ProductGreenScore.E;
      case 'f': return ProductGreenScore.F;
      default: return ProductGreenScore.unknown;
    }
  }
}
