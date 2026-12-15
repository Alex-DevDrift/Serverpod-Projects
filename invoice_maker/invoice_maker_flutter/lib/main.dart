// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/invoice_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/invoice_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const InvoiceMakerApp());
}

class InvoiceMakerApp extends StatelessWidget {
  const InvoiceMakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Invoice Maker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: SignInScreen(
        child: InvoiceHomeScreen(
          repository: ServerpodInvoiceRepository(client),
          onSignOut: () => client.auth.signOutDevice(),
        ),
      ),
    );
  }
}
