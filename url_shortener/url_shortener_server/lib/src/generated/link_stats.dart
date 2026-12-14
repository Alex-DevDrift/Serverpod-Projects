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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:url_shortener_server/src/generated/protocol.dart' as _iv8xejsy;
import 'daily_click_count.dart' as _iazidcfr;
import 'short_link.dart' as _irpwdsim;

abstract class LinkStats
    implements _is.SerializableModel, _is.ProtocolSerialization {
  LinkStats._({
    required this.link,
    required this.totalClicks,
    required this.dailyCounts,
  });

  factory LinkStats({
    required _irpwdsim.ShortLink link,
    required int totalClicks,
    required List<_iazidcfr.DailyClickCount> dailyCounts,
  }) = _LinkStatsImpl;

  factory LinkStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return LinkStats(
      link: _iv8xejsy.Protocol().deserialize<_irpwdsim.ShortLink>(
        jsonSerialization['link'],
      ),
      totalClicks: jsonSerialization['totalClicks'] as int,
      dailyCounts: _iv8xejsy.Protocol()
          .deserialize<List<_iazidcfr.DailyClickCount>>(
            jsonSerialization['dailyCounts'],
          ),
    );
  }

  _irpwdsim.ShortLink link;

  int totalClicks;

  List<_iazidcfr.DailyClickCount> dailyCounts;

  /// Returns a shallow copy of this [LinkStats]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LinkStats copyWith({
    _irpwdsim.ShortLink? link,
    int? totalClicks,
    List<_iazidcfr.DailyClickCount>? dailyCounts,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LinkStats',
      'link': link.toJson(),
      'totalClicks': totalClicks,
      'dailyCounts': dailyCounts.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LinkStats',
      'link': link.toJsonForProtocol(),
      'totalClicks': totalClicks,
      'dailyCounts': dailyCounts.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _LinkStatsImpl extends LinkStats {
  _LinkStatsImpl({
    required _irpwdsim.ShortLink link,
    required int totalClicks,
    required List<_iazidcfr.DailyClickCount> dailyCounts,
  }) : super._(
         link: link,
         totalClicks: totalClicks,
         dailyCounts: dailyCounts,
       );

  /// Returns a shallow copy of this [LinkStats]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LinkStats copyWith({
    _irpwdsim.ShortLink? link,
    int? totalClicks,
    List<_iazidcfr.DailyClickCount>? dailyCounts,
  }) {
    return LinkStats(
      link: link ?? this.link.copyWith(),
      totalClicks: totalClicks ?? this.totalClicks,
      dailyCounts:
          dailyCounts ?? this.dailyCounts.map((e0) => e0.copyWith()).toList(),
    );
  }
}
