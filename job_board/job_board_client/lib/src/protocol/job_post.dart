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

abstract class JobPost
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JobPost._({
    this.id,
    required this.employerId,
    required this.title,
    required this.company,
    required this.jobType,
    required this.location,
    required this.description,
    required this.deadline,
    required this.status,
    required this.createdAt,
  });

  factory JobPost({
    int? id,
    required String employerId,
    required String title,
    required String company,
    required String jobType,
    required String location,
    required String description,
    required DateTime deadline,
    required String status,
    required DateTime createdAt,
  }) = _JobPostImpl;

  factory JobPost.fromJson(Map<String, dynamic> jsonSerialization) {
    return JobPost(
      id: jsonSerialization['id'] as int?,
      employerId: jsonSerialization['employerId'] as String,
      title: jsonSerialization['title'] as String,
      company: jsonSerialization['company'] as String,
      jobType: jsonSerialization['jobType'] as String,
      location: jsonSerialization['location'] as String,
      description: jsonSerialization['description'] as String,
      deadline: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['deadline'],
      ),
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String employerId;

  String title;

  String company;

  String jobType;

  String location;

  String description;

  DateTime deadline;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [JobPost]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JobPost copyWith({
    int? id,
    String? employerId,
    String? title,
    String? company,
    String? jobType,
    String? location,
    String? description,
    DateTime? deadline,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JobPost',
      if (id != null) 'id': id,
      'employerId': employerId,
      'title': title,
      'company': company,
      'jobType': jobType,
      'location': location,
      'description': description,
      'deadline': deadline.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JobPost',
      if (id != null) 'id': id,
      'employerId': employerId,
      'title': title,
      'company': company,
      'jobType': jobType,
      'location': location,
      'description': description,
      'deadline': deadline.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JobPostImpl extends JobPost {
  _JobPostImpl({
    int? id,
    required String employerId,
    required String title,
    required String company,
    required String jobType,
    required String location,
    required String description,
    required DateTime deadline,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         employerId: employerId,
         title: title,
         company: company,
         jobType: jobType,
         location: location,
         description: description,
         deadline: deadline,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [JobPost]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JobPost copyWith({
    Object? id = _Undefined,
    String? employerId,
    String? title,
    String? company,
    String? jobType,
    String? location,
    String? description,
    DateTime? deadline,
    String? status,
    DateTime? createdAt,
  }) {
    return JobPost(
      id: id is int? ? id : this.id,
      employerId: employerId ?? this.employerId,
      title: title ?? this.title,
      company: company ?? this.company,
      jobType: jobType ?? this.jobType,
      location: location ?? this.location,
      description: description ?? this.description,
      deadline: deadline ?? this.deadline,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
