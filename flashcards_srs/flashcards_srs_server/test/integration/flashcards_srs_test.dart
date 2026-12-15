import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Flashcards SRS endpoints', (sessionBuilder, endpoints) {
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

    test('grading moves due date, due list only due, shared copy independent', () async {
      final deck = await endpoints.deck.createDeck(sessionA, 'Dart Basics');
      final card = await endpoints.deck.addCard(
        sessionA,
        deckId: deck.id!,
        front: 'What keyword declares an immutable variable?',
        back: 'final / const',
      );

      final dueBefore = await endpoints.study.listDueCards(sessionA, deck.id!);
      expect(dueBefore.length, 1);

      final graded = await endpoints.study.gradeCard(
        sessionA,
        cardId: card.id!,
        grade: 'good',
      );
      expect(graded.intervalDays, 2);

      // Graded card is no longer due today.
      final dueAfter = await endpoints.study.listDueCards(sessionA, deck.id!);
      expect(dueAfter, isEmpty);

      // User B imports shared deck -> gets independent due card.
      final code = await endpoints.deck.shareDeck(sessionA, deck.id!);
      final imported = await endpoints.deck.importDeckByCode(sessionB, code);
      final dueB = await endpoints.study.listDueCards(sessionB, imported.id!);
      expect(dueB.length, 1);
      expect(dueB.first.id, isNot(card.id));
    });
  });
}
