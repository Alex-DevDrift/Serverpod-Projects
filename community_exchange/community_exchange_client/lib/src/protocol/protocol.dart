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
import 'package:community_exchange_client/src/protocol/community.dart'
    as _ib0vqiy0;
import 'package:community_exchange_client/src/protocol/community_member.dart'
    as _itafwsi9;
import 'package:community_exchange_client/src/protocol/conversation.dart'
    as _ixhmsfzm;
import 'package:community_exchange_client/src/protocol/listing.dart'
    as _i9b8utf8;
import 'package:community_exchange_client/src/protocol/listing_photo.dart'
    as _isthpxct;
import 'package:community_exchange_client/src/protocol/message.dart'
    as _iqw7tkmm;
import 'package:community_exchange_client/src/protocol/moderation_action.dart'
    as _iclb8rgs;
import 'package:community_exchange_client/src/protocol/report.dart'
    as _ijbedjhy;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'community.dart' as _i2q09qvg;
import 'community_member.dart' as _i4so5yx4;
import 'conversation.dart' as _ineda879;
import 'expire_listing_payload.dart' as _irmnrv1l;
import 'favourite.dart' as _ivelwtaz;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'listing.dart' as _ir9e9w84;
import 'listing_photo.dart' as _itpieru1;
import 'message.dart' as _ify7mmka;
import 'moderation_action.dart' as _isprad2t;
import 'report.dart' as _i2t8i3ij;
import 'user_profile.dart' as _ir2mn8w1;
export 'community.dart';
export 'community_member.dart';
export 'conversation.dart';
export 'expire_listing_payload.dart';
export 'favourite.dart';
export 'greetings/greeting.dart';
export 'listing.dart';
export 'listing_photo.dart';
export 'message.dart';
export 'moderation_action.dart';
export 'report.dart';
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
          _isc.getType<_i2q09qvg.Community>,
          _isc.getType<_i4so5yx4.CommunityMember>,
          _isc.getType<_ineda879.Conversation>,
          _isc.getType<_irmnrv1l.ExpireListingPayload>,
          _isc.getType<_ivelwtaz.Favourite>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ir9e9w84.Listing>,
          _isc.getType<_itpieru1.ListingPhoto>,
          _isc.getType<_ify7mmka.Message>,
          _isc.getType<_isprad2t.ModerationAction>,
          _isc.getType<_i2t8i3ij.Report>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_i2q09qvg.Community?>,
          _isc.getType<_i4so5yx4.CommunityMember?>,
          _isc.getType<_ineda879.Conversation?>,
          _isc.getType<_irmnrv1l.ExpireListingPayload?>,
          _isc.getType<_ivelwtaz.Favourite?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ir9e9w84.Listing?>,
          _isc.getType<_itpieru1.ListingPhoto?>,
          _isc.getType<_ify7mmka.Message?>,
          _isc.getType<_isprad2t.ModerationAction?>,
          _isc.getType<_i2t8i3ij.Report?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<List<_iqw7tkmm.Message>>,
          _isc.getType<List<_ixhmsfzm.Conversation>>,
          _isc.getType<List<_ib0vqiy0.Community>>,
          _isc.getType<List<_isthpxct.ListingPhoto>>,
          _isc.getType<List<_i9b8utf8.Listing>>,
          _isc.getType<List<_ijbedjhy.Report>>,
          _isc.getType<List<_itafwsi9.CommunityMember>>,
          _isc.getType<List<_iclb8rgs.ModerationAction>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Community',
          'CommunityMember',
          'Conversation',
          'ExpireListingPayload',
          'Favourite',
          'Greeting',
          'Listing',
          'ListingPhoto',
          'Message',
          'ModerationAction',
          'Report',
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

    if (t == _i2q09qvg.Community) {
      return _i2q09qvg.Community.fromJson(data) as T;
    }
    if (t == _i4so5yx4.CommunityMember) {
      return _i4so5yx4.CommunityMember.fromJson(data) as T;
    }
    if (t == _ineda879.Conversation) {
      return _ineda879.Conversation.fromJson(data) as T;
    }
    if (t == _irmnrv1l.ExpireListingPayload) {
      return _irmnrv1l.ExpireListingPayload.fromJson(data) as T;
    }
    if (t == _ivelwtaz.Favourite) {
      return _ivelwtaz.Favourite.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ir9e9w84.Listing) {
      return _ir9e9w84.Listing.fromJson(data) as T;
    }
    if (t == _itpieru1.ListingPhoto) {
      return _itpieru1.ListingPhoto.fromJson(data) as T;
    }
    if (t == _ify7mmka.Message) {
      return _ify7mmka.Message.fromJson(data) as T;
    }
    if (t == _isprad2t.ModerationAction) {
      return _isprad2t.ModerationAction.fromJson(data) as T;
    }
    if (t == _i2t8i3ij.Report) {
      return _i2t8i3ij.Report.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_i2q09qvg.Community?>()) {
      return (data != null ? _i2q09qvg.Community.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4so5yx4.CommunityMember?>()) {
      return (data != null ? _i4so5yx4.CommunityMember.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ineda879.Conversation?>()) {
      return (data != null ? _ineda879.Conversation.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irmnrv1l.ExpireListingPayload?>()) {
      return (data != null
              ? _irmnrv1l.ExpireListingPayload.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ivelwtaz.Favourite?>()) {
      return (data != null ? _ivelwtaz.Favourite.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir9e9w84.Listing?>()) {
      return (data != null ? _ir9e9w84.Listing.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itpieru1.ListingPhoto?>()) {
      return (data != null ? _itpieru1.ListingPhoto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ify7mmka.Message?>()) {
      return (data != null ? _ify7mmka.Message.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_isprad2t.ModerationAction?>()) {
      return (data != null ? _isprad2t.ModerationAction.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2t8i3ij.Report?>()) {
      return (data != null ? _i2t8i3ij.Report.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_iqw7tkmm.Message>) {
      return (data as List)
              .map((e) => deserialize<_iqw7tkmm.Message>(e))
              .toList()
          as T;
    }
    if (t == List<_ixhmsfzm.Conversation>) {
      return (data as List)
              .map((e) => deserialize<_ixhmsfzm.Conversation>(e))
              .toList()
          as T;
    }
    if (t == List<_ib0vqiy0.Community>) {
      return (data as List)
              .map((e) => deserialize<_ib0vqiy0.Community>(e))
              .toList()
          as T;
    }
    if (t == List<_isthpxct.ListingPhoto>) {
      return (data as List)
              .map((e) => deserialize<_isthpxct.ListingPhoto>(e))
              .toList()
          as T;
    }
    if (t == List<_i9b8utf8.Listing>) {
      return (data as List)
              .map((e) => deserialize<_i9b8utf8.Listing>(e))
              .toList()
          as T;
    }
    if (t == List<_ijbedjhy.Report>) {
      return (data as List)
              .map((e) => deserialize<_ijbedjhy.Report>(e))
              .toList()
          as T;
    }
    if (t == List<_itafwsi9.CommunityMember>) {
      return (data as List)
              .map((e) => deserialize<_itafwsi9.CommunityMember>(e))
              .toList()
          as T;
    }
    if (t == List<_iclb8rgs.ModerationAction>) {
      return (data as List)
              .map((e) => deserialize<_iclb8rgs.ModerationAction>(e))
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
      _i2q09qvg.Community => 'Community',
      _i4so5yx4.CommunityMember => 'CommunityMember',
      _ineda879.Conversation => 'Conversation',
      _irmnrv1l.ExpireListingPayload => 'ExpireListingPayload',
      _ivelwtaz.Favourite => 'Favourite',
      _izw8z7ou.Greeting => 'Greeting',
      _ir9e9w84.Listing => 'Listing',
      _itpieru1.ListingPhoto => 'ListingPhoto',
      _ify7mmka.Message => 'Message',
      _isprad2t.ModerationAction => 'ModerationAction',
      _i2t8i3ij.Report => 'Report',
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
        'community_exchange.',
        '',
      );
    }

    switch (data) {
      case _i2q09qvg.Community():
        return 'Community';
      case _i4so5yx4.CommunityMember():
        return 'CommunityMember';
      case _ineda879.Conversation():
        return 'Conversation';
      case _irmnrv1l.ExpireListingPayload():
        return 'ExpireListingPayload';
      case _ivelwtaz.Favourite():
        return 'Favourite';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ir9e9w84.Listing():
        return 'Listing';
      case _itpieru1.ListingPhoto():
        return 'ListingPhoto';
      case _ify7mmka.Message():
        return 'Message';
      case _isprad2t.ModerationAction():
        return 'ModerationAction';
      case _i2t8i3ij.Report():
        return 'Report';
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
    if (dataClassName == 'Community') {
      return deserialize<_i2q09qvg.Community>(data['data']);
    }
    if (dataClassName == 'CommunityMember') {
      return deserialize<_i4so5yx4.CommunityMember>(data['data']);
    }
    if (dataClassName == 'Conversation') {
      return deserialize<_ineda879.Conversation>(data['data']);
    }
    if (dataClassName == 'ExpireListingPayload') {
      return deserialize<_irmnrv1l.ExpireListingPayload>(data['data']);
    }
    if (dataClassName == 'Favourite') {
      return deserialize<_ivelwtaz.Favourite>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Listing') {
      return deserialize<_ir9e9w84.Listing>(data['data']);
    }
    if (dataClassName == 'ListingPhoto') {
      return deserialize<_itpieru1.ListingPhoto>(data['data']);
    }
    if (dataClassName == 'Message') {
      return deserialize<_ify7mmka.Message>(data['data']);
    }
    if (dataClassName == 'ModerationAction') {
      return deserialize<_isprad2t.ModerationAction>(data['data']);
    }
    if (dataClassName == 'Report') {
      return deserialize<_i2t8i3ij.Report>(data['data']);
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
    _iaic.Protocol().registerHostProtocol('community_exchange', this);
    _iacc.Protocol().registerHostProtocol('community_exchange', this);
  }

  @override
  String getModuleName() => 'community_exchange';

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
