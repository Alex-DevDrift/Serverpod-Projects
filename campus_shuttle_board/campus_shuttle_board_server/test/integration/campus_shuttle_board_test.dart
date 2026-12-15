import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../../lib/src/generated/protocol.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given ShuttleEndpoint', (sessionBuilder, endpoints) {
    final operatorId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final riderId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final opSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        operatorId.toString(),
        <Scope>{},
      ),
    );
    final riderSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        riderId.toString(),
        <Scope>{},
      ),
    );

    test('operator-only updates and stale status expires', () async {
      final op = await endpoints.shuttle.ensureUser(opSession);
      expect(op.role, 'operator');
      final rider = await endpoints.shuttle.ensureUser(riderSession);
      expect(rider.role, 'rider');

      final route = await endpoints.shuttle.createRoute(
        opSession,
        code: 'LOOP-A',
        name: 'North Campus Loop',
        stopNames: ['Main Gate', 'Library', 'Hostel Block'],
      );
      final trip = await endpoints.shuttle.createTrip(
        opSession,
        routeId: route.id!,
        departureTime: '08:30',
        destinationStop: 'Hostel Block',
      );

      // Rider cannot update status.
      await expectLater(
        endpoints.shuttle.updateTripStatus(
          riderSession,
          tripId: trip.id!,
          status: 'delayed',
          delayMinutes: 10,
          note: 'Traffic',
          ttlMinutes: 30,
        ),
        throwsException,
      );

      final updated = await endpoints.shuttle.updateTripStatus(
        opSession,
        tripId: trip.id!,
        status: 'delayed',
        delayMinutes: 10,
        note: 'Gate traffic',
        ttlMinutes: 30,
      );
      expect(updated.status, 'delayed');

      var board = await endpoints.shuttle.listBoard(riderSession);
      expect(board.first.status?.status, 'delayed');

      // Expire status in DB -> stale status disappears from board.
      final internal = sessionBuilder.build();
      await TripStatus.db.updateRow(
        internal,
        updated.copyWith(
          expiresAt: DateTime.now().toUtc().subtract(const Duration(minutes: 5)),
        ),
      );
      board = await endpoints.shuttle.listBoard(riderSession);
      expect(board.first.status, isNull);
    });
  });
}
