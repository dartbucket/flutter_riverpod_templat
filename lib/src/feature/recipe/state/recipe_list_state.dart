import 'package:flutter_template/src/model/recipe/recipe.dart';

class RecipeListState {
  final List<Recipe> recipes;
  final bool loading;
  final bool maxLoaded;
  final int page;
  final String? errorMessage;

  RecipeListState({
    required this.recipes,
    required this.loading,
    required this.maxLoaded,
    required this.page,
    this.errorMessage,
  });

  RecipeListState copyWith({
    List<Recipe>? recipes,
    bool? loading,
    bool? maxLoaded,
    int? page,
    String? errorMessage,
  }) {
    return RecipeListState(
      recipes: recipes ?? this.recipes,
      loading: loading ?? this.loading,
      maxLoaded: maxLoaded ?? this.maxLoaded,
      page: page ?? this.page,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  String toString() {
    return 'RecipeListState{recipes: $recipes, loading: $loading, maxLoaded: $maxLoaded, page: $page, errorMessage: $errorMessage}';
  }

  factory RecipeListState.initial() {
    return RecipeListState(
      recipes: [],
      loading: false,
      maxLoaded: false,
      page: 1,
    );
  }
}
