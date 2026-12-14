import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/poll_screens.dart';
import 'services/poll_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const LivePollApp());
}

class LivePollApp extends StatelessWidget {
  const LivePollApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Live Poll',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: PollHomeScreen(
        repository: ServerpodPollRepository(client),
      ),
    );
  }
}
