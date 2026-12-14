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

abstract class Poll
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Poll._({
    this.id,
    required this.question,
    required this.code,
    required this.hostSecret,
    required this.status,
    required this.isQuiz,
    this.correctOptionId,
    required this.createdAt,
  });

  factory Poll({
    int? id,
    required String question,
    required String code,
    required String hostSecret,
    required String status,
    required bool isQuiz,
    int? correctOptionId,
    required DateTime createdAt,
  }) = _PollImpl;

  factory Poll.fromJson(Map<String, dynamic> jsonSerialization) {
    return Poll(
      id: jsonSerialization['id'] as int?,
      question: jsonSerialization['question'] as String,
      code: jsonSerialization['code'] as String,
      hostSecret: jsonSerialization['hostSecret'] as String,
      status: jsonSerialization['status'] as String,
      isQuiz: _isc.BoolJsonExtension.fromJson(jsonSerialization['isQuiz']),
      correctOptionId: jsonSerialization['correctOptionId'] as int?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String question;

  String code;

  String hostSecret;

  String status;

  bool isQuiz;

  int? correctOptionId;

  DateTime createdAt;

  /// Returns a shallow copy of this [Poll]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Poll copyWith({
    int? id,
    String? question,
    String? code,
    String? hostSecret,
    String? status,
    bool? isQuiz,
    int? correctOptionId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Poll',
      if (id != null) 'id': id,
      'question': question,
      'code': code,
      'hostSecret': hostSecret,
      'status': status,
      'isQuiz': isQuiz,
      if (correctOptionId != null) 'correctOptionId': correctOptionId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Poll',
      if (id != null) 'id': id,
      'question': question,
      'code': code,
      'hostSecret': hostSecret,
      'status': status,
      'isQuiz': isQuiz,
      if (correctOptionId != null) 'correctOptionId': correctOptionId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PollImpl extends Poll {
  _PollImpl({
    int? id,
    required String question,
    required String code,
    required String hostSecret,
    required String status,
    required bool isQuiz,
    int? correctOptionId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         question: question,
         code: code,
         hostSecret: hostSecret,
         status: status,
         isQuiz: isQuiz,
         correctOptionId: correctOptionId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Poll]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Poll copyWith({
    Object? id = _Undefined,
    String? question,
    String? code,
    String? hostSecret,
    String? status,
    bool? isQuiz,
    Object? correctOptionId = _Undefined,
    DateTime? createdAt,
  }) {
    return Poll(
      id: id is int? ? id : this.id,
      question: question ?? this.question,
      code: code ?? this.code,
      hostSecret: hostSecret ?? this.hostSecret,
      status: status ?? this.status,
      isQuiz: isQuiz ?? this.isQuiz,
      correctOptionId: correctOptionId is int?
          ? correctOptionId
          : this.correctOptionId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
