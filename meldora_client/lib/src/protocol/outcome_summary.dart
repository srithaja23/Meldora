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
import 'package:meldora_client/src/protocol/protocol.dart' as _i473bl17;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'action_task.dart' as _ig2ulro6;
import 'challenge.dart' as _ijvmy76x;
import 'decision.dart' as _idri5ky4;

abstract class OutcomeSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OutcomeSummary._({
    required this.roomId,
    this.challenge,
    required this.ideasCount,
    required this.totalVotes,
    this.winningLabel,
    this.decision,
    required this.tasksCreated,
    required this.tasksInProgress,
    required this.tasksBlocked,
    required this.tasksCompleted,
    required this.completionPercent,
    required this.remainingTasks,
  });

  factory OutcomeSummary({
    required int roomId,
    _ijvmy76x.Challenge? challenge,
    required int ideasCount,
    required int totalVotes,
    String? winningLabel,
    _idri5ky4.Decision? decision,
    required int tasksCreated,
    required int tasksInProgress,
    required int tasksBlocked,
    required int tasksCompleted,
    required double completionPercent,
    required List<_ig2ulro6.ActionTask> remainingTasks,
  }) = _OutcomeSummaryImpl;

  factory OutcomeSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return OutcomeSummary(
      roomId: jsonSerialization['roomId'] as int,
      challenge: jsonSerialization['challenge'] == null
          ? null
          : _i473bl17.Protocol().deserialize<_ijvmy76x.Challenge>(
              jsonSerialization['challenge'],
            ),
      ideasCount: jsonSerialization['ideasCount'] as int,
      totalVotes: jsonSerialization['totalVotes'] as int,
      winningLabel: jsonSerialization['winningLabel'] as String?,
      decision: jsonSerialization['decision'] == null
          ? null
          : _i473bl17.Protocol().deserialize<_idri5ky4.Decision>(
              jsonSerialization['decision'],
            ),
      tasksCreated: jsonSerialization['tasksCreated'] as int,
      tasksInProgress: jsonSerialization['tasksInProgress'] as int,
      tasksBlocked: jsonSerialization['tasksBlocked'] as int,
      tasksCompleted: jsonSerialization['tasksCompleted'] as int,
      completionPercent: (jsonSerialization['completionPercent'] as num)
          .toDouble(),
      remainingTasks: _i473bl17.Protocol()
          .deserialize<List<_ig2ulro6.ActionTask>>(
            jsonSerialization['remainingTasks'],
          ),
    );
  }

  int roomId;

  _ijvmy76x.Challenge? challenge;

  int ideasCount;

  int totalVotes;

  String? winningLabel;

  _idri5ky4.Decision? decision;

  int tasksCreated;

  int tasksInProgress;

  int tasksBlocked;

  int tasksCompleted;

  double completionPercent;

  List<_ig2ulro6.ActionTask> remainingTasks;

  /// Returns a shallow copy of this [OutcomeSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OutcomeSummary copyWith({
    int? roomId,
    _ijvmy76x.Challenge? challenge = const _UndefinedOutcomeSummary$challenge(),
    int? ideasCount,
    int? totalVotes,
    String? winningLabel,
    _idri5ky4.Decision? decision = const _UndefinedOutcomeSummary$decision(),
    int? tasksCreated,
    int? tasksInProgress,
    int? tasksBlocked,
    int? tasksCompleted,
    double? completionPercent,
    List<_ig2ulro6.ActionTask>? remainingTasks,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OutcomeSummary',
      'roomId': roomId,
      if (challenge != null) 'challenge': challenge?.toJson(),
      'ideasCount': ideasCount,
      'totalVotes': totalVotes,
      if (winningLabel != null) 'winningLabel': winningLabel,
      if (decision != null) 'decision': decision?.toJson(),
      'tasksCreated': tasksCreated,
      'tasksInProgress': tasksInProgress,
      'tasksBlocked': tasksBlocked,
      'tasksCompleted': tasksCompleted,
      'completionPercent': completionPercent,
      'remainingTasks': remainingTasks.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OutcomeSummary',
      'roomId': roomId,
      if (challenge != null) 'challenge': challenge?.toJsonForProtocol(),
      'ideasCount': ideasCount,
      'totalVotes': totalVotes,
      if (winningLabel != null) 'winningLabel': winningLabel,
      if (decision != null) 'decision': decision?.toJsonForProtocol(),
      'tasksCreated': tasksCreated,
      'tasksInProgress': tasksInProgress,
      'tasksBlocked': tasksBlocked,
      'tasksCompleted': tasksCompleted,
      'completionPercent': completionPercent,
      'remainingTasks': remainingTasks.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedOutcomeSummary$challenge extends _isc.UndefinedSentinel
    implements _ijvmy76x.Challenge {
  const _UndefinedOutcomeSummary$challenge();
}

class _UndefinedOutcomeSummary$decision extends _isc.UndefinedSentinel
    implements _idri5ky4.Decision {
  const _UndefinedOutcomeSummary$decision();
}

class _OutcomeSummaryImpl extends OutcomeSummary {
  _OutcomeSummaryImpl({
    required int roomId,
    _ijvmy76x.Challenge? challenge,
    required int ideasCount,
    required int totalVotes,
    String? winningLabel,
    _idri5ky4.Decision? decision,
    required int tasksCreated,
    required int tasksInProgress,
    required int tasksBlocked,
    required int tasksCompleted,
    required double completionPercent,
    required List<_ig2ulro6.ActionTask> remainingTasks,
  }) : super._(
         roomId: roomId,
         challenge: challenge,
         ideasCount: ideasCount,
         totalVotes: totalVotes,
         winningLabel: winningLabel,
         decision: decision,
         tasksCreated: tasksCreated,
         tasksInProgress: tasksInProgress,
         tasksBlocked: tasksBlocked,
         tasksCompleted: tasksCompleted,
         completionPercent: completionPercent,
         remainingTasks: remainingTasks,
       );

  /// Returns a shallow copy of this [OutcomeSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OutcomeSummary copyWith({
    int? roomId,
    _ijvmy76x.Challenge? challenge = const _UndefinedOutcomeSummary$challenge(),
    int? ideasCount,
    int? totalVotes,
    Object? winningLabel = _Undefined,
    _idri5ky4.Decision? decision = const _UndefinedOutcomeSummary$decision(),
    int? tasksCreated,
    int? tasksInProgress,
    int? tasksBlocked,
    int? tasksCompleted,
    double? completionPercent,
    List<_ig2ulro6.ActionTask>? remainingTasks,
  }) {
    return OutcomeSummary(
      roomId: roomId ?? this.roomId,
      challenge: challenge is _isc.UndefinedSentinel
          ? this.challenge?.copyWith()
          : challenge,
      ideasCount: ideasCount ?? this.ideasCount,
      totalVotes: totalVotes ?? this.totalVotes,
      winningLabel: winningLabel is String? ? winningLabel : this.winningLabel,
      decision: decision is _isc.UndefinedSentinel
          ? this.decision?.copyWith()
          : decision,
      tasksCreated: tasksCreated ?? this.tasksCreated,
      tasksInProgress: tasksInProgress ?? this.tasksInProgress,
      tasksBlocked: tasksBlocked ?? this.tasksBlocked,
      tasksCompleted: tasksCompleted ?? this.tasksCompleted,
      completionPercent: completionPercent ?? this.completionPercent,
      remainingTasks:
          remainingTasks ??
          this.remainingTasks.map((e0) => e0.copyWith()).toList(),
    );
  }
}
