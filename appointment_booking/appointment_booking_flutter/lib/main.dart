import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/booking_home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/booking_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const AppointmentBookingApp());
}

class AppointmentBookingApp extends StatelessWidget {
  const AppointmentBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Appointment Booking',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SignInScreen(
        child: BookingHomeScreen(
          repository: ServerpodBookingRepository(client),
        ),
      ),
    );
  }
}
