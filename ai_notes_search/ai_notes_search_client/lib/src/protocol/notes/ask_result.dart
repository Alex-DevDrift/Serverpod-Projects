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
import 'package:ai_notes_search_client/src/protocol/protocol.dart' as _iizjbp8d;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../notes/search_hit.dart' as _iaon0r3r;

abstract class AskResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AskResult._({
    required this.question,
    required this.answerSummary,
    required this.mode,
    required this.hits,
    required this.loggedAt,
  });

  factory AskResult({
    required String question,
    required String answerSummary,
    required String mode,
    required List<_iaon0r3r.SearchHit> hits,
    required DateTime loggedAt,
  }) = _AskResultImpl;

  factory AskResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return AskResult(
      question: jsonSerialization['question'] as String,
      answerSummary: jsonSerialization['answerSummary'] as String,
      mode: jsonSerialization['mode'] as String,
      hits: _iizjbp8d.Protocol().deserialize<List<_iaon0r3r.SearchHit>>(
        jsonSerialization['hits'],
      ),
      loggedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['loggedAt'],
      ),
    );
  }

  String question;

  String answerSummary;

  String mode;

  List<_iaon0r3r.SearchHit> hits;

  DateTime loggedAt;

  /// Returns a shallow copy of this [AskResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AskResult copyWith({
    String? question,
    String? answerSummary,
    String? mode,
    List<_iaon0r3r.SearchHit>? hits,
    DateTime? loggedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AskResult',
      'question': question,
      'answerSummary': answerSummary,
      'mode': mode,
      'hits': hits.toJson(valueToJson: (v) => v.toJson()),
      'loggedAt': loggedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AskResult',
      'question': question,
      'answerSummary': answerSummary,
      'mode': mode,
      'hits': hits.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'loggedAt': loggedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AskResultImpl extends AskResult {
  _AskResultImpl({
    required String question,
    required String answerSummary,
    required String mode,
    required List<_iaon0r3r.SearchHit> hits,
    required DateTime loggedAt,
  }) : super._(
         question: question,
         answerSummary: answerSummary,
         mode: mode,
         hits: hits,
         loggedAt: loggedAt,
       );

  /// Returns a shallow copy of this [AskResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AskResult copyWith({
    String? question,
    String? answerSummary,
    String? mode,
    List<_iaon0r3r.SearchHit>? hits,
    DateTime? loggedAt,
  }) {
    return AskResult(
      question: question ?? this.question,
      answerSummary: answerSummary ?? this.answerSummary,
      mode: mode ?? this.mode,
      hits: hits ?? this.hits.map((e0) => e0.copyWith()).toList(),
      loggedAt: loggedAt ?? this.loggedAt,
    );
  }
}
