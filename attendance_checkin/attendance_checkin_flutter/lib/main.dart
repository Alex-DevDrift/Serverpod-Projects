import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/attendance_home_screen.dart';
import 'services/attendance_repository.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const AttendanceCheckInApp());
}

class AttendanceCheckInApp extends StatelessWidget {
  const AttendanceCheckInApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Attendance Check-In',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: AttendanceEntryScreen(
        repository: ServerpodAttendanceRepository(client),
      ),
    );
  }
}
