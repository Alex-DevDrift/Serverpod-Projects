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
import 'package:ai_notes_search_server/src/generated/notes/api_provider_summary.dart'
    as _ifbd2ay4;
import 'package:ai_notes_search_server/src/generated/notes/note_document.dart'
    as _ice8n31r;
import 'package:ai_notes_search_server/src/generated/notes/question_log.dart'
    as _i3fst29i;
import 'package:ai_notes_search_server/src/generated/notes/search_hit.dart'
    as _isdayf8j;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'notes/api_provider_config.dart' as _id9i7b41;
import 'notes/api_provider_summary.dart' as _imuw9tcw;
import 'notes/ask_result.dart' as _igfb9c6l;
import 'notes/note_chunk.dart' as _imu9l1xa;
import 'notes/note_document.dart' as _i4m9n6n9;
import 'notes/question_log.dart' as _inwrqfmy;
import 'notes/search_hit.dart' as _i7sfi3pi;
import 'notes/user_profile.dart' as _i0jd73p9;
export 'greetings/greeting.dart';
export 'notes/api_provider_config.dart';
export 'notes/api_provider_summary.dart';
export 'notes/ask_result.dart';
export 'notes/note_chunk.dart';
export 'notes/note_document.dart';
export 'notes/question_log.dart';
export 'notes/search_hit.dart';
export 'notes/user_profile.dart';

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
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_id9i7b41.ApiProviderConfig>,
          _is.getType<_imuw9tcw.ApiProviderSummary>,
          _is.getType<_igfb9c6l.AskResult>,
          _is.getType<_imu9l1xa.NoteChunk>,
          _is.getType<_i4m9n6n9.NoteDocument>,
          _is.getType<_inwrqfmy.QuestionLog>,
          _is.getType<_i7sfi3pi.SearchHit>,
          _is.getType<_i0jd73p9.UserProfile>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_id9i7b41.ApiProviderConfig?>,
          _is.getType<_imuw9tcw.ApiProviderSummary?>,
          _is.getType<_igfb9c6l.AskResult?>,
          _is.getType<_imu9l1xa.NoteChunk?>,
          _is.getType<_i4m9n6n9.NoteDocument?>,
          _is.getType<_inwrqfmy.QuestionLog?>,
          _is.getType<_i7sfi3pi.SearchHit?>,
          _is.getType<_i0jd73p9.UserProfile?>,
          _is.getType<List<_i7sfi3pi.SearchHit>>,
          _is.getType<List<String>>,
          _is.getType<List<_ice8n31r.NoteDocument>>,
          _is.getType<List<_ifbd2ay4.ApiProviderSummary>>,
          _is.getType<List<_isdayf8j.SearchHit>>,
          _is.getType<List<_i3fst29i.QuestionLog>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'ApiProviderConfig',
          'ApiProviderSummary',
          'AskResult',
          'NoteChunk',
          'NoteDocument',
          'QuestionLog',
          'SearchHit',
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
      name: 'api_provider_config',
      dartName: 'ApiProviderConfig',
      schema: 'public',
      module: 'ai_notes_search',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'providerName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'baseUrl',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'modelName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'apiKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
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
          indexName: 'api_provider_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'updatedAt',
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
      name: 'note_chunk',
      dartName: 'NoteChunk',
      schema: 'public',
      module: 'ai_notes_search',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'documentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'chunkIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'content',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'embeddingJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'tokenCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'note_chunk_fk_0',
          columns: ['documentId'],
          referenceTable: 'note_document',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'note_chunk_doc_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'documentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'chunkIndex',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'note_chunk_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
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
      name: 'note_document',
      dartName: 'NoteDocument',
      schema: 'public',
      module: 'ai_notes_search',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rawText',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'chunkCount',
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
          indexName: 'note_document_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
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
      name: 'question_log',
      dartName: 'QuestionLog',
      schema: 'public',
      module: 'ai_notes_search',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'question',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'answerSummary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'citedChunkIdsJson',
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
          indexName: 'question_log_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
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
      module: 'ai_notes_search',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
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
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_profile_auth_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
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

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _id9i7b41.ApiProviderConfig) {
      return _id9i7b41.ApiProviderConfig.fromJson(data) as T;
    }
    if (t == _imuw9tcw.ApiProviderSummary) {
      return _imuw9tcw.ApiProviderSummary.fromJson(data) as T;
    }
    if (t == _igfb9c6l.AskResult) {
      return _igfb9c6l.AskResult.fromJson(data) as T;
    }
    if (t == _imu9l1xa.NoteChunk) {
      return _imu9l1xa.NoteChunk.fromJson(data) as T;
    }
    if (t == _i4m9n6n9.NoteDocument) {
      return _i4m9n6n9.NoteDocument.fromJson(data) as T;
    }
    if (t == _inwrqfmy.QuestionLog) {
      return _inwrqfmy.QuestionLog.fromJson(data) as T;
    }
    if (t == _i7sfi3pi.SearchHit) {
      return _i7sfi3pi.SearchHit.fromJson(data) as T;
    }
    if (t == _i0jd73p9.UserProfile) {
      return _i0jd73p9.UserProfile.fromJson(data) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_id9i7b41.ApiProviderConfig?>()) {
      return (data != null ? _id9i7b41.ApiProviderConfig.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imuw9tcw.ApiProviderSummary?>()) {
      return (data != null ? _imuw9tcw.ApiProviderSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igfb9c6l.AskResult?>()) {
      return (data != null ? _igfb9c6l.AskResult.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imu9l1xa.NoteChunk?>()) {
      return (data != null ? _imu9l1xa.NoteChunk.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i4m9n6n9.NoteDocument?>()) {
      return (data != null ? _i4m9n6n9.NoteDocument.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inwrqfmy.QuestionLog?>()) {
      return (data != null ? _inwrqfmy.QuestionLog.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7sfi3pi.SearchHit?>()) {
      return (data != null ? _i7sfi3pi.SearchHit.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0jd73p9.UserProfile?>()) {
      return (data != null ? _i0jd73p9.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_i7sfi3pi.SearchHit>) {
      return (data as List)
              .map((e) => deserialize<_i7sfi3pi.SearchHit>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ice8n31r.NoteDocument>) {
      return (data as List)
              .map((e) => deserialize<_ice8n31r.NoteDocument>(e))
              .toList()
          as T;
    }
    if (t == List<_ifbd2ay4.ApiProviderSummary>) {
      return (data as List)
              .map((e) => deserialize<_ifbd2ay4.ApiProviderSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_isdayf8j.SearchHit>) {
      return (data as List)
              .map((e) => deserialize<_isdayf8j.SearchHit>(e))
              .toList()
          as T;
    }
    if (t == List<_i3fst29i.QuestionLog>) {
      return (data as List)
              .map((e) => deserialize<_i3fst29i.QuestionLog>(e))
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
      _izw8z7ou.Greeting => 'Greeting',
      _id9i7b41.ApiProviderConfig => 'ApiProviderConfig',
      _imuw9tcw.ApiProviderSummary => 'ApiProviderSummary',
      _igfb9c6l.AskResult => 'AskResult',
      _imu9l1xa.NoteChunk => 'NoteChunk',
      _i4m9n6n9.NoteDocument => 'NoteDocument',
      _inwrqfmy.QuestionLog => 'QuestionLog',
      _i7sfi3pi.SearchHit => 'SearchHit',
      _i0jd73p9.UserProfile => 'UserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'ai_notes_search.',
        '',
      );
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _id9i7b41.ApiProviderConfig():
        return 'ApiProviderConfig';
      case _imuw9tcw.ApiProviderSummary():
        return 'ApiProviderSummary';
      case _igfb9c6l.AskResult():
        return 'AskResult';
      case _imu9l1xa.NoteChunk():
        return 'NoteChunk';
      case _i4m9n6n9.NoteDocument():
        return 'NoteDocument';
      case _inwrqfmy.QuestionLog():
        return 'QuestionLog';
      case _i7sfi3pi.SearchHit():
        return 'SearchHit';
      case _i0jd73p9.UserProfile():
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
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'ApiProviderConfig') {
      return deserialize<_id9i7b41.ApiProviderConfig>(data['data']);
    }
    if (dataClassName == 'ApiProviderSummary') {
      return deserialize<_imuw9tcw.ApiProviderSummary>(data['data']);
    }
    if (dataClassName == 'AskResult') {
      return deserialize<_igfb9c6l.AskResult>(data['data']);
    }
    if (dataClassName == 'NoteChunk') {
      return deserialize<_imu9l1xa.NoteChunk>(data['data']);
    }
    if (dataClassName == 'NoteDocument') {
      return deserialize<_i4m9n6n9.NoteDocument>(data['data']);
    }
    if (dataClassName == 'QuestionLog') {
      return deserialize<_inwrqfmy.QuestionLog>(data['data']);
    }
    if (dataClassName == 'SearchHit') {
      return deserialize<_i7sfi3pi.SearchHit>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_i0jd73p9.UserProfile>(data['data']);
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
    _iais.Protocol().registerHostProtocol('ai_notes_search', this);
    _iacs.Protocol().registerHostProtocol('ai_notes_search', this);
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
      case _id9i7b41.ApiProviderConfig:
        return _id9i7b41.ApiProviderConfig.t;
      case _imu9l1xa.NoteChunk:
        return _imu9l1xa.NoteChunk.t;
      case _i4m9n6n9.NoteDocument:
        return _i4m9n6n9.NoteDocument.t;
      case _inwrqfmy.QuestionLog:
        return _inwrqfmy.QuestionLog.t;
      case _i0jd73p9.UserProfile:
        return _i0jd73p9.UserProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'ai_notes_search';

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
