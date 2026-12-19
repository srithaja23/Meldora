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
import 'challenge_status.dart' as _i79y6kyx;
import 'priority_level.dart' as _i5hi2tep;

abstract class Challenge
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Challenge._({
    this.id,
    required this.roomId,
    required this.title,
    required this.description,
    _i5hi2tep.PriorityLevel? priority,
    this.deadline,
    required this.createdByUserId,
    required this.createdByName,
    _i79y6kyx.ChallengeStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : priority = priority ?? _i5hi2tep.PriorityLevel.medium,
       status = status ?? _i79y6kyx.ChallengeStatus.open,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Challenge({
    int? id,
    required int roomId,
    required String title,
    required String description,
    _i5hi2tep.PriorityLevel? priority,
    DateTime? deadline,
    required _isc.UuidValue createdByUserId,
    required String createdByName,
    _i79y6kyx.ChallengeStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ChallengeImpl;

  factory Challenge.fromJson(Map<String, dynamic> jsonSerialization) {
    return Challenge(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      priority: jsonSerialization['priority'] == null
          ? null
          : _i5hi2tep.PriorityLevel.fromJson(
              (jsonSerialization['priority'] as String),
            ),
      deadline: jsonSerialization['deadline'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['deadline']),
      createdByUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['createdByUserId'],
      ),
      createdByName: jsonSerialization['createdByName'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _i79y6kyx.ChallengeStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  String title;

  String description;

  _i5hi2tep.PriorityLevel priority;

  DateTime? deadline;

  _isc.UuidValue createdByUserId;

  String createdByName;

  _i79y6kyx.ChallengeStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Challenge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Challenge copyWith({
    int? id,
    int? roomId,
    String? title,
    String? description,
    _i5hi2tep.PriorityLevel? priority,
    DateTime? deadline = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? createdByUserId,
    String? createdByName,
    _i79y6kyx.ChallengeStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Challenge',
      if (id != null) 'id': id,
      'roomId': roomId,
      'title': title,
      'description': description,
      'priority': priority.toJson(),
      if (deadline != null) 'deadline': deadline?.toJson(),
      'createdByUserId': createdByUserId.toJson(),
      'createdByName': createdByName,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Challenge',
      if (id != null) 'id': id,
      'roomId': roomId,
      'title': title,
      'description': description,
      'priority': priority.toJson(),
      if (deadline != null) 'deadline': deadline?.toJson(),
      'createdByUserId': createdByUserId.toJson(),
      'createdByName': createdByName,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChallengeImpl extends Challenge {
  _ChallengeImpl({
    int? id,
    required int roomId,
    required String title,
    required String description,
    _i5hi2tep.PriorityLevel? priority,
    DateTime? deadline,
    required _isc.UuidValue createdByUserId,
    required String createdByName,
    _i79y6kyx.ChallengeStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         title: title,
         description: description,
         priority: priority,
         deadline: deadline,
         createdByUserId: createdByUserId,
         createdByName: createdByName,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Challenge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Challenge copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? title,
    String? description,
    _i5hi2tep.PriorityLevel? priority,
    DateTime? deadline = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? createdByUserId,
    String? createdByName,
    _i79y6kyx.ChallengeStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Challenge(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      deadline: deadline is _isc.UndefinedSentinel ? this.deadline : deadline,
      createdByUserId: createdByUserId ?? this.createdByUserId,
      createdByName: createdByName ?? this.createdByName,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
