import 'package:campus_shuttle_board/screens/shuttle_home_screen.dart';
import 'package:campus_shuttle_board/services/shuttle_repository.dart';
import 'package:campus_shuttle_board/theme/app_theme.dart';
import 'package:campus_shuttle_board_client/campus_shuttle_board_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeShuttleRepository implements ShuttleRepository {
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
  String _status = 'on_time';

  @override
  Future<ShuttleOperator> ensureUser() async => ShuttleOperator(
        id: 1,
        authUserId: _userId,
        role: 'operator',
        createdAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<List<ShuttleBoardRow>> listBoard() async => [
        ShuttleBoardRow(
          trip: Trip(
            id: 1,
            routeId: 1,
            routeName: 'North Campus Loop',
            departureTime: '08:30',
            destinationStop: 'Hostel Block',
            createdAt: DateTime.utc(2026, 1, 1),
          ),
          status: TripStatus(
            id: 1,
            tripId: 1,
            status: _status,
            delayMinutes: _status == 'delayed' ? 10 : 0,
            note: '',
            updatedById: _userId,
            updatedAt: DateTime.utc(2026, 1, 1),
            expiresAt: DateTime.utc(2026, 1, 2),
          ),
        ),
      ];

  @override
  Future<ShuttleRoute> createRoute({
    required String code,
    required String name,
    required List<String> stopNames,
  }) async =>
      ShuttleRoute(
        id: 1,
        code: code,
        name: name,
        isFavourite: false,
        createdAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<Trip> createTrip({
    required int routeId,
    required String departureTime,
    required String destinationStop,
  }) async =>
      Trip(
        id: 1,
        routeId: routeId,
        routeName: 'North Campus Loop',
        departureTime: departureTime,
        destinationStop: destinationStop,
        createdAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<TripStatus> updateTripStatus({
    required int tripId,
    required String status,
    int delayMinutes = 0,
    String note = '',
  }) async {
    _status = status;
    return TripStatus(
      id: 1,
      tripId: tripId,
      status: status,
      delayMinutes: delayMinutes,
      note: note,
      updatedById: _userId,
      updatedAt: DateTime.utc(2026, 1, 1),
      expiresAt: DateTime.utc(2026, 1, 2),
    );
  }
}

void main() {
  testWidgets('Operator flags shuttle delay on board', (tester) async {
    final repo = _FakeShuttleRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: ShuttleHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('ON_TIME'), findsOneWidget);
    await tester.tap(find.text('Delay +10m'));
    await tester.pumpAndSettle();
    expect(find.textContaining('DELAYED'), findsOneWidget);
  });
}
