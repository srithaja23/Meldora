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
import 'notification_type.dart' as _igc0nsfd;

abstract class NotificationItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NotificationItem._({
    this.id,
    required this.recipientUserId,
    this.organizationId,
    this.roomId,
    required this.type,
    required this.title,
    required this.message,
    bool? isRead,
    DateTime? createdAt,
  }) : isRead = isRead ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory NotificationItem({
    int? id,
    required _isc.UuidValue recipientUserId,
    int? organizationId,
    int? roomId,
    required _igc0nsfd.NotificationType type,
    required String title,
    required String message,
    bool? isRead,
    DateTime? createdAt,
  }) = _NotificationItemImpl;

  factory NotificationItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return NotificationItem(
      id: jsonSerialization['id'] as int?,
      recipientUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['recipientUserId'],
      ),
      organizationId: jsonSerialization['organizationId'] as int?,
      roomId: jsonSerialization['roomId'] as int?,
      type: _igc0nsfd.NotificationType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      title: jsonSerialization['title'] as String,
      message: jsonSerialization['message'] as String,
      isRead: jsonSerialization['isRead'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isRead']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue recipientUserId;

  int? organizationId;

  int? roomId;

  _igc0nsfd.NotificationType type;

  String title;

  String message;

  bool isRead;

  DateTime createdAt;

  /// Returns a shallow copy of this [NotificationItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NotificationItem copyWith({
    int? id,
    _isc.UuidValue? recipientUserId,
    int? organizationId,
    int? roomId,
    _igc0nsfd.NotificationType? type,
    String? title,
    String? message,
    bool? isRead,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationItem',
      if (id != null) 'id': id,
      'recipientUserId': recipientUserId.toJson(),
      if (organizationId != null) 'organizationId': organizationId,
      if (roomId != null) 'roomId': roomId,
      'type': type.toJson(),
      'title': title,
      'message': message,
      'isRead': isRead,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationItem',
      if (id != null) 'id': id,
      'recipientUserId': recipientUserId.toJson(),
      if (organizationId != null) 'organizationId': organizationId,
      if (roomId != null) 'roomId': roomId,
      'type': type.toJson(),
      'title': title,
      'message': message,
      'isRead': isRead,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificationItemImpl extends NotificationItem {
  _NotificationItemImpl({
    int? id,
    required _isc.UuidValue recipientUserId,
    int? organizationId,
    int? roomId,
    required _igc0nsfd.NotificationType type,
    required String title,
    required String message,
    bool? isRead,
    DateTime? createdAt,
  }) : super._(
         id: id,
         recipientUserId: recipientUserId,
         organizationId: organizationId,
         roomId: roomId,
         type: type,
         title: title,
         message: message,
         isRead: isRead,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [NotificationItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NotificationItem copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? recipientUserId,
    Object? organizationId = _Undefined,
    Object? roomId = _Undefined,
    _igc0nsfd.NotificationType? type,
    String? title,
    String? message,
    bool? isRead,
    DateTime? createdAt,
  }) {
    return NotificationItem(
      id: id is int? ? id : this.id,
      recipientUserId: recipientUserId ?? this.recipientUserId,
      organizationId: organizationId is int?
          ? organizationId
          : this.organizationId,
      roomId: roomId is int? ? roomId : this.roomId,
      type: type ?? this.type,
      title: title ?? this.title,
      message: message ?? this.message,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
