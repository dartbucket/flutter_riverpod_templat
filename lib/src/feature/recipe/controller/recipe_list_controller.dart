import 'package:flutter_template/src/feature/recipe/repository/recipe_repository.dart';
import 'package:flutter_template/src/feature/recipe/state/recipe_list_state.dart';
import 'package:flutter_template/src/model/recipe/recipe.dart';
import 'package:flutter_template/src/network/failure.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recipe_list_controller.g.dart';

@Riverpod(keepAlive: true)
class RecipeListController extends _$RecipeListController {
  @override
  RecipeListState build() {
    Future.microtask(() => loadRecipes());
    return RecipeListState.initial();
  }

  Future<void> loadRecipes() async {
    if (state.loading) return;
    if (state.maxLoaded) return;
    state = state.copyWith(loading: true);
    final recipeRepository = ref.read(recipeRepositoryProvider);

    final result = await recipeRepository.getRecipes(page: state.page);

    result.fold(
      (Failure failure) {
        state = state.copyWith(loading: false, errorMessage: failure.message);
      },
      (List<Recipe> recipes) {
        if (recipes.isEmpty) {
          state = state.copyWith(maxLoaded: true, loading: false);
          return;
        }

        state = state.copyWith(
          loading: false,
          recipes: [...state.recipes, ...recipes],
          page: state.page + 1,
        );
      },
    );
  }

  Future<void> retry() async {
    state = RecipeListState.initial().copyWith(page: state.page);
    await loadRecipes();
  }

  Future<void> refresh() async {
    state = RecipeListState.initial();
    await loadRecipes();
  }
}
