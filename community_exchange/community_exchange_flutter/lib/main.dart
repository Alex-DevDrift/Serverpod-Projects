import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/exchange_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/exchange_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const CommunityExchangeApp());
}

class CommunityExchangeApp extends StatelessWidget {
  const CommunityExchangeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Community Exchange',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SignInScreen(
        child: ExchangeHomeScreen(
          repository: ServerpodExchangeRepository(client),
        ),
      ),
    );
  }
}
