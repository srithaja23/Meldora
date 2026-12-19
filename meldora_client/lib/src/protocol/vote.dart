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

abstract class Vote
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Vote._({
    this.id,
    required this.votingSessionId,
    required this.optionId,
    required this.voterUserId,
    this.voterName,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Vote({
    int? id,
    required int votingSessionId,
    required int optionId,
    required _isc.UuidValue voterUserId,
    String? voterName,
    DateTime? createdAt,
  }) = _VoteImpl;

  factory Vote.fromJson(Map<String, dynamic> jsonSerialization) {
    return Vote(
      id: jsonSerialization['id'] as int?,
      votingSessionId: jsonSerialization['votingSessionId'] as int,
      optionId: jsonSerialization['optionId'] as int,
      voterUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['voterUserId'],
      ),
      voterName: jsonSerialization['voterName'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int votingSessionId;

  int optionId;

  _isc.UuidValue voterUserId;

  String? voterName;

  DateTime createdAt;

  /// Returns a shallow copy of this [Vote]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Vote copyWith({
    int? id,
    int? votingSessionId,
    int? optionId,
    _isc.UuidValue? voterUserId,
    String? voterName,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Vote',
      if (id != null) 'id': id,
      'votingSessionId': votingSessionId,
      'optionId': optionId,
      'voterUserId': voterUserId.toJson(),
      if (voterName != null) 'voterName': voterName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Vote',
      if (id != null) 'id': id,
      'votingSessionId': votingSessionId,
      'optionId': optionId,
      'voterUserId': voterUserId.toJson(),
      if (voterName != null) 'voterName': voterName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VoteImpl extends Vote {
  _VoteImpl({
    int? id,
    required int votingSessionId,
    required int optionId,
    required _isc.UuidValue voterUserId,
    String? voterName,
    DateTime? createdAt,
  }) : super._(
         id: id,
         votingSessionId: votingSessionId,
         optionId: optionId,
         voterUserId: voterUserId,
         voterName: voterName,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Vote]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Vote copyWith({
    Object? id = _Undefined,
    int? votingSessionId,
    int? optionId,
    _isc.UuidValue? voterUserId,
    Object? voterName = _Undefined,
    DateTime? createdAt,
  }) {
    return Vote(
      id: id is int? ? id : this.id,
      votingSessionId: votingSessionId ?? this.votingSessionId,
      optionId: optionId ?? this.optionId,
      voterUserId: voterUserId ?? this.voterUserId,
      voterName: voterName is String? ? voterName : this.voterName,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
