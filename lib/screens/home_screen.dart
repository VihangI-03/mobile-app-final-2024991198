import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';
import 'meal_list_screen.dart';

// Displays the grid of meal categories on the Home tab.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.mealApi,
    required this.favoritesStorage,
    required this.onFavoritesChanged,
  });

  final MealApi mealApi;
  final FavoritesStorage favoritesStorage;
  final VoidCallback onFavoritesChanged;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// Loads categories and remembers the result while the Home tab is open.
class _HomeScreenState extends State<HomeScreen> {
  List<Category> _categories = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  // Fetches categories from TheMealDB and updates loading/error states.
  Future<void> _loadCategories() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final categories = await widget.mealApi.fetchCategories();
      if (!mounted) return;
      setState(() {
        _categories = categories;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load categories. $error';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return ErrorView(message: _error!, onRetry: _loadCategories);
    }
    if (_categories.isEmpty) {
      return const Center(child: Text('No categories found.'));
    }

    // Displays the categories in a two-column grid.
    return GridView.builder(
      padding: const EdgeInsets.all(14),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.9,
      ),
      itemCount: _categories.length,
      itemBuilder: (context, index) {
        return _buildCategoryCard(context, _categories[index]);
      },
    );
  }

  // Builds one category card and opens its meal list when tapped.
  Widget _buildCategoryCard(BuildContext context, Category category) {
    return Card(
      clipBehavior: Clip.antiAlias,
      // Opens the recipes for this category.
      child: InkWell(
        onTap: () => Navigator.push<void>(
          context,
          MaterialPageRoute<void>(
            builder: (context) => MealListScreen(
              category: category,
              mealApi: widget.mealApi,
              favoritesStorage: widget.favoritesStorage,
              onFavoritesChanged: widget.onFavoritesChanged,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.network(
                category.thumbnail,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Center(child: Icon(Icons.restaurant, size: 42)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                category.name,
                textAlign: TextAlign.center,
                softWrap: true,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: const Color(0xFF2C1810),
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
