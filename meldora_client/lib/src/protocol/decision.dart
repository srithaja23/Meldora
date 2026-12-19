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
import 'decision_status.dart' as _i72t5pn0;

abstract class Decision
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Decision._({
    this.id,
    required this.roomId,
    this.challengeId,
    this.votingSessionId,
    this.winningIdeaId,
    required this.title,
    required this.summary,
    _i72t5pn0.DecisionStatus? status,
    this.decidedByUserId,
    this.decidedByName,
    this.rationale,
    int? totalVotesSnapshot,
    DateTime? createdAt,
    this.decidedAt,
  }) : status = status ?? _i72t5pn0.DecisionStatus.pending,
       totalVotesSnapshot = totalVotesSnapshot ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory Decision({
    int? id,
    required int roomId,
    int? challengeId,
    int? votingSessionId,
    int? winningIdeaId,
    required String title,
    required String summary,
    _i72t5pn0.DecisionStatus? status,
    _isc.UuidValue? decidedByUserId,
    String? decidedByName,
    String? rationale,
    int? totalVotesSnapshot,
    DateTime? createdAt,
    DateTime? decidedAt,
  }) = _DecisionImpl;

  factory Decision.fromJson(Map<String, dynamic> jsonSerialization) {
    return Decision(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      challengeId: jsonSerialization['challengeId'] as int?,
      votingSessionId: jsonSerialization['votingSessionId'] as int?,
      winningIdeaId: jsonSerialization['winningIdeaId'] as int?,
      title: jsonSerialization['title'] as String,
      summary: jsonSerialization['summary'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _i72t5pn0.DecisionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      decidedByUserId: jsonSerialization['decidedByUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['decidedByUserId'],
            ),
      decidedByName: jsonSerialization['decidedByName'] as String?,
      rationale: jsonSerialization['rationale'] as String?,
      totalVotesSnapshot: jsonSerialization['totalVotesSnapshot'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      decidedAt: jsonSerialization['decidedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['decidedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  int? challengeId;

  int? votingSessionId;

  int? winningIdeaId;

  String title;

  String summary;

  _i72t5pn0.DecisionStatus status;

  _isc.UuidValue? decidedByUserId;

  String? decidedByName;

  String? rationale;

  int totalVotesSnapshot;

  DateTime createdAt;

  DateTime? decidedAt;

  /// Returns a shallow copy of this [Decision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Decision copyWith({
    int? id,
    int? roomId,
    int? challengeId,
    int? votingSessionId,
    int? winningIdeaId,
    String? title,
    String? summary,
    _i72t5pn0.DecisionStatus? status,
    _isc.UuidValue? decidedByUserId = const _isc.$UndefinedUuidValue(),
    String? decidedByName,
    String? rationale,
    int? totalVotesSnapshot,
    DateTime? createdAt,
    DateTime? decidedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Decision',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (challengeId != null) 'challengeId': challengeId,
      if (votingSessionId != null) 'votingSessionId': votingSessionId,
      if (winningIdeaId != null) 'winningIdeaId': winningIdeaId,
      'title': title,
      'summary': summary,
      'status': status.toJson(),
      if (decidedByUserId != null) 'decidedByUserId': decidedByUserId?.toJson(),
      if (decidedByName != null) 'decidedByName': decidedByName,
      if (rationale != null) 'rationale': rationale,
      'totalVotesSnapshot': totalVotesSnapshot,
      'createdAt': createdAt.toJson(),
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Decision',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (challengeId != null) 'challengeId': challengeId,
      if (votingSessionId != null) 'votingSessionId': votingSessionId,
      if (winningIdeaId != null) 'winningIdeaId': winningIdeaId,
      'title': title,
      'summary': summary,
      'status': status.toJson(),
      if (decidedByUserId != null) 'decidedByUserId': decidedByUserId?.toJson(),
      if (decidedByName != null) 'decidedByName': decidedByName,
      if (rationale != null) 'rationale': rationale,
      'totalVotesSnapshot': totalVotesSnapshot,
      'createdAt': createdAt.toJson(),
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DecisionImpl extends Decision {
  _DecisionImpl({
    int? id,
    required int roomId,
    int? challengeId,
    int? votingSessionId,
    int? winningIdeaId,
    required String title,
    required String summary,
    _i72t5pn0.DecisionStatus? status,
    _isc.UuidValue? decidedByUserId,
    String? decidedByName,
    String? rationale,
    int? totalVotesSnapshot,
    DateTime? createdAt,
    DateTime? decidedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         challengeId: challengeId,
         votingSessionId: votingSessionId,
         winningIdeaId: winningIdeaId,
         title: title,
         summary: summary,
         status: status,
         decidedByUserId: decidedByUserId,
         decidedByName: decidedByName,
         rationale: rationale,
         totalVotesSnapshot: totalVotesSnapshot,
         createdAt: createdAt,
         decidedAt: decidedAt,
       );

  /// Returns a shallow copy of this [Decision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Decision copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? challengeId = _Undefined,
    Object? votingSessionId = _Undefined,
    Object? winningIdeaId = _Undefined,
    String? title,
    String? summary,
    _i72t5pn0.DecisionStatus? status,
    _isc.UuidValue? decidedByUserId = const _isc.$UndefinedUuidValue(),
    Object? decidedByName = _Undefined,
    Object? rationale = _Undefined,
    int? totalVotesSnapshot,
    DateTime? createdAt,
    DateTime? decidedAt = const _isc.$UndefinedDateTime(),
  }) {
    return Decision(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      challengeId: challengeId is int? ? challengeId : this.challengeId,
      votingSessionId: votingSessionId is int?
          ? votingSessionId
          : this.votingSessionId,
      winningIdeaId: winningIdeaId is int? ? winningIdeaId : this.winningIdeaId,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      status: status ?? this.status,
      decidedByUserId: decidedByUserId is _isc.UndefinedSentinel
          ? this.decidedByUserId
          : decidedByUserId,
      decidedByName: decidedByName is String?
          ? decidedByName
          : this.decidedByName,
      rationale: rationale is String? ? rationale : this.rationale,
      totalVotesSnapshot: totalVotesSnapshot ?? this.totalVotesSnapshot,
      createdAt: createdAt ?? this.createdAt,
      decidedAt: decidedAt is _isc.UndefinedSentinel
          ? this.decidedAt
          : decidedAt,
    );
  }
}
