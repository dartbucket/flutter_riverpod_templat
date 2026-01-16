import 'package:flutter_template/src/feature/recipe/view/recipe_list_page.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter goRouter(Ref ref) => GoRouter(
  initialLocation: RecipeListPage.routePath,
  routes: [
    GoRoute(
      path: RecipeListPage.routePath,
      builder: (context, state) => const RecipeListPage(),
    ),
  ],
);
