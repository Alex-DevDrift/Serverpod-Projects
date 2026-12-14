import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/kanban_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/kanban_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const TeamKanbanApp());
}

class TeamKanbanApp extends StatelessWidget {
  const TeamKanbanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Team Kanban',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SignInScreen(
        child: KanbanHomeScreen(
          repository: ServerpodKanbanRepository(client),
        ),
      ),
    );
  }
}
