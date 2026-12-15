// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/queue_home_screen.dart';
import 'services/queue_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ClinicTokenQueueApp());
}

class ClinicTokenQueueApp extends StatelessWidget {
  const ClinicTokenQueueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clinic Token Queue',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: QueueHomeScreen(repository: ServerpodQueueRepository(client)),
    );
  }
}
