import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

// MealListScreen shows meals returned for one selected category.
class MealListScreen extends StatefulWidget {
  const MealListScreen({
    super.key,
    required this.category,
    required this.mealApi,
    required this.favoritesStorage,
    required this.onFavoritesChanged,
  });

  final Category category;
  final MealApi mealApi;
  final FavoritesStorage favoritesStorage;
  final VoidCallback onFavoritesChanged;

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

// Loads recipes for one category and opens their full details.
class _MealListScreenState extends State<MealListScreen> {
  List<Meal> _meals = [];
  bool _isLoading = true;
  bool _isOpeningMeal = false;
  String? _error;
  String? _openError;
  Meal? _mealToRetry;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final meals = await widget.mealApi.fetchMealsByCategory(
        widget.category.name,
      );
      if (!mounted) return;
      setState(() {
        _meals = meals;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load meals. $error';
        _isLoading = false;
      });
    }
  }

  Future<void> _openMeal(Meal meal) async {
    setState(() {
      _isOpeningMeal = true;
      _openError = null;
      _mealToRetry = meal;
    });
    try {
      final fullMeal = await widget.mealApi.lookupMealById(meal.id);
      if (!mounted) return;
      setState(() {
        _isOpeningMeal = false;
        _mealToRetry = null;
      });
      await Navigator.push<void>(
        context,
        MaterialPageRoute<void>(
          builder: (context) => MealDetailScreen(
            meal: fullMeal,
            favoritesStorage: widget.favoritesStorage,
            onFavoritesChanged: widget.onFavoritesChanged,
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isOpeningMeal = false;
        _openError = 'Could not open this recipe. $error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name)),
      body: Column(
        children: [
          if (_isOpeningMeal) const LinearProgressIndicator(),
          if (_openError != null) _buildOpenError(),
          Expanded(child: _buildMealList()),
        ],
      ),
    );
  }

  // Shows the recipe list, loading spinner, or category error.
  Widget _buildMealList() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return ErrorView(message: _error!, onRetry: _loadMeals);
    }
    if (_meals.isEmpty) {
      return const Center(child: Text('No meals found in this category.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _meals.length,
      itemBuilder: (context, index) => MealCard(
        meal: _meals[index],
        // Opens the full recipe details.
        onTap: () => _openMeal(_meals[index]),
      ),
    );
  }

  // Shows an error when a recipe cannot be opened.
  Widget _buildOpenError() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Text(_openError!, textAlign: TextAlign.center),
          // Tries opening the same recipe again.
          TextButton(
            onPressed: _mealToRetry == null
                ? null
                : () => _openMeal(_mealToRetry!),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
