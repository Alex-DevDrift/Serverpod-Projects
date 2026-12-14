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
import 'greetings/greeting.dart' as _izw8z7ou;
import 'participant.dart' as _ih83ei55;
import 'poll.dart' as _i51ut19l;
import 'poll_option.dart' as _ivnf64zv;
import 'poll_results.dart' as _i0uaz1s5;
import 'vote.dart' as _idh2mpcr;
export 'greetings/greeting.dart';
export 'participant.dart';
export 'poll.dart';
export 'poll_option.dart';
export 'poll_results.dart';
export 'vote.dart';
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
          _isc.getType<_ih83ei55.Participant>,
          _isc.getType<_i51ut19l.Poll>,
          _isc.getType<_ivnf64zv.PollOption>,
          _isc.getType<_i0uaz1s5.PollResults>,
          _isc.getType<_idh2mpcr.Vote>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ih83ei55.Participant?>,
          _isc.getType<_i51ut19l.Poll?>,
          _isc.getType<_ivnf64zv.PollOption?>,
          _isc.getType<_i0uaz1s5.PollResults?>,
          _isc.getType<_idh2mpcr.Vote?>,
          _isc.getType<List<_ivnf64zv.PollOption>>,
          _isc.getType<List<String>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'Participant',
          'Poll',
          'PollOption',
          'PollResults',
          'Vote',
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
    if (t == _ih83ei55.Participant) {
      return _ih83ei55.Participant.fromJson(data) as T;
    }
    if (t == _i51ut19l.Poll) {
      return _i51ut19l.Poll.fromJson(data) as T;
    }
    if (t == _ivnf64zv.PollOption) {
      return _ivnf64zv.PollOption.fromJson(data) as T;
    }
    if (t == _i0uaz1s5.PollResults) {
      return _i0uaz1s5.PollResults.fromJson(data) as T;
    }
    if (t == _idh2mpcr.Vote) {
      return _idh2mpcr.Vote.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ih83ei55.Participant?>()) {
      return (data != null ? _ih83ei55.Participant.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i51ut19l.Poll?>()) {
      return (data != null ? _i51ut19l.Poll.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivnf64zv.PollOption?>()) {
      return (data != null ? _ivnf64zv.PollOption.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0uaz1s5.PollResults?>()) {
      return (data != null ? _i0uaz1s5.PollResults.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idh2mpcr.Vote?>()) {
      return (data != null ? _idh2mpcr.Vote.fromJson(data) : null) as T;
    }
    if (t == List<_ivnf64zv.PollOption>) {
      return (data as List)
              .map((e) => deserialize<_ivnf64zv.PollOption>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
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
      _ih83ei55.Participant => 'Participant',
      _i51ut19l.Poll => 'Poll',
      _ivnf64zv.PollOption => 'PollOption',
      _i0uaz1s5.PollResults => 'PollResults',
      _idh2mpcr.Vote => 'Vote',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('live_poll.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ih83ei55.Participant():
        return 'Participant';
      case _i51ut19l.Poll():
        return 'Poll';
      case _ivnf64zv.PollOption():
        return 'PollOption';
      case _i0uaz1s5.PollResults():
        return 'PollResults';
      case _idh2mpcr.Vote():
        return 'Vote';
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
    if (dataClassName == 'Participant') {
      return deserialize<_ih83ei55.Participant>(data['data']);
    }
    if (dataClassName == 'Poll') {
      return deserialize<_i51ut19l.Poll>(data['data']);
    }
    if (dataClassName == 'PollOption') {
      return deserialize<_ivnf64zv.PollOption>(data['data']);
    }
    if (dataClassName == 'PollResults') {
      return deserialize<_i0uaz1s5.PollResults>(data['data']);
    }
    if (dataClassName == 'Vote') {
      return deserialize<_idh2mpcr.Vote>(data['data']);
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
    _iaic.Protocol().registerHostProtocol('live_poll', this);
    _iacc.Protocol().registerHostProtocol('live_poll', this);
  }

  @override
  String getModuleName() => 'live_poll';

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
