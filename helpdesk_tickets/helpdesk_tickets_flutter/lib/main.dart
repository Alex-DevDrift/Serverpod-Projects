import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/sign_in_screen.dart';
import 'screens/tickets_home_screen.dart';
import 'services/tickets_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const HelpdeskTicketsApp());
}

class HelpdeskTicketsApp extends StatelessWidget {
  const HelpdeskTicketsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Helpdesk Tickets',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SignInScreen(
        child: TicketsHomeScreen(
          repository: ServerpodTicketsRepository(client),
        ),
      ),
    );
  }
}
