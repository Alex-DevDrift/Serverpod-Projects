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
import 'package:appointment_booking_server/src/generated/appointment.dart'
    as _ihkmp6kr;
import 'package:appointment_booking_server/src/generated/appointment_reminder.dart'
    as _ikbarbwg;
import 'package:appointment_booking_server/src/generated/availability_rule.dart'
    as _i4rnoksv;
import 'package:appointment_booking_server/src/generated/provider.dart'
    as _if85gbkp;
import 'package:appointment_booking_server/src/generated/time_slot.dart'
    as _i1ny5jfm;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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
          _is.getType<_ihhna9u8.Appointment>,
          _is.getType<_ihqzr8n1.AppointmentReminder>,
          _is.getType<_ito4tq6h.AppointmentReminderPayload>,
          _is.getType<_icjpw6u7.AvailabilityRule>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ik275dx6.Provider>,
          _is.getType<_iy5d0enz.TimeSlot>,
          _is.getType<_ir2mn8w1.UserProfile>,
          _is.getType<_ihhna9u8.Appointment?>,
          _is.getType<_ihqzr8n1.AppointmentReminder?>,
          _is.getType<_ito4tq6h.AppointmentReminderPayload?>,
          _is.getType<_icjpw6u7.AvailabilityRule?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ik275dx6.Provider?>,
          _is.getType<_iy5d0enz.TimeSlot?>,
          _is.getType<_ir2mn8w1.UserProfile?>,
          _is.getType<List<_i1ny5jfm.TimeSlot>>,
          _is.getType<List<_ihkmp6kr.Appointment>>,
          _is.getType<List<_ikbarbwg.AppointmentReminder>>,
          _is.getType<List<_if85gbkp.Provider>>,
          _is.getType<List<_i4rnoksv.AvailabilityRule>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'appointment',
      dartName: 'Appointment',
      schema: 'public',
      module: 'appointment_booking',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'providerId',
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
          name: 'startsAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'endsAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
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
          indexName: 'appointment_provider_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'providerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'startsAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'appointment_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'startsAt',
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
      name: 'appointment_reminder',
      dartName: 'AppointmentReminder',
      schema: 'public',
      module: 'appointment_booking',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'appointmentId',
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
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dueAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'dismissed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'appointment_reminder_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'dismissed',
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
      name: 'availability_rule',
      dartName: 'AvailabilityRule',
      schema: 'public',
      module: 'appointment_booking',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'providerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'weekday',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'startMinute',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'endMinute',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'slotMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'availability_provider_day_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'providerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'weekday',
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
      name: 'provider',
      dartName: 'Provider',
      schema: 'public',
      module: 'appointment_booking',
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
          name: 'specialty',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'locationZone',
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
          indexName: 'provider_user_idx',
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
    _isp.TableDefinition(
      name: 'user_profile',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'appointment_booking',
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
          name: 'role',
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
    if (t == _is.getType<_ihhna9u8.Appointment?>()) {
      return (data != null ? _ihhna9u8.Appointment.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ihqzr8n1.AppointmentReminder?>()) {
      return (data != null
              ? _ihqzr8n1.AppointmentReminder.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ito4tq6h.AppointmentReminderPayload?>()) {
      return (data != null
              ? _ito4tq6h.AppointmentReminderPayload.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_icjpw6u7.AvailabilityRule?>()) {
      return (data != null ? _icjpw6u7.AvailabilityRule.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ik275dx6.Provider?>()) {
      return (data != null ? _ik275dx6.Provider.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iy5d0enz.TimeSlot?>()) {
      return (data != null ? _iy5d0enz.TimeSlot.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_i1ny5jfm.TimeSlot>) {
      return (data as List)
              .map((e) => deserialize<_i1ny5jfm.TimeSlot>(e))
              .toList()
          as T;
    }
    if (t == List<_ihkmp6kr.Appointment>) {
      return (data as List)
              .map((e) => deserialize<_ihkmp6kr.Appointment>(e))
              .toList()
          as T;
    }
    if (t == List<_ikbarbwg.AppointmentReminder>) {
      return (data as List)
              .map((e) => deserialize<_ikbarbwg.AppointmentReminder>(e))
              .toList()
          as T;
    }
    if (t == List<_if85gbkp.Provider>) {
      return (data as List)
              .map((e) => deserialize<_if85gbkp.Provider>(e))
              .toList()
          as T;
    }
    if (t == List<_i4rnoksv.AvailabilityRule>) {
      return (data as List)
              .map((e) => deserialize<_i4rnoksv.AvailabilityRule>(e))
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
    _iais.Protocol().registerHostProtocol('appointment_booking', this);
    _iacs.Protocol().registerHostProtocol('appointment_booking', this);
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
      case _ihhna9u8.Appointment:
        return _ihhna9u8.Appointment.t;
      case _ihqzr8n1.AppointmentReminder:
        return _ihqzr8n1.AppointmentReminder.t;
      case _icjpw6u7.AvailabilityRule:
        return _icjpw6u7.AvailabilityRule.t;
      case _ik275dx6.Provider:
        return _ik275dx6.Provider.t;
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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
