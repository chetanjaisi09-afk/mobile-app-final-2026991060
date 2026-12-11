// Short version of a meal (used in lists and search results)
class Meal {
  final String id;
  final String name;
  final String thumb;

  Meal({required this.id, required this.name, required this.thumb});

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'],
      name: json['strMeal'],
      thumb: json['strMealThumb'],
    );
  }
}

// Full version of a meal (used on the detail screen)
class MealDetail {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String image;
  final List<String> ingredients; // e.g. "200g Chicken"

  MealDetail({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.image,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    // The API gives strIngredient1..20 and strMeasure1..20.
    // We loop through them and skip the empty ones.
    final List<String> ingredients = [];
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ingredients.add('${measure ?? ''} $ingredient'.trim());
      }
    }

    return MealDetail(
      id: json['idMeal'],
      name: json['strMeal'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
      image: json['strMealThumb'] ?? '',
      ingredients: ingredients,
    );
  }
}
