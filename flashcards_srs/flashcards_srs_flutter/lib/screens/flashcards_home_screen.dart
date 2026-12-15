import 'package:flashcards_srs_client/flashcards_srs_client.dart';
import 'package:flutter/material.dart';

import '../services/flashcards_repository.dart';
import '../theme/app_theme.dart';

class FlashcardsHomeScreen extends StatefulWidget {
  const FlashcardsHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final FlashcardsRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<FlashcardsHomeScreen> createState() => _FlashcardsHomeScreenState();
}

class _FlashcardsHomeScreenState extends State<FlashcardsHomeScreen> {
  bool _loading = true;
  List<Deck> _decks = const [];
  Deck? _activeDeck;
  List<FlashCard> _dueCards = const [];
  bool _showAnswer = false;

  final _deckTitleController = TextEditingController();
  final _frontController = TextEditingController();
  final _backController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadDecks();
  }

  @override
  void dispose() {
    _deckTitleController.dispose();
    _frontController.dispose();
    _backController.dispose();
    super.dispose();
  }

  Future<void> _loadDecks() async {
    setState(() => _loading = true);
    final decks = await widget.repository.listDecks();
    if (!mounted) return;
    setState(() {
      _decks = decks;
      _loading = false;
    });
  }

  Future<void> _createDeck() async {
    final title = _deckTitleController.text.trim();
    if (title.isEmpty) return;
    await widget.repository.createDeck(title);
    _deckTitleController.clear();
    await _loadDecks();
  }

  Future<void> _openDeck(Deck deck) async {
    final due = await widget.repository.listDueCards(deck.id!);
    if (!mounted) return;
    setState(() {
      _activeDeck = deck;
      _dueCards = due;
      _showAnswer = false;
    });
  }

  Future<void> _addCard() async {
    if (_activeDeck?.id == null) return;
    final f = _frontController.text.trim();
    final b = _backController.text.trim();
    if (f.isEmpty || b.isEmpty) return;
    await widget.repository.addCard(
      deckId: _activeDeck!.id!,
      front: f,
      back: b,
    );
    _frontController.clear();
    _backController.clear();
    await _openDeck(_activeDeck!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_activeDeck?.title ?? 'Flashcards SRS'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppTheme.border),
        ),
        actions: [
          if (_activeDeck != null)
            TextButton(
              onPressed: () => setState(() => _activeDeck = null),
              child: const Text('Decks'),
            ),
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loadDecks,
            icon: const Icon(Icons.refresh),
          ),
          if (widget.onSignOut != null)
            IconButton(
              tooltip: 'Sign out',
              onPressed: widget.onSignOut,
              icon: const Icon(Icons.logout),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: _activeDeck == null
                      ? _buildDecksView()
                      : _buildStudyView(),
                ),
              ),
            ),
    );
  }

  Widget _buildDecksView() {
    return ListView(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _deckTitleController,
                    decoration: const InputDecoration(labelText: 'New deck title'),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _createDeck,
                  child: const Text('Create Deck'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ..._decks.map(
          (d) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              child: ListTile(
                onTap: () => _openDeck(d),
                title: Text(d.title),
                trailing: const Text('Study'),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStudyView() {
    return ListView(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Due now: ${_dueCards.length}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                if (_dueCards.isEmpty)
                  const Text(
                    'All caught up for now.',
                    style: TextStyle(color: AppTheme.textSecondary),
                  )
                else ...[
                  Text(
                    _dueCards.first.front,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (_showAnswer) ...[
                    Text(_dueCards.first.back),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      children: ['again', 'hard', 'good', 'easy']
                          .map(
                            (g) => OutlinedButton(
                              onPressed: () async {
                                await widget.repository.gradeCard(
                                  cardId: _dueCards.first.id!,
                                  grade: g,
                                );
                                await _openDeck(_activeDeck!);
                              },
                              child: Text(g.toUpperCase()),
                            ),
                          )
                          .toList(),
                    ),
                  ] else
                    ElevatedButton(
                      onPressed: () => setState(() => _showAnswer = true),
                      child: const Text('Show Answer'),
                    ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Add Card',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _frontController,
                  decoration: const InputDecoration(labelText: 'Front'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _backController,
                  decoration: const InputDecoration(labelText: 'Back'),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: _addCard,
                  child: const Text('Save Card'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
