class MealSummary {
  const MealSummary({
    required this.id,
    required this.name,
    required this.thumbnail,
  });

  final String id;
  final String name;
  final String thumbnail;

  factory MealSummary.fromJson(Map<String, dynamic> json) {
    return MealSummary(
      id: json['idMeal'] as String? ?? '',
      name: json['strMeal'] as String? ?? 'Tanpa nama',
      thumbnail: json['strMealThumb'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'idMeal': id,
    'strMeal': name,
    'strMealThumb': thumbnail,
  };
}

class MealDetail extends MealSummary {
  const MealDetail({
    required super.id,
    required super.name,
    required super.thumbnail,
    required this.category,
    required this.area,
    required this.instructions,
    required this.ingredients,
  });

  final String category;
  final String area;
  final String instructions;
  final List<String> ingredients;

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    for (var i = 1; i <= 20; i++) {
      final ingredient = (json['strIngredient$i'] as String? ?? '').trim();
      final measure = (json['strMeasure$i'] as String? ?? '').trim();
      if (ingredient.isNotEmpty) {
        ingredients.add('$measure $ingredient'.trim());
      }
    }

    return MealDetail(
      id: json['idMeal'] as String? ?? '',
      name: json['strMeal'] as String? ?? 'Tanpa nama',
      thumbnail: json['strMealThumb'] as String? ?? '',
      category: json['strCategory'] as String? ?? '-',
      area: json['strArea'] as String? ?? '-',
      instructions: json['strInstructions'] as String? ?? '-',
      ingredients: ingredients,
    );
  }
}
