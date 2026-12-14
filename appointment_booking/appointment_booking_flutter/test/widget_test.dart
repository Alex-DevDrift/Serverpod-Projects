import 'package:appointment_booking/screens/booking_home_screen.dart';
import 'package:appointment_booking/services/booking_repository.dart';
import 'package:appointment_booking/theme/app_theme.dart';
import 'package:appointment_booking_client/appointment_booking_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeBookingRepository implements BookingRepository {
  bool _booked = false;

  @override
  Future<void> signOut() async {}
  @override
  Future<List<Provider>> listProviders() async => [
        Provider(
          id: 1,
          userId: 'p1',
          displayName: 'Advisor 101',
          specialty: 'Academic Advising',
          locationZone: 'Room 202',
          createdAt: DateTime.utc(2026, 1, 1),
        ),
      ];
  @override
  Future<Provider> upsertProvider(String name, String specialty, String zone) async =>
      throw UnimplementedError();
  @override
  Future<AvailabilityRule> addRule(int weekday, int startMin, int endMin, int slotMin) async =>
      throw UnimplementedError();
  @override
  Future<List<TimeSlot>> slots(int providerId, String dateYmd) async {
    final s = DateTime.now().toUtc().add(const Duration(days: 1));
    return [
      TimeSlot(
        startsAt: s,
        endsAt: s.add(const Duration(minutes: 30)),
        available: !_booked,
      ),
    ];
  }

  @override
  Future<Appointment> book(int providerId, DateTime startsAt, DateTime endsAt, {String notes = ''}) async {
    _booked = true;
    return Appointment(
      id: 1,
      providerId: providerId,
      userId: 'u1',
      startsAt: startsAt,
      endsAt: endsAt,
      status: 'booked',
      notes: notes,
      createdAt: DateTime.now().toUtc(),
      updatedAt: DateTime.now().toUtc(),
    );
  }

  @override
  Future<Appointment> cancel(int appointmentId) async => throw UnimplementedError();
  @override
  Future<List<Appointment>> myAppointments() async => [];
  @override
  Future<List<Appointment>> providerSchedule() async => [];
  @override
  Future<List<AppointmentReminder>> listReminders() async => [];
  @override
  Future<bool> dismissReminder(int reminderId) async => true;
}

void main() {
  testWidgets('View provider slots and book appointment', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: BookingHomeScreen(repository: FakeBookingRepository()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Advisor 101'), findsOneWidget);
    await tester.tap(find.text('View Slots'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Book'));
    await tester.pumpAndSettle();

    expect(find.text('Advisor 101'), findsOneWidget);
  });
}
