// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/flashcards_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/flashcards_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const FlashcardsSrsApp());
}

class FlashcardsSrsApp extends StatelessWidget {
  const FlashcardsSrsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flashcards SRS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: SignInScreen(
        child: FlashcardsHomeScreen(
          repository: ServerpodFlashcardsRepository(client),
          onSignOut: () => client.auth.signOutDevice(),
        ),
      ),
    );
  }
}
