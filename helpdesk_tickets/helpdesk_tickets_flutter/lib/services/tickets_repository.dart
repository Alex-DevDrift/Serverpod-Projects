import 'package:helpdesk_tickets_client/helpdesk_tickets_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

abstract class TicketsRepository {
  Future<UserProfile> getProfile();
  Future<void> signOut();
  Future<List<Ticket>> listTickets({String? status, String? category, String? priority});
  Future<Ticket> createTicket(String category, String priority, String title, String description);
  Future<TicketDetail> getDetail(int ticketId);
  Future<Ticket> setStatus(int ticketId, String newStatus);
  Future<TicketComment> comment(int ticketId, String body, {bool isInternal = false});
}

class ServerpodTicketsRepository implements TicketsRepository {
  final Client client;
  ServerpodTicketsRepository(this.client);

  @override
  Future<UserProfile> getProfile() => client.profile.getProfile();
  @override
  Future<void> signOut() => client.auth.signOutDevice();
  @override
  Future<List<Ticket>> listTickets({String? status, String? category, String? priority}) =>
      client.ticket.list(status: status, category: category, priority: priority);
  @override
  Future<Ticket> createTicket(String category, String priority, String title, String description) =>
      client.ticket.create(category, priority, title, description);
  @override
  Future<TicketDetail> getDetail(int ticketId) => client.ticket.getDetail(ticketId);
  @override
  Future<Ticket> setStatus(int ticketId, String newStatus) =>
      client.ticket.setStatus(ticketId, newStatus);
  @override
  Future<TicketComment> comment(int ticketId, String body, {bool isInternal = false}) =>
      client.ticket.comment(ticketId, body, isInternal: isInternal);
}
