import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../../lib/src/future_calls/room_reminder_call.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given RoomEndpoint', (sessionBuilder, endpoints) {
    final approverId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final memberId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final approverSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        approverId.toString(),
        <Scope>{},
      ),
    );
    final memberSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        memberId.toString(),
        <Scope>{},
      ),
    );

    test('no overlapping approved bookings and reminder fires once', () async {
      await endpoints.room.ensureMember(approverSession);
      await endpoints.room.ensureMember(memberSession);

      final rooms = await endpoints.room.listRooms(approverSession);
      final boardRoom = rooms.firstWhere((r) => r.requiresApproval);
      final start = DateTime.utc(2026, 12, 21, 14, 0);
      final end = DateTime.utc(2026, 12, 21, 15, 0);

      final pending1 = await endpoints.room.bookRoom(
        memberSession,
        roomId: boardRoom.id!,
        purpose: 'Sprint Review',
        startAt: start,
        endAt: end,
      );
      expect(pending1.status, 'pending');

      final pending2 = await endpoints.room.bookRoom(
        approverSession,
        roomId: boardRoom.id!,
        purpose: 'Design Sync',
        startAt: start,
        endAt: end,
      );

      // Member cannot approve; approver approves first.
      await expectLater(
        endpoints.room.approveBooking(memberSession, pending1.id!),
        throwsException,
      );
      final approved1 = await endpoints.room.approveBooking(
        approverSession,
        pending1.id!,
      );
      expect(approved1.status, 'approved');

      // Overlapping second approval is rejected.
      await expectLater(
        endpoints.room.approveBooking(approverSession, pending2.id!),
        throwsException,
      );

      // Reminder fires once.
      final internal = sessionBuilder.build();
      await RoomReminderCall().invoke(internal, approved1);
      final afterFirst = (await endpoints.room.myBookings(memberSession)).first;
      expect(afterFirst.reminderSentAt, isNotNull);
      final firstSentAt = afterFirst.reminderSentAt;

      await RoomReminderCall().invoke(internal, approved1);
      final afterSecond = (await endpoints.room.myBookings(memberSession)).first;
      expect(afterSecond.reminderSentAt, firstSentAt);
    });
  });
}
