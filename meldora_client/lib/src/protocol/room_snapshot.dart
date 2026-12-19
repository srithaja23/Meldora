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
import 'collective_moment.dart' as _ir6mm6q9;
import 'decision.dart' as _idri5ky4;
import 'discussion_message.dart' as _i5xvoyw5;
import 'idea.dart' as _imk6klpb;
import 'room.dart' as _ieflxecy;
import 'room_activity.dart' as _ip21nigz;
import 'room_participant.dart' as _iw8zamkd;
import 'voting_option.dart' as _iwcp7nla;
import 'voting_session.dart' as _i3tfnmdy;

abstract class RoomSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomSnapshot._({
    required this.room,
    required this.participants,
    required this.challenges,
    required this.ideas,
    required this.votingSessions,
    required this.votingOptions,
    required this.decisions,
    required this.tasks,
    required this.messages,
    required this.activities,
    required this.mySupportedIdeaIds,
    required this.myVotedOptionIds,
    this.activeMoment,
  });

  factory RoomSnapshot({
    required _ieflxecy.Room room,
    required List<_iw8zamkd.RoomParticipant> participants,
    required List<_ijvmy76x.Challenge> challenges,
    required List<_imk6klpb.Idea> ideas,
    required List<_i3tfnmdy.VotingSession> votingSessions,
    required List<_iwcp7nla.VotingOption> votingOptions,
    required List<_idri5ky4.Decision> decisions,
    required List<_ig2ulro6.ActionTask> tasks,
    required List<_i5xvoyw5.DiscussionMessage> messages,
    required List<_ip21nigz.RoomActivity> activities,
    required List<int> mySupportedIdeaIds,
    required List<int> myVotedOptionIds,
    _ir6mm6q9.CollectiveMoment? activeMoment,
  }) = _RoomSnapshotImpl;

  factory RoomSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomSnapshot(
      room: _i473bl17.Protocol().deserialize<_ieflxecy.Room>(
        jsonSerialization['room'],
      ),
      participants: _i473bl17.Protocol()
          .deserialize<List<_iw8zamkd.RoomParticipant>>(
            jsonSerialization['participants'],
          ),
      challenges: _i473bl17.Protocol().deserialize<List<_ijvmy76x.Challenge>>(
        jsonSerialization['challenges'],
      ),
      ideas: _i473bl17.Protocol().deserialize<List<_imk6klpb.Idea>>(
        jsonSerialization['ideas'],
      ),
      votingSessions: _i473bl17.Protocol()
          .deserialize<List<_i3tfnmdy.VotingSession>>(
            jsonSerialization['votingSessions'],
          ),
      votingOptions: _i473bl17.Protocol()
          .deserialize<List<_iwcp7nla.VotingOption>>(
            jsonSerialization['votingOptions'],
          ),
      decisions: _i473bl17.Protocol().deserialize<List<_idri5ky4.Decision>>(
        jsonSerialization['decisions'],
      ),
      tasks: _i473bl17.Protocol().deserialize<List<_ig2ulro6.ActionTask>>(
        jsonSerialization['tasks'],
      ),
      messages: _i473bl17.Protocol()
          .deserialize<List<_i5xvoyw5.DiscussionMessage>>(
            jsonSerialization['messages'],
          ),
      activities: _i473bl17.Protocol()
          .deserialize<List<_ip21nigz.RoomActivity>>(
            jsonSerialization['activities'],
          ),
      mySupportedIdeaIds: _i473bl17.Protocol().deserialize<List<int>>(
        jsonSerialization['mySupportedIdeaIds'],
      ),
      myVotedOptionIds: _i473bl17.Protocol().deserialize<List<int>>(
        jsonSerialization['myVotedOptionIds'],
      ),
      activeMoment: jsonSerialization['activeMoment'] == null
          ? null
          : _i473bl17.Protocol().deserialize<_ir6mm6q9.CollectiveMoment>(
              jsonSerialization['activeMoment'],
            ),
    );
  }

  _ieflxecy.Room room;

  List<_iw8zamkd.RoomParticipant> participants;

  List<_ijvmy76x.Challenge> challenges;

  List<_imk6klpb.Idea> ideas;

  List<_i3tfnmdy.VotingSession> votingSessions;

  List<_iwcp7nla.VotingOption> votingOptions;

  List<_idri5ky4.Decision> decisions;

  List<_ig2ulro6.ActionTask> tasks;

  List<_i5xvoyw5.DiscussionMessage> messages;

  List<_ip21nigz.RoomActivity> activities;

  List<int> mySupportedIdeaIds;

  List<int> myVotedOptionIds;

  _ir6mm6q9.CollectiveMoment? activeMoment;

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomSnapshot copyWith({
    _ieflxecy.Room? room,
    List<_iw8zamkd.RoomParticipant>? participants,
    List<_ijvmy76x.Challenge>? challenges,
    List<_imk6klpb.Idea>? ideas,
    List<_i3tfnmdy.VotingSession>? votingSessions,
    List<_iwcp7nla.VotingOption>? votingOptions,
    List<_idri5ky4.Decision>? decisions,
    List<_ig2ulro6.ActionTask>? tasks,
    List<_i5xvoyw5.DiscussionMessage>? messages,
    List<_ip21nigz.RoomActivity>? activities,
    List<int>? mySupportedIdeaIds,
    List<int>? myVotedOptionIds,
    _ir6mm6q9.CollectiveMoment? activeMoment =
        const _UndefinedRoomSnapshot$activeMoment(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomSnapshot',
      'room': room.toJson(),
      'participants': participants.toJson(valueToJson: (v) => v.toJson()),
      'challenges': challenges.toJson(valueToJson: (v) => v.toJson()),
      'ideas': ideas.toJson(valueToJson: (v) => v.toJson()),
      'votingSessions': votingSessions.toJson(valueToJson: (v) => v.toJson()),
      'votingOptions': votingOptions.toJson(valueToJson: (v) => v.toJson()),
      'decisions': decisions.toJson(valueToJson: (v) => v.toJson()),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJson()),
      'messages': messages.toJson(valueToJson: (v) => v.toJson()),
      'activities': activities.toJson(valueToJson: (v) => v.toJson()),
      'mySupportedIdeaIds': mySupportedIdeaIds.toJson(),
      'myVotedOptionIds': myVotedOptionIds.toJson(),
      if (activeMoment != null) 'activeMoment': activeMoment?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomSnapshot',
      'room': room.toJsonForProtocol(),
      'participants': participants.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'challenges': challenges.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'ideas': ideas.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'votingSessions': votingSessions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'votingOptions': votingOptions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'decisions': decisions.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'messages': messages.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'activities': activities.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'mySupportedIdeaIds': mySupportedIdeaIds.toJson(),
      'myVotedOptionIds': myVotedOptionIds.toJson(),
      if (activeMoment != null)
        'activeMoment': activeMoment?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedRoomSnapshot$activeMoment extends _isc.UndefinedSentinel
    implements _ir6mm6q9.CollectiveMoment {
  const _UndefinedRoomSnapshot$activeMoment();
}

class _RoomSnapshotImpl extends RoomSnapshot {
  _RoomSnapshotImpl({
    required _ieflxecy.Room room,
    required List<_iw8zamkd.RoomParticipant> participants,
    required List<_ijvmy76x.Challenge> challenges,
    required List<_imk6klpb.Idea> ideas,
    required List<_i3tfnmdy.VotingSession> votingSessions,
    required List<_iwcp7nla.VotingOption> votingOptions,
    required List<_idri5ky4.Decision> decisions,
    required List<_ig2ulro6.ActionTask> tasks,
    required List<_i5xvoyw5.DiscussionMessage> messages,
    required List<_ip21nigz.RoomActivity> activities,
    required List<int> mySupportedIdeaIds,
    required List<int> myVotedOptionIds,
    _ir6mm6q9.CollectiveMoment? activeMoment,
  }) : super._(
         room: room,
         participants: participants,
         challenges: challenges,
         ideas: ideas,
         votingSessions: votingSessions,
         votingOptions: votingOptions,
         decisions: decisions,
         tasks: tasks,
         messages: messages,
         activities: activities,
         mySupportedIdeaIds: mySupportedIdeaIds,
         myVotedOptionIds: myVotedOptionIds,
         activeMoment: activeMoment,
       );

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomSnapshot copyWith({
    _ieflxecy.Room? room,
    List<_iw8zamkd.RoomParticipant>? participants,
    List<_ijvmy76x.Challenge>? challenges,
    List<_imk6klpb.Idea>? ideas,
    List<_i3tfnmdy.VotingSession>? votingSessions,
    List<_iwcp7nla.VotingOption>? votingOptions,
    List<_idri5ky4.Decision>? decisions,
    List<_ig2ulro6.ActionTask>? tasks,
    List<_i5xvoyw5.DiscussionMessage>? messages,
    List<_ip21nigz.RoomActivity>? activities,
    List<int>? mySupportedIdeaIds,
    List<int>? myVotedOptionIds,
    _ir6mm6q9.CollectiveMoment? activeMoment =
        const _UndefinedRoomSnapshot$activeMoment(),
  }) {
    return RoomSnapshot(
      room: room ?? this.room.copyWith(),
      participants:
          participants ?? this.participants.map((e0) => e0.copyWith()).toList(),
      challenges:
          challenges ?? this.challenges.map((e0) => e0.copyWith()).toList(),
      ideas: ideas ?? this.ideas.map((e0) => e0.copyWith()).toList(),
      votingSessions:
          votingSessions ??
          this.votingSessions.map((e0) => e0.copyWith()).toList(),
      votingOptions:
          votingOptions ??
          this.votingOptions.map((e0) => e0.copyWith()).toList(),
      decisions:
          decisions ?? this.decisions.map((e0) => e0.copyWith()).toList(),
      tasks: tasks ?? this.tasks.map((e0) => e0.copyWith()).toList(),
      messages: messages ?? this.messages.map((e0) => e0.copyWith()).toList(),
      activities:
          activities ?? this.activities.map((e0) => e0.copyWith()).toList(),
      mySupportedIdeaIds:
          mySupportedIdeaIds ??
          this.mySupportedIdeaIds.map((e0) => e0).toList(),
      myVotedOptionIds:
          myVotedOptionIds ?? this.myVotedOptionIds.map((e0) => e0).toList(),
      activeMoment: activeMoment is _isc.UndefinedSentinel
          ? this.activeMoment?.copyWith()
          : activeMoment,
    );
  }
}
