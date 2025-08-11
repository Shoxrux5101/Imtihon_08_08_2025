import 'package:flutter/material.dart';
import 'package:untitled7/data/models/home/top_chef_model.dart';

import '../../../core/client.dart';

class TopChefViewModel extends ChangeNotifier {
  List<TopChefModel> chefs = [];
  bool isLoadingTopChef = false;
  String? error;

  Future<void> fetchTopChef(List<dynamic> jsonData) async {
      isLoadingTopChef = true;
      notifyListeners();
    try {
      final response = await dio.get('/auth/top-chefs?Limit=4');

      if (response.statusCode != 200) {
        error = response.data.toString();
      } else {
        chefs = (response.data as List)
            .map((json) => TopChefModel.fromJson(json))
            .toList();
      }
      isLoadingTopChef = false;
      notifyListeners();
    } catch (e) {
      error = e.toString();
      isLoadingTopChef = false;
      notifyListeners();
    }
  }
}
