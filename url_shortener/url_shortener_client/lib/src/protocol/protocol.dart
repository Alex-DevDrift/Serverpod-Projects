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
import 'package:url_shortener_client/src/protocol/short_link.dart' as _ioewoswy;
import 'click.dart' as _ivejn2uu;
import 'daily_click_count.dart' as _iazidcfr;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'link_stats.dart' as _i4dzz8gg;
import 'short_link.dart' as _irpwdsim;
import 'user_profile.dart' as _ir2mn8w1;
export 'click.dart';
export 'daily_click_count.dart';
export 'greetings/greeting.dart';
export 'link_stats.dart';
export 'short_link.dart';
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
          _isc.getType<_ivejn2uu.Click>,
          _isc.getType<_iazidcfr.DailyClickCount>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i4dzz8gg.LinkStats>,
          _isc.getType<_irpwdsim.ShortLink>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_ivejn2uu.Click?>,
          _isc.getType<_iazidcfr.DailyClickCount?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_i4dzz8gg.LinkStats?>,
          _isc.getType<_irpwdsim.ShortLink?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<List<_iazidcfr.DailyClickCount>>,
          _isc.getType<List<_ioewoswy.ShortLink>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Click',
          'DailyClickCount',
          'Greeting',
          'LinkStats',
          'ShortLink',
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

    if (t == _ivejn2uu.Click) {
      return _ivejn2uu.Click.fromJson(data) as T;
    }
    if (t == _iazidcfr.DailyClickCount) {
      return _iazidcfr.DailyClickCount.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i4dzz8gg.LinkStats) {
      return _i4dzz8gg.LinkStats.fromJson(data) as T;
    }
    if (t == _irpwdsim.ShortLink) {
      return _irpwdsim.ShortLink.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_ivejn2uu.Click?>()) {
      return (data != null ? _ivejn2uu.Click.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iazidcfr.DailyClickCount?>()) {
      return (data != null ? _iazidcfr.DailyClickCount.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4dzz8gg.LinkStats?>()) {
      return (data != null ? _i4dzz8gg.LinkStats.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irpwdsim.ShortLink?>()) {
      return (data != null ? _irpwdsim.ShortLink.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_iazidcfr.DailyClickCount>) {
      return (data as List)
              .map((e) => deserialize<_iazidcfr.DailyClickCount>(e))
              .toList()
          as T;
    }
    if (t == List<_ioewoswy.ShortLink>) {
      return (data as List)
              .map((e) => deserialize<_ioewoswy.ShortLink>(e))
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
      _ivejn2uu.Click => 'Click',
      _iazidcfr.DailyClickCount => 'DailyClickCount',
      _izw8z7ou.Greeting => 'Greeting',
      _i4dzz8gg.LinkStats => 'LinkStats',
      _irpwdsim.ShortLink => 'ShortLink',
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
        'url_shortener.',
        '',
      );
    }

    switch (data) {
      case _ivejn2uu.Click():
        return 'Click';
      case _iazidcfr.DailyClickCount():
        return 'DailyClickCount';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i4dzz8gg.LinkStats():
        return 'LinkStats';
      case _irpwdsim.ShortLink():
        return 'ShortLink';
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
    if (dataClassName == 'Click') {
      return deserialize<_ivejn2uu.Click>(data['data']);
    }
    if (dataClassName == 'DailyClickCount') {
      return deserialize<_iazidcfr.DailyClickCount>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'LinkStats') {
      return deserialize<_i4dzz8gg.LinkStats>(data['data']);
    }
    if (dataClassName == 'ShortLink') {
      return deserialize<_irpwdsim.ShortLink>(data['data']);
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
    _iaic.Protocol().registerHostProtocol('url_shortener', this);
    _iacc.Protocol().registerHostProtocol('url_shortener', this);
  }

  @override
  String getModuleName() => 'url_shortener';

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
