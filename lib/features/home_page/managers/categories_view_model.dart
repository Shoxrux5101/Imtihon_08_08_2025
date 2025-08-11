import 'package:flutter/material.dart';
import 'package:untitled7/data/models/home/categories_model.dart';
import '../../../core/client.dart';

class CategoriesViewModel extends ChangeNotifier {
  CategoriesViewModel() {
    fetchCategories();
  }
  int? catId;
  String? error;
  bool isCategoriesLoading = true;
  List<CategoriesModel> categories = [];

  Future<void> fetchCategories() async {
    isCategoriesLoading = true;
    notifyListeners();
    try {
      final response = await dio.get('/categories/list');

      if (response.statusCode != 200) {
        error = response.data.toString();
      } else {
        categories = (response.data as List)
            .map((json) => CategoriesModel.fromJson(json))
            .toList();
        if (categories.isNotEmpty && catId == null){
          catId = categories.first.id;
        }
      }
    } catch (e) {
      error = e.toString();
    }

    isCategoriesLoading = false;
    notifyListeners();
  }

  void changeCategory(int newCatId) {
    catId = newCatId;
    notifyListeners();
  }
}
