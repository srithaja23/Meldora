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

abstract class TaskComment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TaskComment._({
    this.id,
    required this.taskId,
    required this.authorUserId,
    required this.authorName,
    required this.content,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory TaskComment({
    int? id,
    required int taskId,
    required _isc.UuidValue authorUserId,
    required String authorName,
    required String content,
    DateTime? createdAt,
  }) = _TaskCommentImpl;

  factory TaskComment.fromJson(Map<String, dynamic> jsonSerialization) {
    return TaskComment(
      id: jsonSerialization['id'] as int?,
      taskId: jsonSerialization['taskId'] as int,
      authorUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authorUserId'],
      ),
      authorName: jsonSerialization['authorName'] as String,
      content: jsonSerialization['content'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int taskId;

  _isc.UuidValue authorUserId;

  String authorName;

  String content;

  DateTime createdAt;

  /// Returns a shallow copy of this [TaskComment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TaskComment copyWith({
    int? id,
    int? taskId,
    _isc.UuidValue? authorUserId,
    String? authorName,
    String? content,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TaskComment',
      if (id != null) 'id': id,
      'taskId': taskId,
      'authorUserId': authorUserId.toJson(),
      'authorName': authorName,
      'content': content,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TaskComment',
      if (id != null) 'id': id,
      'taskId': taskId,
      'authorUserId': authorUserId.toJson(),
      'authorName': authorName,
      'content': content,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TaskCommentImpl extends TaskComment {
  _TaskCommentImpl({
    int? id,
    required int taskId,
    required _isc.UuidValue authorUserId,
    required String authorName,
    required String content,
    DateTime? createdAt,
  }) : super._(
         id: id,
         taskId: taskId,
         authorUserId: authorUserId,
         authorName: authorName,
         content: content,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TaskComment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TaskComment copyWith({
    Object? id = _Undefined,
    int? taskId,
    _isc.UuidValue? authorUserId,
    String? authorName,
    String? content,
    DateTime? createdAt,
  }) {
    return TaskComment(
      id: id is int? ? id : this.id,
      taskId: taskId ?? this.taskId,
      authorUserId: authorUserId ?? this.authorUserId,
      authorName: authorName ?? this.authorName,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
