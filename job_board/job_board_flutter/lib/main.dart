import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/job_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/job_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const JobBoardApp());
}

class JobBoardApp extends StatelessWidget {
  const JobBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Job Board',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SignInScreen(
        child: JobHomeScreen(
          repository: ServerpodJobRepository(client),
        ),
      ),
    );
  }
}
