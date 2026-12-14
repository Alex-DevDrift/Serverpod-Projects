import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class TicketEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const _allowedCategories = {'IT', 'Facilities', 'Admin', 'Other'};
  static const _allowedPriorities = {'low', 'medium', 'high'};
  static const _allowedMime = {'image/jpeg', 'image/png', 'image/webp'};

  Future<Ticket> create(
    Session session,
    String category,
    String priority,
    String title,
    String description, {
    String? photoMimeType,
    ByteData? photoBytes,
  }) async {
    final userId = ProfileEndpoint.requireUserId(session);
    if (!_allowedCategories.contains(category)) {
      throw Exception('Invalid category.');
    }
    if (!_allowedPriorities.contains(priority)) {
      throw Exception('Invalid priority.');
    }
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 140) {
      throw Exception('Title must be between 1 and 140 characters.');
    }
    if (photoBytes != null) {
      if (photoMimeType == null || !_allowedMime.contains(photoMimeType)) {
        throw Exception('Photo must be JPEG, PNG, or WebP.');
      }
      if (photoBytes.lengthInBytes > 2 * 1024 * 1024) {
        throw Exception('Photo must be 2 MB or smaller.');
      }
    }

    final now = DateTime.now().toUtc();
    return Ticket.db.insertRow(
      session,
      Ticket(
        requesterId: userId,
        assigneeId: null,
        category: category,
        priority: priority,
        title: cleanTitle,
        description: description.trim(),
        status: 'open',
        photoMimeType: photoMimeType,
        photoBytes: photoBytes,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<List<Ticket>> list(
    Session session, {
    String? status,
    String? category,
    String? priority,
  }) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final role = await ProfileEndpoint.getRole(session, userId);

    Expression<dynamic> expr = Constant.bool(true);
    if (role == 'requester') {
      expr = Ticket.t.requesterId.equals(userId);
    }
    if (status != null && status.isNotEmpty) {
      expr = expr & Ticket.t.status.equals(status);
    }
    if (category != null && category.isNotEmpty) {
      expr = expr & Ticket.t.category.equals(category);
    }
    if (priority != null && priority.isNotEmpty) {
      expr = expr & Ticket.t.priority.equals(priority);
    }

    return Ticket.db.find(
      session,
      where: (_) => expr,
      orderByList: (t) => [t.updatedAt.desc()],
    );
  }

  Future<TicketDetail> getDetail(Session session, int ticketId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final role = await ProfileEndpoint.getRole(session, userId);
    final ticket = await Ticket.db.findById(session, ticketId);
    if (ticket == null) {
      throw Exception('Ticket not found.');
    }
    if (role == 'requester' && ticket.requesterId != userId) {
      throw Exception('Access denied.');
    }

    final comments = await TicketComment.db.find(
      session,
      where: role == 'requester'
          ? (t) => t.ticketId.equals(ticketId) & t.isInternal.equals(false)
          : (t) => t.ticketId.equals(ticketId),
      orderBy: (t) => t.createdAt,
    );

    return TicketDetail(ticket: ticket, comments: comments);
  }

  Future<Ticket> assign(
    Session session,
    int ticketId,
    String agentId,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final role = await ProfileEndpoint.getRole(session, userId);
    if (role != 'admin' && !(role == 'agent' && agentId == userId)) {
      throw Exception('Admin role required to assign other agents.');
    }
    final ticket = await Ticket.db.findById(session, ticketId);
    if (ticket == null) {
      throw Exception('Ticket not found.');
    }
    ticket.assigneeId = agentId;
    if (ticket.status == 'open') {
      ticket.status = 'inProgress';
    }
    ticket.updatedAt = DateTime.now().toUtc();
    return Ticket.db.updateRow(session, ticket);
  }

  Future<Ticket> setStatus(
    Session session,
    int ticketId,
    String newStatus,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final role = await ProfileEndpoint.getRole(session, userId);
    final ticket = await Ticket.db.findById(session, ticketId);
    if (ticket == null) {
      throw Exception('Ticket not found.');
    }

    const allowedNext = {
      'open': {'inProgress'},
      'inProgress': {'resolved'},
      'resolved': {'closed', 'inProgress'},
      'closed': <String>{},
    };
    if (!(allowedNext[ticket.status]?.contains(newStatus) ?? false)) {
      throw Exception('Invalid status transition from ${ticket.status} to $newStatus.');
    }

    if (newStatus == 'resolved' || newStatus == 'inProgress') {
      if (role != 'admin' && ticket.assigneeId != userId) {
        throw Exception('Only the assigned agent or admin can update this status.');
      }
    } else if (newStatus == 'closed') {
      if (role != 'admin' &&
          ticket.requesterId != userId &&
          ticket.assigneeId != userId) {
        throw Exception('Access denied.');
      }
    }

    final now = DateTime.now().toUtc();
    ticket.status = newStatus;
    ticket.updatedAt = now;
    final updated = await Ticket.db.updateRow(session, ticket);

    await TicketComment.db.insertRow(
      session,
      TicketComment(
        ticketId: ticketId,
        authorId: userId,
        body: 'Status changed to $newStatus',
        isInternal: false,
        createdAt: now,
      ),
    );
    return updated;
  }

  Future<TicketComment> comment(
    Session session,
    int ticketId,
    String body, {
    bool isInternal = false,
  }) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final role = await ProfileEndpoint.getRole(session, userId);
    final ticket = await Ticket.db.findById(session, ticketId);
    if (ticket == null) {
      throw Exception('Ticket not found.');
    }
    if (role == 'requester' && ticket.requesterId != userId) {
      throw Exception('Access denied.');
    }
    if (isInternal && role == 'requester') {
      throw Exception('Only agents and admins can post internal notes.');
    }
    final cleanBody = body.trim();
    if (cleanBody.isEmpty) {
      throw Exception('Comment cannot be empty.');
    }

    final now = DateTime.now().toUtc();
    final created = await TicketComment.db.insertRow(
      session,
      TicketComment(
        ticketId: ticketId,
        authorId: userId,
        body: cleanBody,
        isInternal: isInternal,
        createdAt: now,
      ),
    );
    ticket.updatedAt = now;
    await Ticket.db.updateRow(session, ticket);

    session.messages.postMessage('ticket_$ticketId', created);
    return created;
  }

  Stream<TicketComment> streamComments(Session session, int ticketId) async* {
    final userId = ProfileEndpoint.requireUserId(session);
    final role = await ProfileEndpoint.getRole(session, userId);
    final ticket = await Ticket.db.findById(session, ticketId);
    if (ticket == null) {
      throw Exception('Ticket not found.');
    }
    if (role == 'requester' && ticket.requesterId != userId) {
      throw Exception('Access denied.');
    }

    await for (final c
        in session.messages.createStream<TicketComment>('ticket_$ticketId')) {
      if (role == 'requester' && c.isInternal) continue;
      yield c;
    }
  }
}
