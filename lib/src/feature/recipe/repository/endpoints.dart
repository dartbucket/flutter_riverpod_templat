import 'package:flutter_template/src/core/endpoints.dart';

class RecipeEndpoints {
  RecipeEndpoints._();

  static const _base = Endpoints.baseUrl;

  static String getRecipes({required int skip, int limit = 10}) =>
      "$_base/recipes?skip=$skip&limit=$limit";
}
