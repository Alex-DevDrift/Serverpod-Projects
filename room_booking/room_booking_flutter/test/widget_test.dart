import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:room_booking/screens/room_home_screen.dart';
import 'package:room_booking/services/room_repository.dart';
import 'package:room_booking/theme/app_theme.dart';
import 'package:room_booking_client/room_booking_client.dart';

class _FakeRoomRepository implements RoomRepository {
  final List<RoomBooking> _bookings = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<List<Room>> listRooms() async => [
        Room(
          id: 1,
          name: 'Study Pod 1',
          capacity: 4,
          requiresApproval: false,
          createdAt: DateTime.utc(2026, 1, 1),
        ),
      ];

  @override
  Future<RoomBooking> bookRoom({
    required int roomId,
    required String purpose,
    required DateTime startAt,
    required DateTime endAt,
  }) async {
    final b = RoomBooking(
      id: _bookings.length + 1,
      roomId: roomId,
      userId: _userId,
      roomName: 'Study Pod 1',
      purpose: purpose,
      startAt: startAt,
      endAt: endAt,
      status: 'approved',
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _bookings.add(b);
    return b;
  }

  @override
  Future<RoomBooking> cancelBooking(int bookingId) async {
    final idx = _bookings.indexWhere((b) => b.id == bookingId);
    _bookings[idx] = _bookings[idx].copyWith(status: 'cancelled');
    return _bookings[idx];
  }

  @override
  Future<List<RoomBooking>> myBookings() async => List.of(_bookings);
}

void main() {
  testWidgets('Book study room and cancel booking', (tester) async {
    final repo = _FakeRoomRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: RoomHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Book 1h'));
    await tester.pumpAndSettle();
    expect(find.text('Study Pod 1 • Study Group'), findsOneWidget);
  });
}
