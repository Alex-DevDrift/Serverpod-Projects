/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:team_kanban_client/src/protocol/board.dart' as _ik0pntaa;
import 'package:team_kanban_client/src/protocol/card_comment.dart' as _inrxb6ri;
import 'board.dart' as _ifpshgxg;
import 'board_card.dart' as _ibpwjbpc;
import 'board_column.dart' as _ijsx7q3x;
import 'board_member.dart' as _iu2blts5;
import 'board_snapshot.dart' as _i5fz6h4w;
import 'card_comment.dart' as _i7omww67;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'user_profile.dart' as _ir2mn8w1;
export 'board.dart';
export 'board_card.dart';
export 'board_column.dart';
export 'board_member.dart';
export 'board_snapshot.dart';
export 'card_comment.dart';
export 'greetings/greeting.dart';
export 'user_profile.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ifpshgxg.Board>,
          _isc.getType<_ibpwjbpc.BoardCard>,
          _isc.getType<_ijsx7q3x.BoardColumn>,
          _isc.getType<_iu2blts5.BoardMember>,
          _isc.getType<_i5fz6h4w.BoardSnapshot>,
          _isc.getType<_i7omww67.CardComment>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_ifpshgxg.Board?>,
          _isc.getType<_ibpwjbpc.BoardCard?>,
          _isc.getType<_ijsx7q3x.BoardColumn?>,
          _isc.getType<_iu2blts5.BoardMember?>,
          _isc.getType<_i5fz6h4w.BoardSnapshot?>,
          _isc.getType<_i7omww67.CardComment?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<List<_ijsx7q3x.BoardColumn>>,
          _isc.getType<List<_ibpwjbpc.BoardCard>>,
          _isc.getType<List<_iu2blts5.BoardMember>>,
          _isc.getType<List<_ik0pntaa.Board>>,
          _isc.getType<List<_inrxb6ri.CardComment>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Board',
          'BoardCard',
          'BoardColumn',
          'BoardMember',
          'BoardSnapshot',
          'CardComment',
          'Greeting',
          'UserProfile',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ifpshgxg.Board) {
      return _ifpshgxg.Board.fromJson(data) as T;
    }
    if (t == _ibpwjbpc.BoardCard) {
      return _ibpwjbpc.BoardCard.fromJson(data) as T;
    }
    if (t == _ijsx7q3x.BoardColumn) {
      return _ijsx7q3x.BoardColumn.fromJson(data) as T;
    }
    if (t == _iu2blts5.BoardMember) {
      return _iu2blts5.BoardMember.fromJson(data) as T;
    }
    if (t == _i5fz6h4w.BoardSnapshot) {
      return _i5fz6h4w.BoardSnapshot.fromJson(data) as T;
    }
    if (t == _i7omww67.CardComment) {
      return _i7omww67.CardComment.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_ifpshgxg.Board?>()) {
      return (data != null ? _ifpshgxg.Board.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibpwjbpc.BoardCard?>()) {
      return (data != null ? _ibpwjbpc.BoardCard.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijsx7q3x.BoardColumn?>()) {
      return (data != null ? _ijsx7q3x.BoardColumn.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iu2blts5.BoardMember?>()) {
      return (data != null ? _iu2blts5.BoardMember.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5fz6h4w.BoardSnapshot?>()) {
      return (data != null ? _i5fz6h4w.BoardSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7omww67.CardComment?>()) {
      return (data != null ? _i7omww67.CardComment.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_ijsx7q3x.BoardColumn>) {
      return (data as List)
              .map((e) => deserialize<_ijsx7q3x.BoardColumn>(e))
              .toList()
          as T;
    }
    if (t == List<_ibpwjbpc.BoardCard>) {
      return (data as List)
              .map((e) => deserialize<_ibpwjbpc.BoardCard>(e))
              .toList()
          as T;
    }
    if (t == List<_iu2blts5.BoardMember>) {
      return (data as List)
              .map((e) => deserialize<_iu2blts5.BoardMember>(e))
              .toList()
          as T;
    }
    if (t == List<_ik0pntaa.Board>) {
      return (data as List).map((e) => deserialize<_ik0pntaa.Board>(e)).toList()
          as T;
    }
    if (t == List<_inrxb6ri.CardComment>) {
      return (data as List)
              .map((e) => deserialize<_inrxb6ri.CardComment>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ifpshgxg.Board => 'Board',
      _ibpwjbpc.BoardCard => 'BoardCard',
      _ijsx7q3x.BoardColumn => 'BoardColumn',
      _iu2blts5.BoardMember => 'BoardMember',
      _i5fz6h4w.BoardSnapshot => 'BoardSnapshot',
      _i7omww67.CardComment => 'CardComment',
      _izw8z7ou.Greeting => 'Greeting',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('team_kanban.', '');
    }

    switch (data) {
      case _ifpshgxg.Board():
        return 'Board';
      case _ibpwjbpc.BoardCard():
        return 'BoardCard';
      case _ijsx7q3x.BoardColumn():
        return 'BoardColumn';
      case _iu2blts5.BoardMember():
        return 'BoardMember';
      case _i5fz6h4w.BoardSnapshot():
        return 'BoardSnapshot';
      case _i7omww67.CardComment():
        return 'CardComment';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Board') {
      return deserialize<_ifpshgxg.Board>(data['data']);
    }
    if (dataClassName == 'BoardCard') {
      return deserialize<_ibpwjbpc.BoardCard>(data['data']);
    }
    if (dataClassName == 'BoardColumn') {
      return deserialize<_ijsx7q3x.BoardColumn>(data['data']);
    }
    if (dataClassName == 'BoardMember') {
      return deserialize<_iu2blts5.BoardMember>(data['data']);
    }
    if (dataClassName == 'BoardSnapshot') {
      return deserialize<_i5fz6h4w.BoardSnapshot>(data['data']);
    }
    if (dataClassName == 'CardComment') {
      return deserialize<_i7omww67.CardComment>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('team_kanban', this);
    _iacc.Protocol().registerHostProtocol('team_kanban', this);
  }

  @override
  String getModuleName() => 'team_kanban';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
