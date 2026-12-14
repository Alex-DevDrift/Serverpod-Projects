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
import 'package:helpdesk_tickets_client/src/protocol/ticket.dart' as _ibwpxz18;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'ticket.dart' as _iw5evp47;
import 'ticket_comment.dart' as _i4ax3rq5;
import 'ticket_detail.dart' as _ie49657f;
import 'user_profile.dart' as _ir2mn8w1;
export 'greetings/greeting.dart';
export 'ticket.dart';
export 'ticket_comment.dart';
export 'ticket_detail.dart';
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
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iw5evp47.Ticket>,
          _isc.getType<_i4ax3rq5.TicketComment>,
          _isc.getType<_ie49657f.TicketDetail>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iw5evp47.Ticket?>,
          _isc.getType<_i4ax3rq5.TicketComment?>,
          _isc.getType<_ie49657f.TicketDetail?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<List<_i4ax3rq5.TicketComment>>,
          _isc.getType<List<_ibwpxz18.Ticket>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'Ticket',
          'TicketComment',
          'TicketDetail',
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
    if (t == _iw5evp47.Ticket) {
      return _iw5evp47.Ticket.fromJson(data) as T;
    }
    if (t == _i4ax3rq5.TicketComment) {
      return _i4ax3rq5.TicketComment.fromJson(data) as T;
    }
    if (t == _ie49657f.TicketDetail) {
      return _ie49657f.TicketDetail.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iw5evp47.Ticket?>()) {
      return (data != null ? _iw5evp47.Ticket.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4ax3rq5.TicketComment?>()) {
      return (data != null ? _i4ax3rq5.TicketComment.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ie49657f.TicketDetail?>()) {
      return (data != null ? _ie49657f.TicketDetail.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_i4ax3rq5.TicketComment>) {
      return (data as List)
              .map((e) => deserialize<_i4ax3rq5.TicketComment>(e))
              .toList()
          as T;
    }
    if (t == List<_ibwpxz18.Ticket>) {
      return (data as List)
              .map((e) => deserialize<_ibwpxz18.Ticket>(e))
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
      _iw5evp47.Ticket => 'Ticket',
      _i4ax3rq5.TicketComment => 'TicketComment',
      _ie49657f.TicketDetail => 'TicketDetail',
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
        'helpdesk_tickets.',
        '',
      );
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iw5evp47.Ticket():
        return 'Ticket';
      case _i4ax3rq5.TicketComment():
        return 'TicketComment';
      case _ie49657f.TicketDetail():
        return 'TicketDetail';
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
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Ticket') {
      return deserialize<_iw5evp47.Ticket>(data['data']);
    }
    if (dataClassName == 'TicketComment') {
      return deserialize<_i4ax3rq5.TicketComment>(data['data']);
    }
    if (dataClassName == 'TicketDetail') {
      return deserialize<_ie49657f.TicketDetail>(data['data']);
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
    _iaic.Protocol().registerHostProtocol('helpdesk_tickets', this);
    _iacc.Protocol().registerHostProtocol('helpdesk_tickets', this);
  }

  @override
  String getModuleName() => 'helpdesk_tickets';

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
