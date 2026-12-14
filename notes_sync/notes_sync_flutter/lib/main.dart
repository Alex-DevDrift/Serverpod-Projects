import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/notes_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/notes_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const NotesSyncApp());
}

class NotesSyncApp extends StatelessWidget {
  const NotesSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes Sync',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SignInScreen(
        child: NotesHomeScreen(
          repository: ServerpodNotesRepository(client),
        ),
      ),
    );
  }
}
