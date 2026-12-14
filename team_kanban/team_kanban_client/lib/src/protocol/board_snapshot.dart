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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:team_kanban_client/src/protocol/protocol.dart' as _i6fb6iz6;
import 'board.dart' as _ifpshgxg;
import 'board_card.dart' as _ibpwjbpc;
import 'board_column.dart' as _ijsx7q3x;
import 'board_member.dart' as _iu2blts5;

abstract class BoardSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BoardSnapshot._({
    required this.board,
    required this.columns,
    required this.cards,
    required this.members,
  });

  factory BoardSnapshot({
    required _ifpshgxg.Board board,
    required List<_ijsx7q3x.BoardColumn> columns,
    required List<_ibpwjbpc.BoardCard> cards,
    required List<_iu2blts5.BoardMember> members,
  }) = _BoardSnapshotImpl;

  factory BoardSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return BoardSnapshot(
      board: _i6fb6iz6.Protocol().deserialize<_ifpshgxg.Board>(
        jsonSerialization['board'],
      ),
      columns: _i6fb6iz6.Protocol().deserialize<List<_ijsx7q3x.BoardColumn>>(
        jsonSerialization['columns'],
      ),
      cards: _i6fb6iz6.Protocol().deserialize<List<_ibpwjbpc.BoardCard>>(
        jsonSerialization['cards'],
      ),
      members: _i6fb6iz6.Protocol().deserialize<List<_iu2blts5.BoardMember>>(
        jsonSerialization['members'],
      ),
    );
  }

  _ifpshgxg.Board board;

  List<_ijsx7q3x.BoardColumn> columns;

  List<_ibpwjbpc.BoardCard> cards;

  List<_iu2blts5.BoardMember> members;

  /// Returns a shallow copy of this [BoardSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BoardSnapshot copyWith({
    _ifpshgxg.Board? board,
    List<_ijsx7q3x.BoardColumn>? columns,
    List<_ibpwjbpc.BoardCard>? cards,
    List<_iu2blts5.BoardMember>? members,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BoardSnapshot',
      'board': board.toJson(),
      'columns': columns.toJson(valueToJson: (v) => v.toJson()),
      'cards': cards.toJson(valueToJson: (v) => v.toJson()),
      'members': members.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BoardSnapshot',
      'board': board.toJsonForProtocol(),
      'columns': columns.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'cards': cards.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'members': members.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BoardSnapshotImpl extends BoardSnapshot {
  _BoardSnapshotImpl({
    required _ifpshgxg.Board board,
    required List<_ijsx7q3x.BoardColumn> columns,
    required List<_ibpwjbpc.BoardCard> cards,
    required List<_iu2blts5.BoardMember> members,
  }) : super._(
         board: board,
         columns: columns,
         cards: cards,
         members: members,
       );

  /// Returns a shallow copy of this [BoardSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BoardSnapshot copyWith({
    _ifpshgxg.Board? board,
    List<_ijsx7q3x.BoardColumn>? columns,
    List<_ibpwjbpc.BoardCard>? cards,
    List<_iu2blts5.BoardMember>? members,
  }) {
    return BoardSnapshot(
      board: board ?? this.board.copyWith(),
      columns: columns ?? this.columns.map((e0) => e0.copyWith()).toList(),
      cards: cards ?? this.cards.map((e0) => e0.copyWith()).toList(),
      members: members ?? this.members.map((e0) => e0.copyWith()).toList(),
    );
  }
}
