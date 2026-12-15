// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/recipe_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/recipe_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const RecipeBoxApp());
}

class RecipeBoxApp extends StatelessWidget {
  const RecipeBoxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe Box',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: SignInScreen(
        child: RecipeHomeScreen(
          repository: ServerpodRecipeRepository(client),
          onSignOut: () => client.auth.signOutDevice(),
        ),
      ),
    );
  }
}
