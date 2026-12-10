import 'package:material_ui/material_ui.dart';

// Shows BiteBook and student information in a small dialog.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('About BiteBook'),
      content: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Shows the bundled profile portrait.
          CircleAvatar(
            radius: 46,
            child: ClipOval(
              child: Image(
                image: AssetImage('assets/images/profile_portrait.png'),
                width: 92,
                height: 92,
                fit: BoxFit.cover,
                semanticLabel: 'Profile portrait illustration',
              ),
            ),
          ),
          SizedBox(height: 16),
          // Lists the student details for the coursework submission.
          Text('Name: Vihangi Vithanachchi'),
          Text('Student ID: 2024991198'),
        ],
      ),
      actions: [
        // Closes the About dialog.
        TextButton(
          onPressed: Navigator.of(context).pop,
          child: const Text('Close'),
        ),
      ],
    );
  }
}
