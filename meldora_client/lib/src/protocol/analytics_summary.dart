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
import 'room_activity.dart' as _ip21nigz;

abstract class AnalyticsSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AnalyticsSummary._({
    required this.totalRooms,
    required this.activeRooms,
    required this.totalParticipants,
    required this.ideasSubmitted,
    required this.decisionsTotal,
    required this.decisionsApproved,
    required this.tasksCreated,
    required this.tasksCompleted,
    required this.tasksPending,
    required this.tasksInProgress,
    required this.tasksBlocked,
    required this.tasksOverdue,
    required this.participationRate,
    required this.completionPercentage,
    required this.recentActivities,
  });

  factory AnalyticsSummary({
    required int totalRooms,
    required int activeRooms,
    required int totalParticipants,
    required int ideasSubmitted,
    required int decisionsTotal,
    required int decisionsApproved,
    required int tasksCreated,
    required int tasksCompleted,
    required int tasksPending,
    required int tasksInProgress,
    required int tasksBlocked,
    required int tasksOverdue,
    required double participationRate,
    required double completionPercentage,
    required List<_ip21nigz.RoomActivity> recentActivities,
  }) = _AnalyticsSummaryImpl;

  factory AnalyticsSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return AnalyticsSummary(
      totalRooms: jsonSerialization['totalRooms'] as int,
      activeRooms: jsonSerialization['activeRooms'] as int,
      totalParticipants: jsonSerialization['totalParticipants'] as int,
      ideasSubmitted: jsonSerialization['ideasSubmitted'] as int,
      decisionsTotal: jsonSerialization['decisionsTotal'] as int,
      decisionsApproved: jsonSerialization['decisionsApproved'] as int,
      tasksCreated: jsonSerialization['tasksCreated'] as int,
      tasksCompleted: jsonSerialization['tasksCompleted'] as int,
      tasksPending: jsonSerialization['tasksPending'] as int,
      tasksInProgress: jsonSerialization['tasksInProgress'] as int,
      tasksBlocked: jsonSerialization['tasksBlocked'] as int,
      tasksOverdue: jsonSerialization['tasksOverdue'] as int,
      participationRate: (jsonSerialization['participationRate'] as num)
          .toDouble(),
      completionPercentage: (jsonSerialization['completionPercentage'] as num)
          .toDouble(),
      recentActivities: _i473bl17.Protocol()
          .deserialize<List<_ip21nigz.RoomActivity>>(
            jsonSerialization['recentActivities'],
          ),
    );
  }

  int totalRooms;

  int activeRooms;

  int totalParticipants;

  int ideasSubmitted;

  int decisionsTotal;

  int decisionsApproved;

  int tasksCreated;

  int tasksCompleted;

  int tasksPending;

  int tasksInProgress;

  int tasksBlocked;

  int tasksOverdue;

  double participationRate;

  double completionPercentage;

  List<_ip21nigz.RoomActivity> recentActivities;

  /// Returns a shallow copy of this [AnalyticsSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AnalyticsSummary copyWith({
    int? totalRooms,
    int? activeRooms,
    int? totalParticipants,
    int? ideasSubmitted,
    int? decisionsTotal,
    int? decisionsApproved,
    int? tasksCreated,
    int? tasksCompleted,
    int? tasksPending,
    int? tasksInProgress,
    int? tasksBlocked,
    int? tasksOverdue,
    double? participationRate,
    double? completionPercentage,
    List<_ip21nigz.RoomActivity>? recentActivities,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AnalyticsSummary',
      'totalRooms': totalRooms,
      'activeRooms': activeRooms,
      'totalParticipants': totalParticipants,
      'ideasSubmitted': ideasSubmitted,
      'decisionsTotal': decisionsTotal,
      'decisionsApproved': decisionsApproved,
      'tasksCreated': tasksCreated,
      'tasksCompleted': tasksCompleted,
      'tasksPending': tasksPending,
      'tasksInProgress': tasksInProgress,
      'tasksBlocked': tasksBlocked,
      'tasksOverdue': tasksOverdue,
      'participationRate': participationRate,
      'completionPercentage': completionPercentage,
      'recentActivities': recentActivities.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AnalyticsSummary',
      'totalRooms': totalRooms,
      'activeRooms': activeRooms,
      'totalParticipants': totalParticipants,
      'ideasSubmitted': ideasSubmitted,
      'decisionsTotal': decisionsTotal,
      'decisionsApproved': decisionsApproved,
      'tasksCreated': tasksCreated,
      'tasksCompleted': tasksCompleted,
      'tasksPending': tasksPending,
      'tasksInProgress': tasksInProgress,
      'tasksBlocked': tasksBlocked,
      'tasksOverdue': tasksOverdue,
      'participationRate': participationRate,
      'completionPercentage': completionPercentage,
      'recentActivities': recentActivities.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AnalyticsSummaryImpl extends AnalyticsSummary {
  _AnalyticsSummaryImpl({
    required int totalRooms,
    required int activeRooms,
    required int totalParticipants,
    required int ideasSubmitted,
    required int decisionsTotal,
    required int decisionsApproved,
    required int tasksCreated,
    required int tasksCompleted,
    required int tasksPending,
    required int tasksInProgress,
    required int tasksBlocked,
    required int tasksOverdue,
    required double participationRate,
    required double completionPercentage,
    required List<_ip21nigz.RoomActivity> recentActivities,
  }) : super._(
         totalRooms: totalRooms,
         activeRooms: activeRooms,
         totalParticipants: totalParticipants,
         ideasSubmitted: ideasSubmitted,
         decisionsTotal: decisionsTotal,
         decisionsApproved: decisionsApproved,
         tasksCreated: tasksCreated,
         tasksCompleted: tasksCompleted,
         tasksPending: tasksPending,
         tasksInProgress: tasksInProgress,
         tasksBlocked: tasksBlocked,
         tasksOverdue: tasksOverdue,
         participationRate: participationRate,
         completionPercentage: completionPercentage,
         recentActivities: recentActivities,
       );

  /// Returns a shallow copy of this [AnalyticsSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AnalyticsSummary copyWith({
    int? totalRooms,
    int? activeRooms,
    int? totalParticipants,
    int? ideasSubmitted,
    int? decisionsTotal,
    int? decisionsApproved,
    int? tasksCreated,
    int? tasksCompleted,
    int? tasksPending,
    int? tasksInProgress,
    int? tasksBlocked,
    int? tasksOverdue,
    double? participationRate,
    double? completionPercentage,
    List<_ip21nigz.RoomActivity>? recentActivities,
  }) {
    return AnalyticsSummary(
      totalRooms: totalRooms ?? this.totalRooms,
      activeRooms: activeRooms ?? this.activeRooms,
      totalParticipants: totalParticipants ?? this.totalParticipants,
      ideasSubmitted: ideasSubmitted ?? this.ideasSubmitted,
      decisionsTotal: decisionsTotal ?? this.decisionsTotal,
      decisionsApproved: decisionsApproved ?? this.decisionsApproved,
      tasksCreated: tasksCreated ?? this.tasksCreated,
      tasksCompleted: tasksCompleted ?? this.tasksCompleted,
      tasksPending: tasksPending ?? this.tasksPending,
      tasksInProgress: tasksInProgress ?? this.tasksInProgress,
      tasksBlocked: tasksBlocked ?? this.tasksBlocked,
      tasksOverdue: tasksOverdue ?? this.tasksOverdue,
      participationRate: participationRate ?? this.participationRate,
      completionPercentage: completionPercentage ?? this.completionPercentage,
      recentActivities:
          recentActivities ??
          this.recentActivities.map((e0) => e0.copyWith()).toList(),
    );
  }
}
