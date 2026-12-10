import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

// SearchScreen searches recipes by name when the user submits a query.
class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.mealApi,
    required this.favoritesStorage,
    required this.onFavoritesChanged,
  });

  final MealApi mealApi;
  final FavoritesStorage favoritesStorage;
  final VoidCallback onFavoritesChanged;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

// Holds the search input, results, and errors for the Search tab.
class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Meal> _meals = [];
  bool _isLoading = false;
  bool _hasSearched = false;
  String? _error;
  Meal? _mealToRetry;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _searchMeals() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      setState(() {
        _meals = [];
        _hasSearched = true;
        _error = null;
      });
      return;
    }
    setState(() {
      _isLoading = true;
      _hasSearched = true;
      _error = null;
      _mealToRetry = null;
    });
    try {
      final meals = await widget.mealApi.searchMeals(query);
      if (!mounted) return;
      setState(() {
        _meals = meals;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not search recipes. $error';
        _isLoading = false;
      });
    }
  }

  Future<void> _openMeal(Meal meal) async {
    setState(() {
      _isLoading = true;
      _error = null;
      _mealToRetry = meal;
    });
    try {
      final fullMeal = await widget.mealApi.lookupMealById(meal.id);
      if (!mounted) return;
      setState(() {
        _isLoading = false;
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
        _isLoading = false;
        _error = 'Could not open this recipe. $error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Lets users enter a meal name and submit a search.
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: TextField(
            controller: _searchController,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _searchMeals(),
            decoration: InputDecoration(
              hintText: 'Search meals',
              prefixIcon: const Icon(Icons.search),
              // Starts a search with the text in the field.
              suffixIcon: IconButton(
                onPressed: _searchMeals,
                tooltip: 'Search',
                icon: const Icon(Icons.arrow_forward),
              ),
              border: const OutlineInputBorder(),
            ),
          ),
        ),
        // Shows a progress indicator, message, or matching recipes.
        Expanded(child: _buildSearchResults()),
      ],
    );
  }

  // Builds the content below the search field.
  Widget _buildSearchResults() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return ErrorView(
        message: _error!,
        onRetry: _mealToRetry == null
            ? _searchMeals
            : () => _openMeal(_mealToRetry!),
      );
    }
    if (!_hasSearched) {
      return const Center(child: Text('Search for a meal by name.'));
    }
    if (_meals.isEmpty) {
      return const Center(child: Text('No meals found.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 8),
      itemCount: _meals.length,
      itemBuilder: (context, index) =>
          MealCard(meal: _meals[index], onTap: () => _openMeal(_meals[index])),
    );
  }
}
