import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given ChatEndpoint', (sessionBuilder, endpoints) {
    final userAId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final userBId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );
    final outsiderId = UuidValue.fromString(
      '33333333-3333-4333-8333-333333333333',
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
    final sessionOutsider = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        outsiderId.toString(),
        <Scope>{},
      ),
    );

    test('messages ordered, non-members blocked, unread clears on open', () async {
      final ch = await endpoints.chat.createChannel(
        sessionA,
        name: 'general',
        topic: 'Team coordination',
        isPrivate: true,
      );
      await endpoints.chat.addMember(
        sessionA,
        channelId: ch.id!,
        memberUserId: userBId,
        displayName: 'Member B',
      );

      // Outsider cannot open, send, or search.
      await expectLater(
        endpoints.chat.openChannel(sessionOutsider, ch.id!),
        throwsException,
      );
      await expectLater(
        endpoints.chat.sendMessage(
          sessionOutsider,
          channelId: ch.id!,
          body: 'Sneaking in',
        ),
        throwsException,
      );

      await endpoints.chat.sendMessage(
        sessionA,
        channelId: ch.id!,
        body: 'First update',
      );
      await endpoints.chat.sendMessage(
        sessionA,
        channelId: ch.id!,
        body: 'Second update',
      );

      // Member B has 2 unread messages.
      final beforeOpen = await endpoints.chat.listMyChannels(sessionB);
      expect(beforeOpen.first.unreadCount, 2);

      // Opening clears unread count and returns messages in order.
      final msgs = await endpoints.chat.openChannel(sessionB, ch.id!);
      expect(msgs.map((m) => m.body).toList(), [
        'First update',
        'Second update',
      ]);

      final afterOpen = await endpoints.chat.listMyChannels(sessionB);
      expect(afterOpen.first.unreadCount, 0);
    });
  });
}
