// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/quiz_home_screen.dart';
import 'services/game_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const QuizBattleApp());
}

class QuizBattleApp extends StatelessWidget {
  const QuizBattleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz Battle',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: QuizHomeScreen(repository: ServerpodGameRepository(client)),
    );
  }
}
