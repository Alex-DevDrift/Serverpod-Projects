import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given QueueEndpoint', (sessionBuilder, endpoints) {
    test('tokens called in order, no token called twice, board updates', () async {
      final created = await endpoints.queue.createCounter(
        sessionBuilder,
        name: 'General Clinic Room 1',
        code: 'OPD1',
        avgConsultMinutes: 5,
      );
      final counterId = created.counter.id!;
      final docToken = created.doctorToken;

      final t1 = await endpoints.queue.issueToken(
        sessionBuilder,
        counterId: counterId,
        patientLabel: 'Visitor 101',
      );
      final t2 = await endpoints.queue.issueToken(
        sessionBuilder,
        counterId: counterId,
        patientLabel: 'Visitor 102',
      );
      expect(t1.tokenNumber, 1);
      expect(t2.tokenNumber, 2);

      // Non-doctor cannot call next.
      await expectLater(
        endpoints.queue.callNext(
          sessionBuilder,
          counterId: counterId,
          doctorToken: 'wrong-token',
        ),
        throwsException,
      );

      final firstCalled = await endpoints.queue.callNext(
        sessionBuilder,
        counterId: counterId,
        doctorToken: docToken,
      );
      expect(firstCalled?.tokenNumber, 1);

      final secondCalled = await endpoints.queue.callNext(
        sessionBuilder,
        counterId: counterId,
        doctorToken: docToken,
      );
      expect(secondCalled?.tokenNumber, 2);

      // No waiting tokens left -> returns null and never re-calls #1 or #2.
      final noneLeft = await endpoints.queue.callNext(
        sessionBuilder,
        counterId: counterId,
        doctorToken: docToken,
      );
      expect(noneLeft, isNull);

      final board = await endpoints.queue.getBoard(sessionBuilder, counterId);
      expect(board.completedTodayCount, 2);
      expect(board.waitingTokens, isEmpty);
    });
  });
}
