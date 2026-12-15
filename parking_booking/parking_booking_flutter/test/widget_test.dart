import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parking_booking/screens/parking_home_screen.dart';
import 'package:parking_booking/services/parking_repository.dart';
import 'package:parking_booking/theme/app_theme.dart';
import 'package:parking_booking_client/parking_booking_client.dart';

class _FakeParkingRepository implements ParkingRepository {
  final List<Booking> _bookings = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<List<ParkingSlot>> listSlots({String? zone}) async => [
        ParkingSlot(
          id: 1,
          code: 'A-01',
          zone: 'Zone A',
          isActive: true,
          createdAt: DateTime.utc(2026, 1, 1),
        ),
      ];

  @override
  Future<Booking> bookSlot({
    required int slotId,
    required String vehiclePlate,
    required DateTime startAt,
    required DateTime endAt,
  }) async {
    final b = Booking(
      id: _bookings.length + 1,
      slotId: slotId,
      userId: _userId,
      slotCode: 'A-01',
      vehiclePlate: vehiclePlate,
      startAt: startAt,
      endAt: endAt,
      status: 'booked',
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _bookings.add(b);
    return b;
  }

  @override
  Future<Booking> cancelBooking(int bookingId) async {
    final idx = _bookings.indexWhere((b) => b.id == bookingId);
    _bookings[idx] = _bookings[idx].copyWith(status: 'cancelled');
    return _bookings[idx];
  }

  @override
  Future<List<Booking>> myBookings() async => List.of(_bookings);
}

void main() {
  testWidgets('Book parking slot and cancel it', (tester) async {
    final repo = _FakeParkingRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: ParkingHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Book 2h'));
    await tester.pumpAndSettle();
    expect(find.text('A-01 • VEH-104'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('CANCELLED'), findsOneWidget);
  });
}
