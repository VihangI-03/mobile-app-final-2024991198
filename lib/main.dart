import 'package:material_ui/material_ui.dart';

import 'screens/main_screen.dart';
import 'utilities/app_theme.dart';

void main() {
  runApp(const BiteBookApp());
}

// Builds the root MaterialApp and starts the main screen.
class BiteBookApp extends StatelessWidget {
  const BiteBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BiteBook',
      theme: AppTheme.light,
      home: const MainScreen(),
    );
  }
}
