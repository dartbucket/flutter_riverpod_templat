class Recipe {
  final int id;
  final String name;
  final String image;
  final List<String> instructions;
  final List<String> ingredients;
  final int servings;
  final int prepTimeMinutes;
  final int cookTimeMinutes;

  Recipe({
    required this.id,
    required this.name,
    required this.image,
    required this.instructions,
    required this.ingredients,
    required this.servings,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      instructions: List<String>.from(json['instructions']),
      ingredients: List<String>.from(json['ingredients']),
      servings: json['servings'],
      prepTimeMinutes: json['prepTimeMinutes'],
      cookTimeMinutes: json['cookTimeMinutes'],
    );
  }
}
