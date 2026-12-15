import 'package:flashcards_srs_client/flashcards_srs_client.dart';

abstract class FlashcardsRepository {
  Future<List<Deck>> listDecks();
  Future<Deck> createDeck(String title);
  Future<FlashCard> addCard({
    required int deckId,
    required String front,
    required String back,
  });
  Future<List<FlashCard>> listDueCards(int deckId);
  Future<FlashCard> gradeCard({required int cardId, required String grade});
}

class ServerpodFlashcardsRepository implements FlashcardsRepository {
  ServerpodFlashcardsRepository(this.client);

  final Client client;

  @override
  Future<List<Deck>> listDecks() => client.deck.listDecks();

  @override
  Future<Deck> createDeck(String title) => client.deck.createDeck(title);

  @override
  Future<FlashCard> addCard({
    required int deckId,
    required String front,
    required String back,
  }) =>
      client.deck.addCard(deckId: deckId, front: front, back: back);

  @override
  Future<List<FlashCard>> listDueCards(int deckId) =>
      client.study.listDueCards(deckId);

  @override
  Future<FlashCard> gradeCard({required int cardId, required String grade}) =>
      client.study.gradeCard(cardId: cardId, grade: grade);
}
