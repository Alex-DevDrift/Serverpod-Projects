// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/chat_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/chat_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const TeamChatApp());
}

class TeamChatApp extends StatelessWidget {
  const TeamChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Team Chat',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: SignInScreen(
        child: ChatHomeScreen(
          repository: ServerpodChatRepository(client),
          onSignOut: () => client.auth.signOutDevice(),
        ),
      ),
    );
  }
}
