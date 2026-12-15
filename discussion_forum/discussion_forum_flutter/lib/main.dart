// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/forum_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/forum_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const DiscussionForumApp());
}

class DiscussionForumApp extends StatelessWidget {
  const DiscussionForumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Discussion Forum',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: SignInScreen(
        child: ForumHomeScreen(
          repository: ServerpodForumRepository(client),
          onSignOut: () => client.auth.signOutDevice(),
        ),
      ),
    );
  }
}
