import 'package:flutter_template/src/feature/recipe/repository/endpoints.dart';
import 'package:flutter_template/src/model/recipe/recipe.dart';
import 'package:flutter_template/src/network/repository.dart';
import 'package:flutter_template/src/network/types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'recipe_repository.g.dart';

@Riverpod(keepAlive: true)
RecipeRepository recipeRepository(Ref ref) {
  final networkRepository = ref.watch(networkRepositoryProvider);
  return RecipeRepository(networkRepository: networkRepository);
}

class RecipeRepository {
  final NetworkRepository _networkRepository;

  RecipeRepository({required NetworkRepository networkRepository})
    : _networkRepository = networkRepository;

  FutureEither<List<Recipe>> getRecipes({
    required int page,
    int limit = 10,
  }) async {
    final skip = (page - 1) * limit;

    final result = await _networkRepository.getRequest(
      url: RecipeEndpoints.getRecipes(limit: limit, skip: skip),
    );
    return result.fold(
      (failure) {
        return Left(failure);
      },
      (response) {
        print(response.data);
        final List<dynamic> recipeJsonList = response.data['recipes'];
        return Right(
          recipeJsonList
              .map((recipeJson) => Recipe.fromJson(recipeJson))
              .toList(),
        );
      },
    );
  }
}
