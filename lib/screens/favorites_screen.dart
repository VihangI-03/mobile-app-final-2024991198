import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

// FavoritesScreen loads locally saved recipes when it becomes visible.
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({
    super.key,
    required this.favoritesStorage,
    required this.onFavoritesChanged,
  });

  final FavoritesStorage favoritesStorage;
  final VoidCallback onFavoritesChanged;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

// Reads saved recipes and refreshes the list when the tab is rebuilt.
class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Meal> _favorites = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  @override
  void didUpdateWidget(covariant FavoritesScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _loadFavorites();
    });
  }

  Future<void> _loadFavorites() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final favorites = await widget.favoritesStorage.loadFavorites();
      if (!mounted) return;
      setState(() {
        _favorites = favorites;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load favorites. $error';
        _isLoading = false;
      });
    }
  }

  Future<void> _openMeal(Meal meal) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (context) => MealDetailScreen(
          meal: meal,
          favoritesStorage: widget.favoritesStorage,
          onFavoritesChanged: widget.onFavoritesChanged,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return ErrorView(message: _error!, onRetry: _loadFavorites);
    }
    if (_favorites.isEmpty) {
      return const Center(child: Text('No favorite meals saved yet.'));
    }

    // Lists the recipes saved on this device.
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _favorites.length,
      // Opens a saved recipe.
      itemBuilder: (context, index) => MealCard(
        meal: _favorites[index],
        onTap: () => _openMeal(_favorites[index]),
      ),
    );
  }
}
