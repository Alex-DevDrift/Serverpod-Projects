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
import 'package:live_poll_client/src/protocol/protocol.dart' as _iff50ykz;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'poll.dart' as _i51ut19l;
import 'poll_option.dart' as _ivnf64zv;

abstract class PollResults
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PollResults._({
    required this.poll,
    required this.options,
    required this.totalVotes,
  });

  factory PollResults({
    required _i51ut19l.Poll poll,
    required List<_ivnf64zv.PollOption> options,
    required int totalVotes,
  }) = _PollResultsImpl;

  factory PollResults.fromJson(Map<String, dynamic> jsonSerialization) {
    return PollResults(
      poll: _iff50ykz.Protocol().deserialize<_i51ut19l.Poll>(
        jsonSerialization['poll'],
      ),
      options: _iff50ykz.Protocol().deserialize<List<_ivnf64zv.PollOption>>(
        jsonSerialization['options'],
      ),
      totalVotes: jsonSerialization['totalVotes'] as int,
    );
  }

  _i51ut19l.Poll poll;

  List<_ivnf64zv.PollOption> options;

  int totalVotes;

  /// Returns a shallow copy of this [PollResults]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PollResults copyWith({
    _i51ut19l.Poll? poll,
    List<_ivnf64zv.PollOption>? options,
    int? totalVotes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PollResults',
      'poll': poll.toJson(),
      'options': options.toJson(valueToJson: (v) => v.toJson()),
      'totalVotes': totalVotes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PollResults',
      'poll': poll.toJsonForProtocol(),
      'options': options.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'totalVotes': totalVotes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PollResultsImpl extends PollResults {
  _PollResultsImpl({
    required _i51ut19l.Poll poll,
    required List<_ivnf64zv.PollOption> options,
    required int totalVotes,
  }) : super._(
         poll: poll,
         options: options,
         totalVotes: totalVotes,
       );

  /// Returns a shallow copy of this [PollResults]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PollResults copyWith({
    _i51ut19l.Poll? poll,
    List<_ivnf64zv.PollOption>? options,
    int? totalVotes,
  }) {
    return PollResults(
      poll: poll ?? this.poll.copyWith(),
      options: options ?? this.options.map((e0) => e0.copyWith()).toList(),
      totalVotes: totalVotes ?? this.totalVotes,
    );
  }
}
