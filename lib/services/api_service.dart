import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class ApiService {
  static const String _base = 'https://www.themealdb.com/api/json/v1/1';

  // Helper: call the URL and return decoded JSON. Throws on failure.
  static Future<Map<String, dynamic>> _get(String path) async {
    final response = await http.get(Uri.parse('$_base/$path'));
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  static Future<List<Category>> getCategories() async {
    final data = await _get('categories.php');
    final list = data['categories'] as List;
    return list.map((e) => Category.fromJson(e)).toList();
  }

  static Future<List<Meal>> getMealsByCategory(String category) async {
    final data = await _get('filter.php?c=$category');
    final list = (data['meals'] ?? []) as List;
    return list.map((e) => Meal.fromJson(e)).toList();
  }

  static Future<MealDetail> getMealDetail(String id) async {
    final data = await _get('lookup.php?i=$id');
    final list = data['meals'] as List?;
    if (list == null || list.isEmpty) {
      throw Exception('Meal not found');
    }
    return MealDetail.fromJson(list[0]);
  }

  static Future<List<Meal>> searchMeals(String query) async {
    final data = await _get('search.php?s=$query');
    // When nothing matches, the API returns "meals": null
    final list = (data['meals'] ?? []) as List;
    return list.map((e) => Meal.fromJson(e)).toList();
  }
}
