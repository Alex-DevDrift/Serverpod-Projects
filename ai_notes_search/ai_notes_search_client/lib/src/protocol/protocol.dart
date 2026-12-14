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
import 'package:ai_notes_search_client/src/protocol/notes/api_provider_summary.dart'
    as _i7cddjbk;
import 'package:ai_notes_search_client/src/protocol/notes/note_document.dart'
    as _imaw8ult;
import 'package:ai_notes_search_client/src/protocol/notes/question_log.dart'
    as _i0frwaku;
import 'package:ai_notes_search_client/src/protocol/notes/search_hit.dart'
    as _iekdeylu;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_id9i7b41.ApiProviderConfig>,
          _isc.getType<_imuw9tcw.ApiProviderSummary>,
          _isc.getType<_igfb9c6l.AskResult>,
          _isc.getType<_imu9l1xa.NoteChunk>,
          _isc.getType<_i4m9n6n9.NoteDocument>,
          _isc.getType<_inwrqfmy.QuestionLog>,
          _isc.getType<_i7sfi3pi.SearchHit>,
          _isc.getType<_i0jd73p9.UserProfile>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_id9i7b41.ApiProviderConfig?>,
          _isc.getType<_imuw9tcw.ApiProviderSummary?>,
          _isc.getType<_igfb9c6l.AskResult?>,
          _isc.getType<_imu9l1xa.NoteChunk?>,
          _isc.getType<_i4m9n6n9.NoteDocument?>,
          _isc.getType<_inwrqfmy.QuestionLog?>,
          _isc.getType<_i7sfi3pi.SearchHit?>,
          _isc.getType<_i0jd73p9.UserProfile?>,
          _isc.getType<List<_i7sfi3pi.SearchHit>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_imaw8ult.NoteDocument>>,
          _isc.getType<List<_i7cddjbk.ApiProviderSummary>>,
          _isc.getType<List<_iekdeylu.SearchHit>>,
          _isc.getType<List<_i0frwaku.QuestionLog>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_id9i7b41.ApiProviderConfig?>()) {
      return (data != null ? _id9i7b41.ApiProviderConfig.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imuw9tcw.ApiProviderSummary?>()) {
      return (data != null ? _imuw9tcw.ApiProviderSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igfb9c6l.AskResult?>()) {
      return (data != null ? _igfb9c6l.AskResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imu9l1xa.NoteChunk?>()) {
      return (data != null ? _imu9l1xa.NoteChunk.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4m9n6n9.NoteDocument?>()) {
      return (data != null ? _i4m9n6n9.NoteDocument.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inwrqfmy.QuestionLog?>()) {
      return (data != null ? _inwrqfmy.QuestionLog.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7sfi3pi.SearchHit?>()) {
      return (data != null ? _i7sfi3pi.SearchHit.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0jd73p9.UserProfile?>()) {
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
    if (t == List<_imaw8ult.NoteDocument>) {
      return (data as List)
              .map((e) => deserialize<_imaw8ult.NoteDocument>(e))
              .toList()
          as T;
    }
    if (t == List<_i7cddjbk.ApiProviderSummary>) {
      return (data as List)
              .map((e) => deserialize<_i7cddjbk.ApiProviderSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_iekdeylu.SearchHit>) {
      return (data as List)
              .map((e) => deserialize<_iekdeylu.SearchHit>(e))
              .toList()
          as T;
    }
    if (t == List<_i0frwaku.QuestionLog>) {
      return (data as List)
              .map((e) => deserialize<_i0frwaku.QuestionLog>(e))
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
    _iaic.Protocol().registerHostProtocol('ai_notes_search', this);
    _iacc.Protocol().registerHostProtocol('ai_notes_search', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
