import 'dart:async';

import 'package:attendance_checkin_server/src/generated/protocol.dart';
import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Session endpoint', (sessionBuilder, endpoints) {
    final organiser = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('org-101', {}),
    );

    test('check-in, live presentList stream, duplicate rejection, close, and CSV export', () async {
      final att = await endpoints.session.create(
        organiser,
        'CS101 Lecture 5',
        durationMinutes: 60,
      );
      expect(att.status, 'open');

      final streamEvents = <PresentListUpdate>[];
      final sub = endpoints.session
          .presentList(organiser, att.id!)
          .listen(streamEvents.add);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(streamEvents.length, 1);
      expect(streamEvents.first.checkIns, isEmpty);

      // Participant checks in with code (unauthenticated).
      await endpoints.session.checkIn(
        sessionBuilder,
        att.code,
        'S104',
        'Student Member 104',
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(streamEvents.length, greaterThanOrEqualTo(2));
      expect(streamEvents.last.checkIns.length, 1);

      // Duplicate check-in rejected.
      await expectLater(
        endpoints.session.checkIn(
          sessionBuilder,
          att.code,
          'S104',
          'Student Member 104',
        ),
        throwsException,
      );

      // CSV matches present list.
      final csv = await endpoints.session.exportCsv(organiser, att.id!);
      expect(csv, contains('participantId,participantName,checkedInAt'));
      expect(csv, contains('S104,Student Member 104,'));

      // Close session -> rejects new check-ins.
      await endpoints.session.close(organiser, att.id!);
      await expectLater(
        endpoints.session.checkIn(
          sessionBuilder,
          att.code,
          'S105',
          'Student Member 105',
        ),
        throwsException,
      );

      await sub.cancel();
    });
  });
}
