import 'package:flutter/material.dart';
import '../../../core/client.dart';
import '../../../data/models/home/your_recipe_model.dart';

class YourRecipeViewModel extends ChangeNotifier {
  bool isYourRecipeLoading = true;
  String? error;
  List<YourRecipeModel> recipes = [];

  YourRecipeViewModel() {
    fetchYourRecipes();
  }
  final Set<int> likedItems = {};

  void toggleLike(int id) {
    if (likedItems.contains(id)) {
      likedItems.remove(id);
    } else {
      likedItems.add(id);
    }
    notifyListeners();
  }
  Future<void> fetchYourRecipes() async {
    isYourRecipeLoading = true;
    notifyListeners();
    try {
      final response = await dio.get('/recipes/list?Limit=2');

      if (response.statusCode != 200) {
        error = response.data.toString();
      } else {
        recipes = (response.data as List)
            .map((json) => YourRecipeModel.fromJson(json))
            .toList();
      }

    } catch (e) {
      error = e.toString();
    }
    isYourRecipeLoading = false;
    notifyListeners();
  }
}
