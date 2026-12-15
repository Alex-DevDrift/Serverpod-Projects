import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given ParkingEndpoint', (sessionBuilder, endpoints) {
    final userAId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final userBId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final sessionA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userAId.toString(),
        <Scope>{},
      ),
    );
    final sessionB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userBId.toString(),
        <Scope>{},
      ),
    );

    test('no double-booking and cancel frees slot immediately', () async {
      final slots = await endpoints.parking.listSlots(sessionA, zone: null);
      final slot = slots.first;
      final start = DateTime.utc(2026, 12, 20, 9, 0);
      final end = DateTime.utc(2026, 12, 20, 11, 0);

      final b1 = await endpoints.parking.bookSlot(
        sessionA,
        slotId: slot.id!,
        vehiclePlate: 'KA-01-AB-1234',
        startAt: start,
        endAt: end,
      );

      // Overlapping booking rejected.
      await expectLater(
        endpoints.parking.bookSlot(
          sessionB,
          slotId: slot.id!,
          vehiclePlate: 'KA-02-CD-5678',
          startAt: DateTime.utc(2026, 12, 20, 10, 0),
          endAt: DateTime.utc(2026, 12, 20, 12, 0),
        ),
        throwsException,
      );

      // User B cannot cancel User A's booking.
      await expectLater(
        endpoints.parking.cancelBooking(sessionB, b1.id!),
        throwsException,
      );

      // User A cancels -> User B can book immediately.
      await endpoints.parking.cancelBooking(sessionA, b1.id!);
      final b2 = await endpoints.parking.bookSlot(
        sessionB,
        slotId: slot.id!,
        vehiclePlate: 'KA-02-CD-5678',
        startAt: start,
        endAt: end,
      );
      expect(b2.status, 'booked');
    });
  });
}
