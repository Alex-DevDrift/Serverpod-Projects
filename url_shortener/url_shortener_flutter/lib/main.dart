import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/links_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/links_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const UrlShortenerApp());
}

class UrlShortenerApp extends StatelessWidget {
  const UrlShortenerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'URL Shortener',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SignInScreen(
        child: LinksHomeScreen(
          repository: ServerpodLinksRepository(client),
        ),
      ),
    );
  }
}
