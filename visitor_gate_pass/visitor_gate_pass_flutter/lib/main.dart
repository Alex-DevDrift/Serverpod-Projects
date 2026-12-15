// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/gate_pass_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/pass_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const VisitorGatePassApp());
}

class VisitorGatePassApp extends StatelessWidget {
  const VisitorGatePassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Visitor Gate Pass',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: SignInScreen(
        child: GatePassHomeScreen(
          repository: ServerpodPassRepository(client),
          onSignOut: () => client.auth.signOutDevice(),
        ),
      ),
    );
  }
}
