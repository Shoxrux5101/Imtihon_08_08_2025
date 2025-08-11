import 'package:flutter/material.dart';
import '../../../core/client.dart';
import '../../../data/models/home/recently_added_model.dart';

class RecentlyAddedViewModel extends ChangeNotifier {
  bool isLoadingRecently = true;
  String? error;
  List<RecentlyAddedModel> recently = [];

  RecentlyAddedViewModel() {
    fetchRecentlyAdded();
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

  Future<void> fetchRecentlyAdded() async {
    isLoadingRecently = true;
    notifyListeners();
    try {
      final response = await dio.get('/recipes/list?Limit=2&Descending=true');
      recently = (response.data as List)
          .map((e) => RecentlyAddedModel.fromJson(e))
          .toList();
      error = null;
    } catch (e) {
      error = e.toString();
    } finally {
      isLoadingRecently = false;
      notifyListeners();
    }
  }
}
