// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/forms_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/form_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const SurveyFormsApp());
}

class SurveyFormsApp extends StatelessWidget {
  const SurveyFormsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Survey Forms',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: SignInScreen(
        child: FormsHomeScreen(
          repository: ServerpodFormRepository(client),
          onSignOut: () => client.auth.signOutDevice(),
        ),
      ),
    );
  }
}
