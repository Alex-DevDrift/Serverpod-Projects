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

abstract class QuestionLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuestionLog._({
    this.id,
    required this.ownerId,
    required this.question,
    required this.answerSummary,
    required this.citedChunkIdsJson,
    required this.createdAt,
  });

  factory QuestionLog({
    int? id,
    required _isc.UuidValue ownerId,
    required String question,
    required String answerSummary,
    required String citedChunkIdsJson,
    required DateTime createdAt,
  }) = _QuestionLogImpl;

  factory QuestionLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestionLog(
      id: jsonSerialization['id'] as int?,
      ownerId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      question: jsonSerialization['question'] as String,
      answerSummary: jsonSerialization['answerSummary'] as String,
      citedChunkIdsJson: jsonSerialization['citedChunkIdsJson'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue ownerId;

  String question;

  String answerSummary;

  String citedChunkIdsJson;

  DateTime createdAt;

  /// Returns a shallow copy of this [QuestionLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuestionLog copyWith({
    int? id,
    _isc.UuidValue? ownerId,
    String? question,
    String? answerSummary,
    String? citedChunkIdsJson,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestionLog',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'question': question,
      'answerSummary': answerSummary,
      'citedChunkIdsJson': citedChunkIdsJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestionLog',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'question': question,
      'answerSummary': answerSummary,
      'citedChunkIdsJson': citedChunkIdsJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuestionLogImpl extends QuestionLog {
  _QuestionLogImpl({
    int? id,
    required _isc.UuidValue ownerId,
    required String question,
    required String answerSummary,
    required String citedChunkIdsJson,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         question: question,
         answerSummary: answerSummary,
         citedChunkIdsJson: citedChunkIdsJson,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [QuestionLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuestionLog copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? ownerId,
    String? question,
    String? answerSummary,
    String? citedChunkIdsJson,
    DateTime? createdAt,
  }) {
    return QuestionLog(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      question: question ?? this.question,
      answerSummary: answerSummary ?? this.answerSummary,
      citedChunkIdsJson: citedChunkIdsJson ?? this.citedChunkIdsJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
