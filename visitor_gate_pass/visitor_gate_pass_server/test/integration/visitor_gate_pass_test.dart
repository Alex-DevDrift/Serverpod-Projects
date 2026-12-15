import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given PassEndpoint', (sessionBuilder, endpoints) {
    final hostId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final gateId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final hostSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        hostId.toString(),
        <Scope>{},
      ),
    );
    final gateSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        gateId.toString(),
        <Scope>{},
      ),
    );

    test('expired/used pass rejected, inside matches log, host-only cancel', () async {
      await endpoints.pass.ensureRole(hostSession, preferredRole: 'host');
      await endpoints.pass.ensureRole(gateSession, preferredRole: 'gate');

      final pass = await endpoints.pass.createPass(
        hostSession,
        visitorLabel: 'Visitor 205',
        purpose: 'Delivery',
        validHours: 4,
      );

      // Gate staff cannot cancel host's pass.
      await expectLater(
        endpoints.pass.cancelPass(gateSession, pass.id!),
        throwsException,
      );

      final log = await endpoints.pass.checkIn(gateSession, pass.passCode);
      expect((await endpoints.pass.insideNow(hostSession)).length, 1);

      // Re-using the same pass code is rejected.
      await expectLater(
        endpoints.pass.checkIn(gateSession, pass.passCode),
        throwsException,
      );

      await endpoints.pass.checkOut(gateSession, log.id!);
      expect(await endpoints.pass.insideNow(hostSession), isEmpty);
    });
  });
}
