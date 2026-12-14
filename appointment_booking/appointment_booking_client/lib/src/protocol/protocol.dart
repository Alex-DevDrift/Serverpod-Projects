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
import 'package:appointment_booking_client/src/protocol/appointment.dart'
    as _ild2lrd1;
import 'package:appointment_booking_client/src/protocol/appointment_reminder.dart'
    as _id0j2aqo;
import 'package:appointment_booking_client/src/protocol/availability_rule.dart'
    as _iuqjxpvg;
import 'package:appointment_booking_client/src/protocol/provider.dart'
    as _ikk7inny;
import 'package:appointment_booking_client/src/protocol/time_slot.dart'
    as _izd6ljg3;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'appointment.dart' as _ihhna9u8;
import 'appointment_reminder.dart' as _ihqzr8n1;
import 'appointment_reminder_payload.dart' as _ito4tq6h;
import 'availability_rule.dart' as _icjpw6u7;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'provider.dart' as _ik275dx6;
import 'time_slot.dart' as _iy5d0enz;
import 'user_profile.dart' as _ir2mn8w1;
export 'appointment.dart';
export 'appointment_reminder.dart';
export 'appointment_reminder_payload.dart';
export 'availability_rule.dart';
export 'greetings/greeting.dart';
export 'provider.dart';
export 'time_slot.dart';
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
          _isc.getType<_ihhna9u8.Appointment>,
          _isc.getType<_ihqzr8n1.AppointmentReminder>,
          _isc.getType<_ito4tq6h.AppointmentReminderPayload>,
          _isc.getType<_icjpw6u7.AvailabilityRule>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ik275dx6.Provider>,
          _isc.getType<_iy5d0enz.TimeSlot>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_ihhna9u8.Appointment?>,
          _isc.getType<_ihqzr8n1.AppointmentReminder?>,
          _isc.getType<_ito4tq6h.AppointmentReminderPayload?>,
          _isc.getType<_icjpw6u7.AvailabilityRule?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ik275dx6.Provider?>,
          _isc.getType<_iy5d0enz.TimeSlot?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<List<_izd6ljg3.TimeSlot>>,
          _isc.getType<List<_ild2lrd1.Appointment>>,
          _isc.getType<List<_id0j2aqo.AppointmentReminder>>,
          _isc.getType<List<_ikk7inny.Provider>>,
          _isc.getType<List<_iuqjxpvg.AvailabilityRule>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Appointment',
          'AppointmentReminder',
          'AppointmentReminderPayload',
          'AvailabilityRule',
          'Greeting',
          'Provider',
          'TimeSlot',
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

    if (t == _ihhna9u8.Appointment) {
      return _ihhna9u8.Appointment.fromJson(data) as T;
    }
    if (t == _ihqzr8n1.AppointmentReminder) {
      return _ihqzr8n1.AppointmentReminder.fromJson(data) as T;
    }
    if (t == _ito4tq6h.AppointmentReminderPayload) {
      return _ito4tq6h.AppointmentReminderPayload.fromJson(data) as T;
    }
    if (t == _icjpw6u7.AvailabilityRule) {
      return _icjpw6u7.AvailabilityRule.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ik275dx6.Provider) {
      return _ik275dx6.Provider.fromJson(data) as T;
    }
    if (t == _iy5d0enz.TimeSlot) {
      return _iy5d0enz.TimeSlot.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_ihhna9u8.Appointment?>()) {
      return (data != null ? _ihhna9u8.Appointment.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihqzr8n1.AppointmentReminder?>()) {
      return (data != null
              ? _ihqzr8n1.AppointmentReminder.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ito4tq6h.AppointmentReminderPayload?>()) {
      return (data != null
              ? _ito4tq6h.AppointmentReminderPayload.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_icjpw6u7.AvailabilityRule?>()) {
      return (data != null ? _icjpw6u7.AvailabilityRule.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ik275dx6.Provider?>()) {
      return (data != null ? _ik275dx6.Provider.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iy5d0enz.TimeSlot?>()) {
      return (data != null ? _iy5d0enz.TimeSlot.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_izd6ljg3.TimeSlot>) {
      return (data as List)
              .map((e) => deserialize<_izd6ljg3.TimeSlot>(e))
              .toList()
          as T;
    }
    if (t == List<_ild2lrd1.Appointment>) {
      return (data as List)
              .map((e) => deserialize<_ild2lrd1.Appointment>(e))
              .toList()
          as T;
    }
    if (t == List<_id0j2aqo.AppointmentReminder>) {
      return (data as List)
              .map((e) => deserialize<_id0j2aqo.AppointmentReminder>(e))
              .toList()
          as T;
    }
    if (t == List<_ikk7inny.Provider>) {
      return (data as List)
              .map((e) => deserialize<_ikk7inny.Provider>(e))
              .toList()
          as T;
    }
    if (t == List<_iuqjxpvg.AvailabilityRule>) {
      return (data as List)
              .map((e) => deserialize<_iuqjxpvg.AvailabilityRule>(e))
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
      _ihhna9u8.Appointment => 'Appointment',
      _ihqzr8n1.AppointmentReminder => 'AppointmentReminder',
      _ito4tq6h.AppointmentReminderPayload => 'AppointmentReminderPayload',
      _icjpw6u7.AvailabilityRule => 'AvailabilityRule',
      _izw8z7ou.Greeting => 'Greeting',
      _ik275dx6.Provider => 'Provider',
      _iy5d0enz.TimeSlot => 'TimeSlot',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'appointment_booking.',
        '',
      );
    }

    switch (data) {
      case _ihhna9u8.Appointment():
        return 'Appointment';
      case _ihqzr8n1.AppointmentReminder():
        return 'AppointmentReminder';
      case _ito4tq6h.AppointmentReminderPayload():
        return 'AppointmentReminderPayload';
      case _icjpw6u7.AvailabilityRule():
        return 'AvailabilityRule';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ik275dx6.Provider():
        return 'Provider';
      case _iy5d0enz.TimeSlot():
        return 'TimeSlot';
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
    if (dataClassName == 'Appointment') {
      return deserialize<_ihhna9u8.Appointment>(data['data']);
    }
    if (dataClassName == 'AppointmentReminder') {
      return deserialize<_ihqzr8n1.AppointmentReminder>(data['data']);
    }
    if (dataClassName == 'AppointmentReminderPayload') {
      return deserialize<_ito4tq6h.AppointmentReminderPayload>(data['data']);
    }
    if (dataClassName == 'AvailabilityRule') {
      return deserialize<_icjpw6u7.AvailabilityRule>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Provider') {
      return deserialize<_ik275dx6.Provider>(data['data']);
    }
    if (dataClassName == 'TimeSlot') {
      return deserialize<_iy5d0enz.TimeSlot>(data['data']);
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
    _iaic.Protocol().registerHostProtocol('appointment_booking', this);
    _iacc.Protocol().registerHostProtocol('appointment_booking', this);
  }

  @override
  String getModuleName() => 'appointment_booking';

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
