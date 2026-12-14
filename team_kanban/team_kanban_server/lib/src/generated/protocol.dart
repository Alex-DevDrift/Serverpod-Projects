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
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:team_kanban_server/src/generated/board.dart' as _igvtr04g;
import 'package:team_kanban_server/src/generated/card_comment.dart'
    as _i4puwnbf;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ifpshgxg.Board>,
          _is.getType<_ibpwjbpc.BoardCard>,
          _is.getType<_ijsx7q3x.BoardColumn>,
          _is.getType<_iu2blts5.BoardMember>,
          _is.getType<_i5fz6h4w.BoardSnapshot>,
          _is.getType<_i7omww67.CardComment>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ir2mn8w1.UserProfile>,
          _is.getType<_ifpshgxg.Board?>,
          _is.getType<_ibpwjbpc.BoardCard?>,
          _is.getType<_ijsx7q3x.BoardColumn?>,
          _is.getType<_iu2blts5.BoardMember?>,
          _is.getType<_i5fz6h4w.BoardSnapshot?>,
          _is.getType<_i7omww67.CardComment?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ir2mn8w1.UserProfile?>,
          _is.getType<List<_ijsx7q3x.BoardColumn>>,
          _is.getType<List<_ibpwjbpc.BoardCard>>,
          _is.getType<List<_iu2blts5.BoardMember>>,
          _is.getType<List<_igvtr04g.Board>>,
          _is.getType<List<_i4puwnbf.CardComment>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'board',
      dartName: 'Board',
      schema: 'public',
      module: 'team_kanban',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'inviteCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'board_invite_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'inviteCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'board_card',
      dartName: 'BoardCard',
      schema: 'public',
      module: 'team_kanban',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'boardId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'columnId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'assigneeId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'dueDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'sortOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'board_card_col_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'boardId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'columnId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sortOrder',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'board_column',
      dartName: 'BoardColumn',
      schema: 'public',
      module: 'team_kanban',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'boardId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sortOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'board_column_board_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'boardId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sortOrder',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'board_member',
      dartName: 'BoardMember',
      schema: 'public',
      module: 'team_kanban',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'boardId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'board_member_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'boardId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'board_member_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'card_comment',
      dartName: 'CardComment',
      schema: 'public',
      module: 'team_kanban',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'cardId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'authorId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'card_comment_card_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cardId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_profile',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'team_kanban',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_profile_user_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_ifpshgxg.Board?>()) {
      return (data != null ? _ifpshgxg.Board.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibpwjbpc.BoardCard?>()) {
      return (data != null ? _ibpwjbpc.BoardCard.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijsx7q3x.BoardColumn?>()) {
      return (data != null ? _ijsx7q3x.BoardColumn.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iu2blts5.BoardMember?>()) {
      return (data != null ? _iu2blts5.BoardMember.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5fz6h4w.BoardSnapshot?>()) {
      return (data != null ? _i5fz6h4w.BoardSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7omww67.CardComment?>()) {
      return (data != null ? _i7omww67.CardComment.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir2mn8w1.UserProfile?>()) {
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
    if (t == List<_igvtr04g.Board>) {
      return (data as List).map((e) => deserialize<_igvtr04g.Board>(e)).toList()
          as T;
    }
    if (t == List<_i4puwnbf.CardComment>) {
      return (data as List)
              .map((e) => deserialize<_i4puwnbf.CardComment>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('team_kanban', this);
    _iacs.Protocol().registerHostProtocol('team_kanban', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ifpshgxg.Board:
        return _ifpshgxg.Board.t;
      case _ibpwjbpc.BoardCard:
        return _ibpwjbpc.BoardCard.t;
      case _ijsx7q3x.BoardColumn:
        return _ijsx7q3x.BoardColumn.t;
      case _iu2blts5.BoardMember:
        return _iu2blts5.BoardMember.t;
      case _i7omww67.CardComment:
        return _i7omww67.CardComment.t;
      case _ir2mn8w1.UserProfile:
        return _ir2mn8w1.UserProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
