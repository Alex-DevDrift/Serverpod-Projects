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
import 'package:job_board_client/src/protocol/application.dart' as _ixbs0sq8;
import 'package:job_board_client/src/protocol/job_post.dart' as _iy00qf8m;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'application.dart' as _ice4s91e;
import 'expire_job_payload.dart' as _i72rnd7n;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'job_post.dart' as _iwnw2e4v;
import 'resume_file.dart' as _irz54nw9;
import 'user_profile.dart' as _ir2mn8w1;
export 'application.dart';
export 'expire_job_payload.dart';
export 'greetings/greeting.dart';
export 'job_post.dart';
export 'resume_file.dart';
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
          _isc.getType<_ice4s91e.Application>,
          _isc.getType<_i72rnd7n.ExpireJobPayload>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iwnw2e4v.JobPost>,
          _isc.getType<_irz54nw9.ResumeFile>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_ice4s91e.Application?>,
          _isc.getType<_i72rnd7n.ExpireJobPayload?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iwnw2e4v.JobPost?>,
          _isc.getType<_irz54nw9.ResumeFile?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<List<_ixbs0sq8.Application>>,
          _isc.getType<List<_iy00qf8m.JobPost>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Application',
          'ExpireJobPayload',
          'Greeting',
          'JobPost',
          'ResumeFile',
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

    if (t == _ice4s91e.Application) {
      return _ice4s91e.Application.fromJson(data) as T;
    }
    if (t == _i72rnd7n.ExpireJobPayload) {
      return _i72rnd7n.ExpireJobPayload.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iwnw2e4v.JobPost) {
      return _iwnw2e4v.JobPost.fromJson(data) as T;
    }
    if (t == _irz54nw9.ResumeFile) {
      return _irz54nw9.ResumeFile.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_ice4s91e.Application?>()) {
      return (data != null ? _ice4s91e.Application.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i72rnd7n.ExpireJobPayload?>()) {
      return (data != null ? _i72rnd7n.ExpireJobPayload.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iwnw2e4v.JobPost?>()) {
      return (data != null ? _iwnw2e4v.JobPost.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irz54nw9.ResumeFile?>()) {
      return (data != null ? _irz54nw9.ResumeFile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_ixbs0sq8.Application>) {
      return (data as List)
              .map((e) => deserialize<_ixbs0sq8.Application>(e))
              .toList()
          as T;
    }
    if (t == List<_iy00qf8m.JobPost>) {
      return (data as List)
              .map((e) => deserialize<_iy00qf8m.JobPost>(e))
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
      _ice4s91e.Application => 'Application',
      _i72rnd7n.ExpireJobPayload => 'ExpireJobPayload',
      _izw8z7ou.Greeting => 'Greeting',
      _iwnw2e4v.JobPost => 'JobPost',
      _irz54nw9.ResumeFile => 'ResumeFile',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('job_board.', '');
    }

    switch (data) {
      case _ice4s91e.Application():
        return 'Application';
      case _i72rnd7n.ExpireJobPayload():
        return 'ExpireJobPayload';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iwnw2e4v.JobPost():
        return 'JobPost';
      case _irz54nw9.ResumeFile():
        return 'ResumeFile';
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
    if (dataClassName == 'Application') {
      return deserialize<_ice4s91e.Application>(data['data']);
    }
    if (dataClassName == 'ExpireJobPayload') {
      return deserialize<_i72rnd7n.ExpireJobPayload>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'JobPost') {
      return deserialize<_iwnw2e4v.JobPost>(data['data']);
    }
    if (dataClassName == 'ResumeFile') {
      return deserialize<_irz54nw9.ResumeFile>(data['data']);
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
    _iaic.Protocol().registerHostProtocol('job_board', this);
    _iacc.Protocol().registerHostProtocol('job_board', this);
  }

  @override
  String getModuleName() => 'job_board';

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
