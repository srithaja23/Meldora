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
import 'voting_status.dart' as _i22m9cvy;
import 'voting_type.dart' as _ikit6tkm;

abstract class VotingSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VotingSession._({
    this.id,
    required this.roomId,
    this.challengeId,
    required this.title,
    required this.description,
    _ikit6tkm.VotingType? votingType,
    bool? isAnonymous,
    _i22m9cvy.VotingStatus? status,
    this.deadline,
    required this.createdByUserId,
    DateTime? createdAt,
    this.closedAt,
  }) : votingType = votingType ?? _ikit6tkm.VotingType.singleChoice,
       isAnonymous = isAnonymous ?? false,
       status = status ?? _i22m9cvy.VotingStatus.open,
       createdAt = createdAt ?? DateTime.now();

  factory VotingSession({
    int? id,
    required int roomId,
    int? challengeId,
    required String title,
    required String description,
    _ikit6tkm.VotingType? votingType,
    bool? isAnonymous,
    _i22m9cvy.VotingStatus? status,
    DateTime? deadline,
    required _isc.UuidValue createdByUserId,
    DateTime? createdAt,
    DateTime? closedAt,
  }) = _VotingSessionImpl;

  factory VotingSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return VotingSession(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      challengeId: jsonSerialization['challengeId'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      votingType: jsonSerialization['votingType'] == null
          ? null
          : _ikit6tkm.VotingType.fromJson(
              (jsonSerialization['votingType'] as String),
            ),
      isAnonymous: jsonSerialization['isAnonymous'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isAnonymous']),
      status: jsonSerialization['status'] == null
          ? null
          : _i22m9cvy.VotingStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      deadline: jsonSerialization['deadline'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['deadline']),
      createdByUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['createdByUserId'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      closedAt: jsonSerialization['closedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['closedAt']),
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

  _ikit6tkm.VotingType votingType;

  bool isAnonymous;

  _i22m9cvy.VotingStatus status;

  DateTime? deadline;

  _isc.UuidValue createdByUserId;

  DateTime createdAt;

  DateTime? closedAt;

  /// Returns a shallow copy of this [VotingSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VotingSession copyWith({
    int? id,
    int? roomId,
    int? challengeId,
    String? title,
    String? description,
    _ikit6tkm.VotingType? votingType,
    bool? isAnonymous,
    _i22m9cvy.VotingStatus? status,
    DateTime? deadline = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? createdByUserId,
    DateTime? createdAt,
    DateTime? closedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VotingSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (challengeId != null) 'challengeId': challengeId,
      'title': title,
      'description': description,
      'votingType': votingType.toJson(),
      'isAnonymous': isAnonymous,
      'status': status.toJson(),
      if (deadline != null) 'deadline': deadline?.toJson(),
      'createdByUserId': createdByUserId.toJson(),
      'createdAt': createdAt.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VotingSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (challengeId != null) 'challengeId': challengeId,
      'title': title,
      'description': description,
      'votingType': votingType.toJson(),
      'isAnonymous': isAnonymous,
      'status': status.toJson(),
      if (deadline != null) 'deadline': deadline?.toJson(),
      'createdByUserId': createdByUserId.toJson(),
      'createdAt': createdAt.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VotingSessionImpl extends VotingSession {
  _VotingSessionImpl({
    int? id,
    required int roomId,
    int? challengeId,
    required String title,
    required String description,
    _ikit6tkm.VotingType? votingType,
    bool? isAnonymous,
    _i22m9cvy.VotingStatus? status,
    DateTime? deadline,
    required _isc.UuidValue createdByUserId,
    DateTime? createdAt,
    DateTime? closedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         challengeId: challengeId,
         title: title,
         description: description,
         votingType: votingType,
         isAnonymous: isAnonymous,
         status: status,
         deadline: deadline,
         createdByUserId: createdByUserId,
         createdAt: createdAt,
         closedAt: closedAt,
       );

  /// Returns a shallow copy of this [VotingSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VotingSession copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? challengeId = _Undefined,
    String? title,
    String? description,
    _ikit6tkm.VotingType? votingType,
    bool? isAnonymous,
    _i22m9cvy.VotingStatus? status,
    DateTime? deadline = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? createdByUserId,
    DateTime? createdAt,
    DateTime? closedAt = const _isc.$UndefinedDateTime(),
  }) {
    return VotingSession(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      challengeId: challengeId is int? ? challengeId : this.challengeId,
      title: title ?? this.title,
      description: description ?? this.description,
      votingType: votingType ?? this.votingType,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      status: status ?? this.status,
      deadline: deadline is _isc.UndefinedSentinel ? this.deadline : deadline,
      createdByUserId: createdByUserId ?? this.createdByUserId,
      createdAt: createdAt ?? this.createdAt,
      closedAt: closedAt is _isc.UndefinedSentinel ? this.closedAt : closedAt,
    );
  }
}
