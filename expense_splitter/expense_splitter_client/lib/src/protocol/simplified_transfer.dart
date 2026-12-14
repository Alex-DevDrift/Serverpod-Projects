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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class SimplifiedTransfer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SimplifiedTransfer._({
    required this.fromUserId,
    required this.fromName,
    required this.toUserId,
    required this.toName,
    required this.amountCents,
  });

  factory SimplifiedTransfer({
    required String fromUserId,
    required String fromName,
    required String toUserId,
    required String toName,
    required int amountCents,
  }) = _SimplifiedTransferImpl;

  factory SimplifiedTransfer.fromJson(Map<String, dynamic> jsonSerialization) {
    return SimplifiedTransfer(
      fromUserId: jsonSerialization['fromUserId'] as String,
      fromName: jsonSerialization['fromName'] as String,
      toUserId: jsonSerialization['toUserId'] as String,
      toName: jsonSerialization['toName'] as String,
      amountCents: jsonSerialization['amountCents'] as int,
    );
  }

  String fromUserId;

  String fromName;

  String toUserId;

  String toName;

  int amountCents;

  /// Returns a shallow copy of this [SimplifiedTransfer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SimplifiedTransfer copyWith({
    String? fromUserId,
    String? fromName,
    String? toUserId,
    String? toName,
    int? amountCents,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SimplifiedTransfer',
      'fromUserId': fromUserId,
      'fromName': fromName,
      'toUserId': toUserId,
      'toName': toName,
      'amountCents': amountCents,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SimplifiedTransfer',
      'fromUserId': fromUserId,
      'fromName': fromName,
      'toUserId': toUserId,
      'toName': toName,
      'amountCents': amountCents,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SimplifiedTransferImpl extends SimplifiedTransfer {
  _SimplifiedTransferImpl({
    required String fromUserId,
    required String fromName,
    required String toUserId,
    required String toName,
    required int amountCents,
  }) : super._(
         fromUserId: fromUserId,
         fromName: fromName,
         toUserId: toUserId,
         toName: toName,
         amountCents: amountCents,
       );

  /// Returns a shallow copy of this [SimplifiedTransfer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SimplifiedTransfer copyWith({
    String? fromUserId,
    String? fromName,
    String? toUserId,
    String? toName,
    int? amountCents,
  }) {
    return SimplifiedTransfer(
      fromUserId: fromUserId ?? this.fromUserId,
      fromName: fromName ?? this.fromName,
      toUserId: toUserId ?? this.toUserId,
      toName: toName ?? this.toName,
      amountCents: amountCents ?? this.amountCents,
    );
  }
}
