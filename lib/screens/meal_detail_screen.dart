import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';

// MealDetailScreen displays recipe details and manages its favorite status.
class MealDetailScreen extends StatefulWidget {
  const MealDetailScreen({
    super.key,
    required this.meal,
    required this.favoritesStorage,
    required this.onFavoritesChanged,
  });

  final Meal meal;
  final FavoritesStorage favoritesStorage;
  final VoidCallback onFavoritesChanged;

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

// Checks and updates the saved status for the displayed recipe.
class _MealDetailScreenState extends State<MealDetailScreen> {
  bool _isFavorite = false;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadFavoriteStatus();
  }

  Future<void> _loadFavoriteStatus() async {
    try {
      final favorites = await widget.favoritesStorage.loadFavorites();
      if (!mounted) return;
      setState(() {
        _isFavorite = favorites.any((meal) => meal.id == widget.meal.id);
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load saved recipes. $error';
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    try {
      if (_isFavorite) {
        await widget.favoritesStorage.removeFavorite(widget.meal.id);
      } else {
        await widget.favoritesStorage.saveFavorite(widget.meal);
      }
      if (!mounted) return;
      setState(() {
        _isFavorite = !_isFavorite;
        _error = null;
      });
      widget.onFavoritesChanged();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not update favorites. $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipe')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          _buildMealPhoto(),
          _buildTitleRow(),
          if (_error != null) _buildFavoriteError(),
          _buildMealOrigin(),
          const SizedBox(height: 22),
          _buildIngredients(),
          const SizedBox(height: 8),
          _buildInstructions(),
        ],
      ),
    );
  }

  // Shows the recipe image at the top of the page.
  Widget _buildMealPhoto() {
    return AspectRatio(
      aspectRatio: 1.35,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(18)),
        child: Image.network(
          widget.meal.thumbnail,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              const Center(child: Icon(Icons.restaurant, size: 64)),
        ),
      ),
    );
  }

  // Shows the recipe name and favorite button.
  Widget _buildTitleRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 12, 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              widget.meal.name,
              softWrap: true,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: const Color(0xFF2C1810),
                fontSize: 28,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          // Saves or removes this recipe from Favorites.
          IconButton(
            onPressed: _isLoading ? null : _toggleFavorite,
            tooltip: _isFavorite ? 'Remove favorite' : 'Add favorite',
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : null,
            ),
          ),
        ],
      ),
    );
  }

  // Shows the favorite storage error and allows another attempt.
  Widget _buildFavoriteError() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
          // Reloads the saved status.
          TextButton(
            onPressed: _loadFavoriteStatus,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  // Shows the recipe category and cuisine when either is available.
  Widget _buildMealOrigin() {
    final mealOrigin = [
      if (widget.meal.category.isNotEmpty) widget.meal.category,
      if (widget.meal.area.isNotEmpty) widget.meal.area,
    ].join(' • ');
    if (mealOrigin.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFF7E8C3),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          mealOrigin,
          style: Theme.of(context).textTheme.labelLarge
              ?.copyWith(color: Theme.of(context).colorScheme.primary),
        ),
      ),
    );
  }

  // Lists each ingredient and its measurement.
  Widget _buildIngredients() {
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _SectionTitle(title: 'Ingredients'),
        if (widget.meal.ingredients.isEmpty)
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 10, 20, 14),
            child: Text('No ingredients listed.'),
          )
        else
          ...widget.meal.ingredients.map((ingredient) {
            final separatorIndex = ingredient.indexOf(' - ');
            final name = separatorIndex < 0
                ? ingredient
                : ingredient.substring(0, separatorIndex);
            final measure = separatorIndex < 0
                ? ''
                : ingredient.substring(separatorIndex + 3);

            return Padding(
              padding: const EdgeInsets.fromLTRB(22, 7, 20, 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7, right: 12),
                    child: Icon(Icons.circle, size: 9, color: colors.primary),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: const Color(0xFF2C1810),
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        if (measure.isNotEmpty)
                          Text(
                            measure,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: const Color(0xFF6D4C3D)),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  // Shows the cooking steps, keeping paragraphs easy to read.
  Widget _buildInstructions() {
    final instructions = widget.meal.instructions
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .split('\n')
        .map((paragraph) => paragraph.trim())
        .where((paragraph) => paragraph.isNotEmpty)
        .join('\n\n');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _SectionTitle(title: 'Instructions'),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
          child: Text(
            instructions.isEmpty ? 'No instructions listed.' : instructions,
            style: Theme.of(context).textTheme.bodyLarge
                ?.copyWith(color: const Color(0xFF2E1A12), height: 1.5),
          ),
        ),
      ],
    );
  }
}

// Keeps the recipe detail headings consistent.
class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 10, 20, 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF7E8C3),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
        border: const Border(
          left: BorderSide(color: Color(0xFF8C4A27), width: 4),
        ),
      ),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: const Color(0xFF8C4A27),
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
