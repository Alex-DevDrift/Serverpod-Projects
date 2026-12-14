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

abstract class DailyClickCount
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DailyClickCount._({
    required this.dateYmd,
    required this.count,
  });

  factory DailyClickCount({
    required String dateYmd,
    required int count,
  }) = _DailyClickCountImpl;

  factory DailyClickCount.fromJson(Map<String, dynamic> jsonSerialization) {
    return DailyClickCount(
      dateYmd: jsonSerialization['dateYmd'] as String,
      count: jsonSerialization['count'] as int,
    );
  }

  String dateYmd;

  int count;

  /// Returns a shallow copy of this [DailyClickCount]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DailyClickCount copyWith({
    String? dateYmd,
    int? count,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DailyClickCount',
      'dateYmd': dateYmd,
      'count': count,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DailyClickCount',
      'dateYmd': dateYmd,
      'count': count,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DailyClickCountImpl extends DailyClickCount {
  _DailyClickCountImpl({
    required String dateYmd,
    required int count,
  }) : super._(
         dateYmd: dateYmd,
         count: count,
       );

  /// Returns a shallow copy of this [DailyClickCount]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DailyClickCount copyWith({
    String? dateYmd,
    int? count,
  }) {
    return DailyClickCount(
      dateYmd: dateYmd ?? this.dateYmd,
      count: count ?? this.count,
    );
  }
}
