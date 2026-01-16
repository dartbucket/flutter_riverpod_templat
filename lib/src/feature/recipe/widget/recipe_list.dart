import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/src/feature/recipe/controller/recipe_list_controller.dart';
import 'package:flutter_template/src/feature/recipe/widget/recipe_list_tile.dart';

class RecipeList extends ConsumerWidget {
  const RecipeList({super.key, required this.controller});

  final ScrollController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(recipeListControllerProvider);

    if (state.loading && state.recipes.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorMessage != null && state.recipes.isEmpty) {
      return Center(
        child: Column(
          children: [
            Text(state.errorMessage!),
            _buildRetry(ref.read(recipeListControllerProvider.notifier).retry),
          ],
        ),
      );
    }
    return ListView.builder(
      controller: controller,
      itemCount: state.recipes.length + 1,
      itemBuilder: (context, index) {
        if (index == state.recipes.length) {
          if (state.maxLoaded) {
            return SizedBox(
              height: 150,
              child: const Center(child: Text('No more recipes')),
            );
          }

          if (state.loading) {
            return SizedBox(
              height: 150,
              child: const Center(child: CircularProgressIndicator()),
            );
          }
          if (state.errorMessage != null) {
            return Center(
              child: Column(
                children: [
                  Text(state.errorMessage!),
                  _buildRetry(
                    ref.read(recipeListControllerProvider.notifier).retry,
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        }

        final recipe = state.recipes[index];
        return RecipeListTile(recipe: recipe);
      },
    );
  }

  Widget _buildRetry(VoidCallback onRetry) {
    return Center(
      child: TextButton(onPressed: onRetry, child: const Text('Retry')),
    );
  }
}
