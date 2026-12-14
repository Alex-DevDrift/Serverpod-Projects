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
import 'package:habit_tracker_client/src/protocol/due_reminder.dart'
    as _iv04r6sn;
import 'package:habit_tracker_client/src/protocol/habit_streak_summary.dart'
    as _icrbiafe;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'check_in.dart' as _if7ha0eo;
import 'due_reminder.dart' as _ieybwtvf;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'habit.dart' as _ico243dm;
import 'habit_streak_summary.dart' as _iyffyfr5;
import 'reminder_payload.dart' as _i6ndmtua;
import 'user_profile.dart' as _ir2mn8w1;
export 'check_in.dart';
export 'due_reminder.dart';
export 'greetings/greeting.dart';
export 'habit.dart';
export 'habit_streak_summary.dart';
export 'reminder_payload.dart';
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
          _isc.getType<_if7ha0eo.CheckIn>,
          _isc.getType<_ieybwtvf.DueReminder>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ico243dm.Habit>,
          _isc.getType<_iyffyfr5.HabitStreakSummary>,
          _isc.getType<_i6ndmtua.ReminderPayload>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_if7ha0eo.CheckIn?>,
          _isc.getType<_ieybwtvf.DueReminder?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ico243dm.Habit?>,
          _isc.getType<_iyffyfr5.HabitStreakSummary?>,
          _isc.getType<_i6ndmtua.ReminderPayload?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<List<_if7ha0eo.CheckIn>>,
          _isc.getType<List<_icrbiafe.HabitStreakSummary>>,
          _isc.getType<List<_iv04r6sn.DueReminder>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'CheckIn',
          'DueReminder',
          'Greeting',
          'Habit',
          'HabitStreakSummary',
          'ReminderPayload',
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

    if (t == _if7ha0eo.CheckIn) {
      return _if7ha0eo.CheckIn.fromJson(data) as T;
    }
    if (t == _ieybwtvf.DueReminder) {
      return _ieybwtvf.DueReminder.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ico243dm.Habit) {
      return _ico243dm.Habit.fromJson(data) as T;
    }
    if (t == _iyffyfr5.HabitStreakSummary) {
      return _iyffyfr5.HabitStreakSummary.fromJson(data) as T;
    }
    if (t == _i6ndmtua.ReminderPayload) {
      return _i6ndmtua.ReminderPayload.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_if7ha0eo.CheckIn?>()) {
      return (data != null ? _if7ha0eo.CheckIn.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ieybwtvf.DueReminder?>()) {
      return (data != null ? _ieybwtvf.DueReminder.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ico243dm.Habit?>()) {
      return (data != null ? _ico243dm.Habit.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iyffyfr5.HabitStreakSummary?>()) {
      return (data != null ? _iyffyfr5.HabitStreakSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6ndmtua.ReminderPayload?>()) {
      return (data != null ? _i6ndmtua.ReminderPayload.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_if7ha0eo.CheckIn>) {
      return (data as List)
              .map((e) => deserialize<_if7ha0eo.CheckIn>(e))
              .toList()
          as T;
    }
    if (t == List<_icrbiafe.HabitStreakSummary>) {
      return (data as List)
              .map((e) => deserialize<_icrbiafe.HabitStreakSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_iv04r6sn.DueReminder>) {
      return (data as List)
              .map((e) => deserialize<_iv04r6sn.DueReminder>(e))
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
      _if7ha0eo.CheckIn => 'CheckIn',
      _ieybwtvf.DueReminder => 'DueReminder',
      _izw8z7ou.Greeting => 'Greeting',
      _ico243dm.Habit => 'Habit',
      _iyffyfr5.HabitStreakSummary => 'HabitStreakSummary',
      _i6ndmtua.ReminderPayload => 'ReminderPayload',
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
        'habit_tracker.',
        '',
      );
    }

    switch (data) {
      case _if7ha0eo.CheckIn():
        return 'CheckIn';
      case _ieybwtvf.DueReminder():
        return 'DueReminder';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ico243dm.Habit():
        return 'Habit';
      case _iyffyfr5.HabitStreakSummary():
        return 'HabitStreakSummary';
      case _i6ndmtua.ReminderPayload():
        return 'ReminderPayload';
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
    if (dataClassName == 'CheckIn') {
      return deserialize<_if7ha0eo.CheckIn>(data['data']);
    }
    if (dataClassName == 'DueReminder') {
      return deserialize<_ieybwtvf.DueReminder>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Habit') {
      return deserialize<_ico243dm.Habit>(data['data']);
    }
    if (dataClassName == 'HabitStreakSummary') {
      return deserialize<_iyffyfr5.HabitStreakSummary>(data['data']);
    }
    if (dataClassName == 'ReminderPayload') {
      return deserialize<_i6ndmtua.ReminderPayload>(data['data']);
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
    _iaic.Protocol().registerHostProtocol('habit_tracker', this);
    _iacc.Protocol().registerHostProtocol('habit_tracker', this);
  }

  @override
  String getModuleName() => 'habit_tracker';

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
