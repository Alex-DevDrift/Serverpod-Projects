// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'data/notes_repository.dart';
import 'screens/notes_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const AiNotesSearchApp());
}

class AiNotesSearchApp extends StatelessWidget {
  const AiNotesSearchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Notes Search',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: SignInScreen(
        child: NotesHomeScreen(
          repository: ServerpodNotesRepository(client),
          onSignOut: () => client.auth.signOutDevice(),
        ),
      ),
    );
  }
}
