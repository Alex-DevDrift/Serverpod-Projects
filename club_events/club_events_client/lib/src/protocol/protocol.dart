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
import 'package:club_events_client/src/protocol/event_reminder.dart'
    as _i0x7uldo;
import 'package:club_events_client/src/protocol/event_summary.dart'
    as _ido0qh9e;
import 'package:club_events_client/src/protocol/rsvp.dart' as _ip6dy555;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'event.dart' as _iu57571s;
import 'event_reminder.dart' as _iopdpkai;
import 'event_reminder_payload.dart' as _ior4e93p;
import 'event_summary.dart' as _i0yby4xs;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'rsvp.dart' as _ix8ad6lg;
import 'user_profile.dart' as _ir2mn8w1;
export 'event.dart';
export 'event_reminder.dart';
export 'event_reminder_payload.dart';
export 'event_summary.dart';
export 'greetings/greeting.dart';
export 'rsvp.dart';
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
          _isc.getType<_iu57571s.Event>,
          _isc.getType<_iopdpkai.EventReminder>,
          _isc.getType<_ior4e93p.EventReminderPayload>,
          _isc.getType<_i0yby4xs.EventSummary>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ix8ad6lg.Rsvp>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_iu57571s.Event?>,
          _isc.getType<_iopdpkai.EventReminder?>,
          _isc.getType<_ior4e93p.EventReminderPayload?>,
          _isc.getType<_i0yby4xs.EventSummary?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ix8ad6lg.Rsvp?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<List<_ido0qh9e.EventSummary>>,
          _isc.getType<List<_ip6dy555.Rsvp>>,
          _isc.getType<List<_i0x7uldo.EventReminder>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Event',
          'EventReminder',
          'EventReminderPayload',
          'EventSummary',
          'Greeting',
          'Rsvp',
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

    if (t == _iu57571s.Event) {
      return _iu57571s.Event.fromJson(data) as T;
    }
    if (t == _iopdpkai.EventReminder) {
      return _iopdpkai.EventReminder.fromJson(data) as T;
    }
    if (t == _ior4e93p.EventReminderPayload) {
      return _ior4e93p.EventReminderPayload.fromJson(data) as T;
    }
    if (t == _i0yby4xs.EventSummary) {
      return _i0yby4xs.EventSummary.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ix8ad6lg.Rsvp) {
      return _ix8ad6lg.Rsvp.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_iu57571s.Event?>()) {
      return (data != null ? _iu57571s.Event.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iopdpkai.EventReminder?>()) {
      return (data != null ? _iopdpkai.EventReminder.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ior4e93p.EventReminderPayload?>()) {
      return (data != null
              ? _ior4e93p.EventReminderPayload.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i0yby4xs.EventSummary?>()) {
      return (data != null ? _i0yby4xs.EventSummary.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ix8ad6lg.Rsvp?>()) {
      return (data != null ? _ix8ad6lg.Rsvp.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_ido0qh9e.EventSummary>) {
      return (data as List)
              .map((e) => deserialize<_ido0qh9e.EventSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ip6dy555.Rsvp>) {
      return (data as List).map((e) => deserialize<_ip6dy555.Rsvp>(e)).toList()
          as T;
    }
    if (t == List<_i0x7uldo.EventReminder>) {
      return (data as List)
              .map((e) => deserialize<_i0x7uldo.EventReminder>(e))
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
      _iu57571s.Event => 'Event',
      _iopdpkai.EventReminder => 'EventReminder',
      _ior4e93p.EventReminderPayload => 'EventReminderPayload',
      _i0yby4xs.EventSummary => 'EventSummary',
      _izw8z7ou.Greeting => 'Greeting',
      _ix8ad6lg.Rsvp => 'Rsvp',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('club_events.', '');
    }

    switch (data) {
      case _iu57571s.Event():
        return 'Event';
      case _iopdpkai.EventReminder():
        return 'EventReminder';
      case _ior4e93p.EventReminderPayload():
        return 'EventReminderPayload';
      case _i0yby4xs.EventSummary():
        return 'EventSummary';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ix8ad6lg.Rsvp():
        return 'Rsvp';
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
    if (dataClassName == 'Event') {
      return deserialize<_iu57571s.Event>(data['data']);
    }
    if (dataClassName == 'EventReminder') {
      return deserialize<_iopdpkai.EventReminder>(data['data']);
    }
    if (dataClassName == 'EventReminderPayload') {
      return deserialize<_ior4e93p.EventReminderPayload>(data['data']);
    }
    if (dataClassName == 'EventSummary') {
      return deserialize<_i0yby4xs.EventSummary>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Rsvp') {
      return deserialize<_ix8ad6lg.Rsvp>(data['data']);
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
    _iaic.Protocol().registerHostProtocol('club_events', this);
    _iacc.Protocol().registerHostProtocol('club_events', this);
  }

  @override
  String getModuleName() => 'club_events';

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
