import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/events_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/events_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ClubEventsApp());
}

class ClubEventsApp extends StatelessWidget {
  const ClubEventsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Club Events',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SignInScreen(
        child: EventsHomeScreen(
          repository: ServerpodEventsRepository(client),
        ),
      ),
    );
  }
}
