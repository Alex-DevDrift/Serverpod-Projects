import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:helpdesk_tickets/screens/tickets_home_screen.dart';
import 'package:helpdesk_tickets/services/tickets_repository.dart';
import 'package:helpdesk_tickets/theme/app_theme.dart';
import 'package:helpdesk_tickets_client/helpdesk_tickets_client.dart';

class FakeTicketsRepository implements TicketsRepository {
  final List<Ticket> _tickets = [];

  @override
  Future<UserProfile> getProfile() async => UserProfile(
        userId: 'r1',
        displayName: 'Member 104',
        role: 'requester',
        createdAt: DateTime.utc(2026, 1, 1),
        updatedAt: DateTime.utc(2026, 1, 1),
      );
  @override
  Future<void> signOut() async {}
  @override
  Future<List<Ticket>> listTickets({String? status, String? category, String? priority}) async =>
      _tickets;
  @override
  Future<Ticket> createTicket(String category, String priority, String title, String description) async {
    final t = Ticket(
      id: 1,
      requesterId: 'r1',
      category: category,
      priority: priority,
      title: title,
      description: description,
      status: 'open',
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    );
    _tickets.add(t);
    return t;
  }

  @override
  Future<TicketDetail> getDetail(int ticketId) async =>
      TicketDetail(ticket: _tickets.first, comments: []);
  @override
  Future<Ticket> setStatus(int ticketId, String newStatus) async => _tickets.first;
  @override
  Future<TicketComment> comment(int ticketId, String body, {bool isInternal = false}) async =>
      throw UnimplementedError();
}

void main() {
  testWidgets('Submit new helpdesk ticket appears in My Tickets', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: TicketsHomeScreen(repository: FakeTicketsRepository()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('New Ticket'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Title'), 'Projector issue');
    await tester.enterText(find.widgetWithText(TextField, 'Description'), 'No HDMI signal');
    await tester.tap(find.text('Submit Ticket'));
    await tester.pumpAndSettle();

    expect(find.text('Projector issue'), findsOneWidget);
  });
}
