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

abstract class DiscussionMessage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DiscussionMessage._({
    this.id,
    required this.roomId,
    this.ideaId,
    required this.authorUserId,
    required this.authorName,
    required this.content,
    bool? isAnnouncement,
    DateTime? createdAt,
  }) : isAnnouncement = isAnnouncement ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory DiscussionMessage({
    int? id,
    required int roomId,
    int? ideaId,
    required _isc.UuidValue authorUserId,
    required String authorName,
    required String content,
    bool? isAnnouncement,
    DateTime? createdAt,
  }) = _DiscussionMessageImpl;

  factory DiscussionMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return DiscussionMessage(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      ideaId: jsonSerialization['ideaId'] as int?,
      authorUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authorUserId'],
      ),
      authorName: jsonSerialization['authorName'] as String,
      content: jsonSerialization['content'] as String,
      isAnnouncement: jsonSerialization['isAnnouncement'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isAnnouncement'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  int? ideaId;

  _isc.UuidValue authorUserId;

  String authorName;

  String content;

  bool isAnnouncement;

  DateTime createdAt;

  /// Returns a shallow copy of this [DiscussionMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DiscussionMessage copyWith({
    int? id,
    int? roomId,
    int? ideaId,
    _isc.UuidValue? authorUserId,
    String? authorName,
    String? content,
    bool? isAnnouncement,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DiscussionMessage',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (ideaId != null) 'ideaId': ideaId,
      'authorUserId': authorUserId.toJson(),
      'authorName': authorName,
      'content': content,
      'isAnnouncement': isAnnouncement,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DiscussionMessage',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (ideaId != null) 'ideaId': ideaId,
      'authorUserId': authorUserId.toJson(),
      'authorName': authorName,
      'content': content,
      'isAnnouncement': isAnnouncement,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DiscussionMessageImpl extends DiscussionMessage {
  _DiscussionMessageImpl({
    int? id,
    required int roomId,
    int? ideaId,
    required _isc.UuidValue authorUserId,
    required String authorName,
    required String content,
    bool? isAnnouncement,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         ideaId: ideaId,
         authorUserId: authorUserId,
         authorName: authorName,
         content: content,
         isAnnouncement: isAnnouncement,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DiscussionMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DiscussionMessage copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? ideaId = _Undefined,
    _isc.UuidValue? authorUserId,
    String? authorName,
    String? content,
    bool? isAnnouncement,
    DateTime? createdAt,
  }) {
    return DiscussionMessage(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      ideaId: ideaId is int? ? ideaId : this.ideaId,
      authorUserId: authorUserId ?? this.authorUserId,
      authorName: authorName ?? this.authorName,
      content: content ?? this.content,
      isAnnouncement: isAnnouncement ?? this.isAnnouncement,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
