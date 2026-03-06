class Meal {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String imageUrl;
  final List<String> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.imageUrl,
    required this.ingredients,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    // Lấy tối đa 5 nguyên liệu đầu tiên
    List<String> ingredientsList = [];
    for (int i = 1; i <= 5; i++) {
      String? ingredient = json['strIngredient$i'];
      String? measure = json['strMeasure$i'];
      if (ingredient != null && ingredient.isNotEmpty) {
        ingredientsList.add('${measure ?? ''} $ingredient'.trim());
      }
    }

    return Meal(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? 'Không có tên',
      category: json['strCategory'] ?? 'Không phân loại',
      area: json['strArea'] ?? 'Không rõ',
      instructions: json['strInstructions'] ?? 'Không có hướng dẫn',
      imageUrl: json['strMealThumb'] ?? '',
      ingredients: ingredientsList,
    );
  }
}
