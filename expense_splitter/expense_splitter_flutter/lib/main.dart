import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/expense_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/expense_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ExpenseSplitterApp());
}

class ExpenseSplitterApp extends StatelessWidget {
  const ExpenseSplitterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Splitter',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SignInScreen(
        child: ExpenseHomeScreen(
          repository: ServerpodExpenseRepository(client),
        ),
      ),
    );
  }
}
