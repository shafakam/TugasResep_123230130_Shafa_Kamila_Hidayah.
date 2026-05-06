import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:masakin/model/meal_model.dart';

class ApiService {
  static const _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<MealSummary>> fetchMeals({String category = 'Chicken'}) async {
    final uri = Uri.parse('$_baseUrl/filter.php?c=$category');
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil resep.');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final meals = data['meals'] as List<dynamic>? ?? [];
    return meals
        .map((meal) => MealSummary.fromJson(meal as Map<String, dynamic>))
        .toList();
  }

  Future<MealDetail> fetchMealDetail(String id) async {
    final uri = Uri.parse('$_baseUrl/lookup.php?i=$id');
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil detail resep.');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final meals = data['meals'] as List<dynamic>? ?? [];
    if (meals.isEmpty) {
      throw Exception('Resep tidak ditemukan.');
    }
    return MealDetail.fromJson(meals.first as Map<String, dynamic>);
  }
}
