import 'package:flutter/material.dart';
import '../../../core/client.dart';
import '../../../data/models/home/trending_recipe_model.dart';

class TrendingRecipeViewModel extends ChangeNotifier {
  TrendingRecipeViewModel();

  String? error;
  bool isTrendingLoading = true;
  TrendingRecipeModel? trendingRecipes ;

  final Set<int> likedItems = {};
  void toggleLike(int id) {
    if (likedItems.contains(id)) {
      likedItems.remove(id);
    } else {
      likedItems.add(id);
    }
    notifyListeners();
  }

  Future<void> fetchTrendingRecipes() async {
    isTrendingLoading = true;
    notifyListeners();
    try {
      final response = await dio.get('/recipes/trending-recipe');
      if (response.statusCode == 200) {

        trendingRecipes = TrendingRecipeModel.fromJson(response.data);
      } else {
        error = response.data.toString();
      }
    } catch (e) {
      error = e.toString();
    }
    isTrendingLoading = false;
    notifyListeners();
  }
}
