import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/library_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/library_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const LibraryLendingApp());
}

class LibraryLendingApp extends StatelessWidget {
  const LibraryLendingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Library Lending',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SignInScreen(
        child: LibraryHomeScreen(
          repository: ServerpodLibraryRepository(client),
        ),
      ),
    );
  }
}
