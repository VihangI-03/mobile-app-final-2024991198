import 'package:material_ui/material_ui.dart';

import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import 'about_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'search_screen.dart';

// Holds the three tabs and shared app services.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

// Keeps the selected tab and services alive while users move around.
class _MainScreenState extends State<MainScreen> {
  final MealApi _mealApi = MealApi();
  final FavoritesStorage _favoritesStorage = FavoritesStorage();
  int _selectedIndex = 0;

  // Refreshes Favorites after a recipe is added or removed.
  void _refreshFavorites() {
    if (_selectedIndex == 2) {
      setState(() {});
    }
  }

  // Opens the student and app information dialog.
  void _showAbout() {
    showDialog<void>(
      context: context,
      builder: (context) => const AboutScreen(),
    );
  }

  // Creates the three pages shown by the indexed stack.
  List<Widget> _buildPages() {
    return [
      HomeScreen(
        mealApi: _mealApi,
        favoritesStorage: _favoritesStorage,
        onFavoritesChanged: _refreshFavorites,
      ),
      SearchScreen(
        mealApi: _mealApi,
        favoritesStorage: _favoritesStorage,
        onFavoritesChanged: _refreshFavorites,
      ),
      FavoritesScreen(
        favoritesStorage: _favoritesStorage,
        onFavoritesChanged: _refreshFavorites,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The app bar keeps the title and About shortcut visible on every tab.
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.menu_book_rounded, size: 23),
            SizedBox(width: 8),
            Text(
              'BiteBook',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
              ),
            ),
          ],
        ),
        actions: [
          // Opens the About information.
          IconButton(
            onPressed: _showAbout,
            tooltip: 'About BiteBook',
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: _buildPages()),
      // Switches between Home, Search, and Favorites.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        // Changes the selected tab.
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
