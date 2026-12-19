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

abstract class Idea
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Idea._({
    this.id,
    required this.roomId,
    this.challengeId,
    required this.title,
    required this.description,
    required this.authorUserId,
    required this.authorName,
    int? supportCount,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : supportCount = supportCount ?? 0,
       status = status ?? 'submitted',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Idea({
    int? id,
    required int roomId,
    int? challengeId,
    required String title,
    required String description,
    required _isc.UuidValue authorUserId,
    required String authorName,
    int? supportCount,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _IdeaImpl;

  factory Idea.fromJson(Map<String, dynamic> jsonSerialization) {
    return Idea(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      challengeId: jsonSerialization['challengeId'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      authorUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authorUserId'],
      ),
      authorName: jsonSerialization['authorName'] as String,
      supportCount: jsonSerialization['supportCount'] as int?,
      status: jsonSerialization['status'] as String?,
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

  int? challengeId;

  String title;

  String description;

  _isc.UuidValue authorUserId;

  String authorName;

  int supportCount;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Idea]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Idea copyWith({
    int? id,
    int? roomId,
    int? challengeId,
    String? title,
    String? description,
    _isc.UuidValue? authorUserId,
    String? authorName,
    int? supportCount,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Idea',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (challengeId != null) 'challengeId': challengeId,
      'title': title,
      'description': description,
      'authorUserId': authorUserId.toJson(),
      'authorName': authorName,
      'supportCount': supportCount,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Idea',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (challengeId != null) 'challengeId': challengeId,
      'title': title,
      'description': description,
      'authorUserId': authorUserId.toJson(),
      'authorName': authorName,
      'supportCount': supportCount,
      'status': status,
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

class _IdeaImpl extends Idea {
  _IdeaImpl({
    int? id,
    required int roomId,
    int? challengeId,
    required String title,
    required String description,
    required _isc.UuidValue authorUserId,
    required String authorName,
    int? supportCount,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         challengeId: challengeId,
         title: title,
         description: description,
         authorUserId: authorUserId,
         authorName: authorName,
         supportCount: supportCount,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Idea]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Idea copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? challengeId = _Undefined,
    String? title,
    String? description,
    _isc.UuidValue? authorUserId,
    String? authorName,
    int? supportCount,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Idea(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      challengeId: challengeId is int? ? challengeId : this.challengeId,
      title: title ?? this.title,
      description: description ?? this.description,
      authorUserId: authorUserId ?? this.authorUserId,
      authorName: authorName ?? this.authorName,
      supportCount: supportCount ?? this.supportCount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
