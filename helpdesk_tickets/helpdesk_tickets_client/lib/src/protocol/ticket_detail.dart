/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:helpdesk_tickets_client/src/protocol/protocol.dart'
    as _iwljjx7n;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'ticket.dart' as _iw5evp47;
import 'ticket_comment.dart' as _i4ax3rq5;

abstract class TicketDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TicketDetail._({
    required this.ticket,
    required this.comments,
  });

  factory TicketDetail({
    required _iw5evp47.Ticket ticket,
    required List<_i4ax3rq5.TicketComment> comments,
  }) = _TicketDetailImpl;

  factory TicketDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return TicketDetail(
      ticket: _iwljjx7n.Protocol().deserialize<_iw5evp47.Ticket>(
        jsonSerialization['ticket'],
      ),
      comments: _iwljjx7n.Protocol().deserialize<List<_i4ax3rq5.TicketComment>>(
        jsonSerialization['comments'],
      ),
    );
  }

  _iw5evp47.Ticket ticket;

  List<_i4ax3rq5.TicketComment> comments;

  /// Returns a shallow copy of this [TicketDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TicketDetail copyWith({
    _iw5evp47.Ticket? ticket,
    List<_i4ax3rq5.TicketComment>? comments,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TicketDetail',
      'ticket': ticket.toJson(),
      'comments': comments.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TicketDetail',
      'ticket': ticket.toJsonForProtocol(),
      'comments': comments.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TicketDetailImpl extends TicketDetail {
  _TicketDetailImpl({
    required _iw5evp47.Ticket ticket,
    required List<_i4ax3rq5.TicketComment> comments,
  }) : super._(
         ticket: ticket,
         comments: comments,
       );

  /// Returns a shallow copy of this [TicketDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TicketDetail copyWith({
    _iw5evp47.Ticket? ticket,
    List<_i4ax3rq5.TicketComment>? comments,
  }) {
    return TicketDetail(
      ticket: ticket ?? this.ticket.copyWith(),
      comments: comments ?? this.comments.map((e0) => e0.copyWith()).toList(),
    );
  }
}
