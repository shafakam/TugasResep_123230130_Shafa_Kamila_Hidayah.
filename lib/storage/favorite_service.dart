import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:masakin/model/meal_model.dart';

class FavoriteService {
  static const boxName = 'favorites';

  Box get _box => Hive.box(boxName);

  bool isFavorite(String mealId) => _box.containsKey(mealId);

  List<MealSummary> getFavorites() {
    return _box.values
        .whereType<Map>()
        .map((meal) => MealSummary.fromJson(Map<String, dynamic>.from(meal)))
        .toList();
  }

  Future<void> addFavorite(MealSummary meal) async {
    await _box.put(meal.id, meal.toJson());
  }

  Future<void> removeFavorite(String mealId) async {
    await _box.delete(mealId);
  }

  Future<void> toggleFavorite(MealSummary meal) async {
    if (isFavorite(meal.id)) {
      await removeFavorite(meal.id);
    } else {
      await addFavorite(meal);
    }
  }

  ValueListenable<Box> listenable() => _box.listenable();
}
