import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/habit_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/habit_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const HabitTrackerApp());
}

class HabitTrackerApp extends StatelessWidget {
  const HabitTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habit Tracker',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SignInScreen(
        child: HabitHomeScreen(
          repository: ServerpodHabitRepository(client),
        ),
      ),
    );
  }
}
