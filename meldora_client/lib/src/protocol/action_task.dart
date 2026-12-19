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
import 'priority_level.dart' as _i5hi2tep;
import 'task_status.dart' as _ic097rko;

abstract class ActionTask
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActionTask._({
    this.id,
    required this.roomId,
    required this.organizationId,
    this.decisionId,
    required this.title,
    required this.description,
    this.assigneeUserId,
    this.assigneeName,
    required this.createdByUserId,
    _i5hi2tep.PriorityLevel? priority,
    _ic097rko.TaskStatus? status,
    this.deadline,
    int? progressPercent,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.completedAt,
  }) : priority = priority ?? _i5hi2tep.PriorityLevel.medium,
       status = status ?? _ic097rko.TaskStatus.pending,
       progressPercent = progressPercent ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory ActionTask({
    int? id,
    required int roomId,
    required int organizationId,
    int? decisionId,
    required String title,
    required String description,
    _isc.UuidValue? assigneeUserId,
    String? assigneeName,
    required _isc.UuidValue createdByUserId,
    _i5hi2tep.PriorityLevel? priority,
    _ic097rko.TaskStatus? status,
    DateTime? deadline,
    int? progressPercent,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt,
  }) = _ActionTaskImpl;

  factory ActionTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActionTask(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      organizationId: jsonSerialization['organizationId'] as int,
      decisionId: jsonSerialization['decisionId'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      assigneeUserId: jsonSerialization['assigneeUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['assigneeUserId'],
            ),
      assigneeName: jsonSerialization['assigneeName'] as String?,
      createdByUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['createdByUserId'],
      ),
      priority: jsonSerialization['priority'] == null
          ? null
          : _i5hi2tep.PriorityLevel.fromJson(
              (jsonSerialization['priority'] as String),
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _ic097rko.TaskStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      deadline: jsonSerialization['deadline'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['deadline']),
      progressPercent: jsonSerialization['progressPercent'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  int organizationId;

  int? decisionId;

  String title;

  String description;

  _isc.UuidValue? assigneeUserId;

  String? assigneeName;

  _isc.UuidValue createdByUserId;

  _i5hi2tep.PriorityLevel priority;

  _ic097rko.TaskStatus status;

  DateTime? deadline;

  int progressPercent;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? completedAt;

  /// Returns a shallow copy of this [ActionTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActionTask copyWith({
    int? id,
    int? roomId,
    int? organizationId,
    int? decisionId,
    String? title,
    String? description,
    _isc.UuidValue? assigneeUserId = const _isc.$UndefinedUuidValue(),
    String? assigneeName,
    _isc.UuidValue? createdByUserId,
    _i5hi2tep.PriorityLevel? priority,
    _ic097rko.TaskStatus? status,
    DateTime? deadline = const _isc.$UndefinedDateTime(),
    int? progressPercent,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActionTask',
      if (id != null) 'id': id,
      'roomId': roomId,
      'organizationId': organizationId,
      if (decisionId != null) 'decisionId': decisionId,
      'title': title,
      'description': description,
      if (assigneeUserId != null) 'assigneeUserId': assigneeUserId?.toJson(),
      if (assigneeName != null) 'assigneeName': assigneeName,
      'createdByUserId': createdByUserId.toJson(),
      'priority': priority.toJson(),
      'status': status.toJson(),
      if (deadline != null) 'deadline': deadline?.toJson(),
      'progressPercent': progressPercent,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActionTask',
      if (id != null) 'id': id,
      'roomId': roomId,
      'organizationId': organizationId,
      if (decisionId != null) 'decisionId': decisionId,
      'title': title,
      'description': description,
      if (assigneeUserId != null) 'assigneeUserId': assigneeUserId?.toJson(),
      if (assigneeName != null) 'assigneeName': assigneeName,
      'createdByUserId': createdByUserId.toJson(),
      'priority': priority.toJson(),
      'status': status.toJson(),
      if (deadline != null) 'deadline': deadline?.toJson(),
      'progressPercent': progressPercent,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActionTaskImpl extends ActionTask {
  _ActionTaskImpl({
    int? id,
    required int roomId,
    required int organizationId,
    int? decisionId,
    required String title,
    required String description,
    _isc.UuidValue? assigneeUserId,
    String? assigneeName,
    required _isc.UuidValue createdByUserId,
    _i5hi2tep.PriorityLevel? priority,
    _ic097rko.TaskStatus? status,
    DateTime? deadline,
    int? progressPercent,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         organizationId: organizationId,
         decisionId: decisionId,
         title: title,
         description: description,
         assigneeUserId: assigneeUserId,
         assigneeName: assigneeName,
         createdByUserId: createdByUserId,
         priority: priority,
         status: status,
         deadline: deadline,
         progressPercent: progressPercent,
         createdAt: createdAt,
         updatedAt: updatedAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [ActionTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActionTask copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? organizationId,
    Object? decisionId = _Undefined,
    String? title,
    String? description,
    _isc.UuidValue? assigneeUserId = const _isc.$UndefinedUuidValue(),
    Object? assigneeName = _Undefined,
    _isc.UuidValue? createdByUserId,
    _i5hi2tep.PriorityLevel? priority,
    _ic097rko.TaskStatus? status,
    DateTime? deadline = const _isc.$UndefinedDateTime(),
    int? progressPercent,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  }) {
    return ActionTask(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      organizationId: organizationId ?? this.organizationId,
      decisionId: decisionId is int? ? decisionId : this.decisionId,
      title: title ?? this.title,
      description: description ?? this.description,
      assigneeUserId: assigneeUserId is _isc.UndefinedSentinel
          ? this.assigneeUserId
          : assigneeUserId,
      assigneeName: assigneeName is String? ? assigneeName : this.assigneeName,
      createdByUserId: createdByUserId ?? this.createdByUserId,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      deadline: deadline is _isc.UndefinedSentinel ? this.deadline : deadline,
      progressPercent: progressPercent ?? this.progressPercent,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}
