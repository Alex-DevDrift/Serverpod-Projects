import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Ticket and Profile endpoints', (sessionBuilder, endpoints) {
    final req1 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('req-101', {}),
    );
    final req2 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('req-102', {}),
    );
    final agent = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('agent-201', {}),
    );
    final admin = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('admin-301', {}),
    );

    test('requester isolation, internal notes hidden, assignee-only resolve, and recorded status changes', () async {
      await endpoints.profile.getProfile(req1);
      await endpoints.profile.getProfile(req2);
      await endpoints.profile.updateProfile(agent, 'Support Agent', role: 'agent');
      await endpoints.profile.updateProfile(admin, 'Helpdesk Admin', role: 'admin');

      final ticket = await endpoints.ticket.create(
        req1,
        'IT',
        'high',
        'WiFi down in Lab 3',
        'Cannot connect since 9 AM',
      );
      expect(ticket.status, 'open');

      // req2 cannot see req1's ticket in list or getDetail.
      final req2List = await endpoints.ticket.list(req2);
      expect(req2List, isEmpty);
      await expectLater(
        endpoints.ticket.getDetail(req2, ticket.id!),
        throwsException,
      );

      // Admin assigns ticket to agent -> moves to inProgress.
      final assigned = await endpoints.ticket.assign(admin, ticket.id!, 'agent-201');
      expect(assigned.status, 'inProgress');
      expect(assigned.assigneeId, 'agent-201');

      // Agent posts an internal note + a public comment.
      await endpoints.ticket.comment(
        agent,
        ticket.id!,
        'Internal: router rebooted',
        isInternal: true,
      );
      await endpoints.ticket.comment(
        agent,
        ticket.id!,
        'We are checking the access point.',
        isInternal: false,
      );

      // Requester sees only public comment, never internal note.
      final reqDetail = await endpoints.ticket.getDetail(req1, ticket.id!);
      expect(reqDetail.comments.length, 1);
      expect(reqDetail.comments.first.isInternal, isFalse);

      // Agent sees both comments.
      final agentDetail = await endpoints.ticket.getDetail(agent, ticket.id!);
      expect(agentDetail.comments.length, 2);

      // Requester cannot resolve; assigned agent can resolve.
      await expectLater(
        endpoints.ticket.setStatus(req1, ticket.id!, 'resolved'),
        throwsException,
      );
      final resolved = await endpoints.ticket.setStatus(agent, ticket.id!, 'resolved');
      expect(resolved.status, 'resolved');

      // Status change is recorded in comments.
      final afterResolve = await endpoints.ticket.getDetail(req1, ticket.id!);
      expect(
        afterResolve.comments.any((c) => c.body.contains('Status changed to resolved')),
        isTrue,
      );
    });
  });
}
