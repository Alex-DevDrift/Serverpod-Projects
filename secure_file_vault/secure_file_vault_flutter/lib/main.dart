import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/sign_in_screen.dart';
import 'screens/vault_home_screen.dart';
import 'services/vault_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const SecureFileVaultApp());
}

class SecureFileVaultApp extends StatelessWidget {
  const SecureFileVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'File Vault',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SignInScreen(
        child: VaultHomeScreen(
          repository: ServerpodVaultRepository(client),
        ),
      ),
    );
  }
}
