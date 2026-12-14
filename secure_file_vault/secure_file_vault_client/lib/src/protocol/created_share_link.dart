/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:secure_file_vault_client/src/protocol/protocol.dart'
    as _inrora22;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'share_link.dart' as _i71vg603;

abstract class CreatedShareLink
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CreatedShareLink._({
    required this.shareLink,
    required this.rawToken,
  });

  factory CreatedShareLink({
    required _i71vg603.ShareLink shareLink,
    required String rawToken,
  }) = _CreatedShareLinkImpl;

  factory CreatedShareLink.fromJson(Map<String, dynamic> jsonSerialization) {
    return CreatedShareLink(
      shareLink: _inrora22.Protocol().deserialize<_i71vg603.ShareLink>(
        jsonSerialization['shareLink'],
      ),
      rawToken: jsonSerialization['rawToken'] as String,
    );
  }

  _i71vg603.ShareLink shareLink;

  String rawToken;

  /// Returns a shallow copy of this [CreatedShareLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CreatedShareLink copyWith({
    _i71vg603.ShareLink? shareLink,
    String? rawToken,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CreatedShareLink',
      'shareLink': shareLink.toJson(),
      'rawToken': rawToken,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CreatedShareLink',
      'shareLink': shareLink.toJsonForProtocol(),
      'rawToken': rawToken,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CreatedShareLinkImpl extends CreatedShareLink {
  _CreatedShareLinkImpl({
    required _i71vg603.ShareLink shareLink,
    required String rawToken,
  }) : super._(
         shareLink: shareLink,
         rawToken: rawToken,
       );

  /// Returns a shallow copy of this [CreatedShareLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CreatedShareLink copyWith({
    _i71vg603.ShareLink? shareLink,
    String? rawToken,
  }) {
    return CreatedShareLink(
      shareLink: shareLink ?? this.shareLink.copyWith(),
      rawToken: rawToken ?? this.rawToken,
    );
  }
}
