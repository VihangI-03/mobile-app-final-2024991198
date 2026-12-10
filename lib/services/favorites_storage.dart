import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

// FavoritesStorage saves complete recipes between app launches.
class FavoritesStorage {
  static const String _storageKey = 'bitebook_favorites';

  Future<List<Meal>> loadFavorites() async {
    final preferences = await SharedPreferences.getInstance();
    final savedMeals = preferences.getStringList(_storageKey) ?? [];
    final favorites = <Meal>[];

    for (final savedMeal in savedMeals) {
      final decoded = jsonDecode(savedMeal);
      if (decoded is Map<String, dynamic>) {
        favorites.add(Meal.fromSavedJson(decoded));
      }
    }
    return favorites;
  }

  Future<void> saveFavorite(Meal meal) async {
    final favorites = await loadFavorites();
    if (favorites.any((favorite) => favorite.id == meal.id)) {
      return;
    }
    favorites.add(meal);
    await _saveAll(favorites);
  }

  Future<void> removeFavorite(String mealId) async {
    final favorites = await loadFavorites();
    favorites.removeWhere((favorite) => favorite.id == mealId);
    await _saveAll(favorites);
  }

  Future<void> _saveAll(List<Meal> favorites) async {
    final preferences = await SharedPreferences.getInstance();
    final savedMeals = favorites
        .map((meal) => jsonEncode(meal.toJson()))
        .toList();
    await preferences.setStringList(_storageKey, savedMeals);
  }
}
