// Meal represents both short search results and full recipe details.
class Meal {
  const Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.category,
    required this.area,
    required this.instructions,
    required this.ingredients,
  });

  final String id;
  final String name;
  final String thumbnail;
  final String category;
  final String area;
  final String instructions;
  final List<String> ingredients;

  factory Meal.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    for (var index = 1; index <= 20; index++) {
      final ingredient = json['strIngredient$index']?.toString().trim() ?? '';
      final measure = json['strMeasure$index']?.toString().trim() ?? '';
      if (ingredient.isNotEmpty) {
        ingredients.add(
          measure.isEmpty ? ingredient : '$ingredient - $measure',
        );
      }
    }

    return Meal(
      id: json['idMeal']?.toString() ?? '',
      name: json['strMeal']?.toString() ?? '',
      thumbnail: json['strMealThumb']?.toString() ?? '',
      category: json['strCategory']?.toString() ?? '',
      area: json['strArea']?.toString() ?? '',
      instructions: json['strInstructions']?.toString() ?? '',
      ingredients: ingredients,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': thumbnail,
      'strCategory': category,
      'strArea': area,
      'strInstructions': instructions,
      'ingredients': ingredients,
    };
  }

  factory Meal.fromSavedJson(Map<String, dynamic> json) {
    final savedIngredients = json['ingredients'];
    return Meal(
      id: json['idMeal']?.toString() ?? '',
      name: json['strMeal']?.toString() ?? '',
      thumbnail: json['strMealThumb']?.toString() ?? '',
      category: json['strCategory']?.toString() ?? '',
      area: json['strArea']?.toString() ?? '',
      instructions: json['strInstructions']?.toString() ?? '',
      ingredients: savedIngredients is List
          ? savedIngredients.map((item) => item.toString()).toList()
          : const [],
    );
  }
}
