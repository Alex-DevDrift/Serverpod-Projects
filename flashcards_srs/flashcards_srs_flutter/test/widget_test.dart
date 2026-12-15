import 'package:flashcards_srs/screens/flashcards_home_screen.dart';
import 'package:flashcards_srs/services/flashcards_repository.dart';
import 'package:flashcards_srs/theme/app_theme.dart';
import 'package:flashcards_srs_client/flashcards_srs_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeFlashcardsRepository implements FlashcardsRepository {
  final List<Deck> _decks = [];
  final List<FlashCard> _cards = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<Deck> createDeck(String title) async {
    final d = Deck(
      id: _decks.length + 1,
      ownerId: _userId,
      title: title,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _decks.add(d);
    return d;
  }

  @override
  Future<List<Deck>> listDecks() async => List.of(_decks);

  @override
  Future<FlashCard> addCard({
    required int deckId,
    required String front,
    required String back,
  }) async {
    final c = FlashCard(
      id: _cards.length + 1,
      deckId: deckId,
      ownerId: _userId,
      front: front,
      back: back,
      intervalDays: 0,
      dueAt: DateTime.utc(2026, 1, 1),
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _cards.add(c);
    return c;
  }

  @override
  Future<List<FlashCard>> listDueCards(int deckId) async =>
      _cards.where((c) => c.deckId == deckId && c.intervalDays == 0).toList();

  @override
  Future<FlashCard> gradeCard({
    required int cardId,
    required String grade,
  }) async {
    final idx = _cards.indexWhere((c) => c.id == cardId);
    _cards[idx] = _cards[idx].copyWith(intervalDays: 2);
    return _cards[idx];
  }
}

void main() {
  testWidgets('Create deck, add card, reveal answer, and grade', (
    tester,
  ) async {
    final repo = _FakeFlashcardsRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: FlashcardsHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'New deck title'),
      'Dart Basics',
    );
    await tester.tap(find.text('Create Deck'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dart Basics'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Front'), 'Q1');
    await tester.enterText(find.widgetWithText(TextField, 'Back'), 'A1');
    await tester.tap(find.text('Save Card'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Show Answer'));
    await tester.pumpAndSettle();
    expect(find.text('A1'), findsOneWidget);

    await tester.tap(find.text('GOOD'));
    await tester.pumpAndSettle();
    expect(find.text('Due now: 0'), findsOneWidget);
  });
}
