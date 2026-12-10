import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

// Handles all HTTP requests to TheMealDB API in one place.
class MealApi {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Loads all meal categories for the Home screen.
  Future<List<Category>> fetchCategories() async {
    final items = await _fetchList(
      '$_baseUrl/categories.php',
      listKey: 'categories',
    );
    return items.map(Category.fromJson).toList();
  }

  // Loads meals inside a selected category.
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final uri = Uri.parse('$_baseUrl/filter.php')
        .replace(queryParameters: {'c': category});
    final items = await _fetchList(uri.toString());
    return items.map(Meal.fromJson).toList();
  }

  // Loads full details (ingredients, instructions, area) for one meal.
  Future<Meal> lookupMealById(String id) async {
    final uri = Uri.parse('$_baseUrl/lookup.php')
        .replace(queryParameters: {'i': id});
    final items = await _fetchList(uri.toString());
    if (items.isEmpty) {
      throw Exception('Recipe not found.');
    }
    return Meal.fromJson(items.first);
  }

  // Searches meals by name for the Search screen.
  Future<List<Meal>> searchMeals(String query) async {
    final uri = Uri.parse('$_baseUrl/search.php')
        .replace(queryParameters: {'s': query});
    final items = await _fetchList(uri.toString());
    return items.map(Meal.fromJson).toList();
  }

  // Shared helper that checks HTTP status, decodes JSON, and handles null lists.
  Future<List<Map<String, dynamic>>> _fetchList(
    String url, {
    String listKey = 'meals',
  }) async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode != 200) {
      throw Exception('Could not load data (status ${response.statusCode}).');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Unexpected response format.');
    }

    // TheMealDB returns null when no results match (such as an empty search).
    final results = decoded[listKey];
    if (results == null) {
      return [];
    }
    if (results is! List) {
      throw const FormatException('Expected a list in API response.');
    }

    return results.whereType<Map<String, dynamic>>().toList();
  }
}
