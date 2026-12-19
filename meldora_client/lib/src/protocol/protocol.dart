/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:meldora_client/src/protocol/action_task.dart' as _i5t17fj3;
import 'package:meldora_client/src/protocol/audit_log.dart' as _impzkmdr;
import 'package:meldora_client/src/protocol/notification_item.dart'
    as _i21bnd5i;
import 'package:meldora_client/src/protocol/organization.dart' as _igo637x2;
import 'package:meldora_client/src/protocol/room.dart' as _icgqvnke;
import 'package:meldora_client/src/protocol/task_comment.dart' as _iv9x26wg;
import 'package:meldora_client/src/protocol/voting_option.dart' as _i1m07t4o;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'action_task.dart' as _ig2ulro6;
import 'ai_summary_result.dart' as _izrp46nt;
import 'analytics_summary.dart' as _imwg2wcc;
import 'audit_log.dart' as _itixckla;
import 'challenge.dart' as _ijvmy76x;
import 'challenge_status.dart' as _i79y6kyx;
import 'collective_moment.dart' as _ir6mm6q9;
import 'collective_moment_type.dart' as _iyxssxo6;
import 'dashboard_summary.dart' as _ijes90i9;
import 'decision.dart' as _idri5ky4;
import 'decision_status.dart' as _i72t5pn0;
import 'department.dart' as _i30690kx;
import 'discussion_message.dart' as _i5xvoyw5;
import 'enums.dart' as _i6e9dcvd;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'idea.dart' as _imk6klpb;
import 'idea_support.dart' as _izjcu1ho;
import 'meldora_exception.dart' as _iq4ny2ht;
import 'meldora_profile.dart' as _imhqdorf;
import 'notification_item.dart' as _ibnriwqw;
import 'notification_type.dart' as _igc0nsfd;
import 'organization.dart' as _irjtvpke;
import 'organization_invitation.dart' as _i6br66rl;
import 'organization_member.dart' as _ium4dl39;
import 'organization_overview.dart' as _isv1egnq;
import 'outcome_summary.dart' as _ifecov2r;
import 'priority_level.dart' as _i5hi2tep;
import 'room.dart' as _ieflxecy;
import 'room_activity.dart' as _ip21nigz;
import 'room_category.dart' as _izluahdh;
import 'room_event.dart' as _iruib8ha;
import 'room_participant.dart' as _iw8zamkd;
import 'room_snapshot.dart' as _idho5v64;
import 'room_status.dart' as _ilj1at52;
import 'room_visibility.dart' as _ist6htdz;
import 'task_comment.dart' as _idyelr3t;
import 'task_status.dart' as _ic097rko;
import 'vote.dart' as _idh2mpcr;
import 'voting_option.dart' as _iwcp7nla;
import 'voting_session.dart' as _i3tfnmdy;
import 'voting_status.dart' as _i22m9cvy;
import 'voting_type.dart' as _ikit6tkm;
export 'action_task.dart';
export 'ai_summary_result.dart';
export 'analytics_summary.dart';
export 'audit_log.dart';
export 'challenge.dart';
export 'challenge_status.dart';
export 'collective_moment.dart';
export 'collective_moment_type.dart';
export 'dashboard_summary.dart';
export 'decision.dart';
export 'decision_status.dart';
export 'department.dart';
export 'discussion_message.dart';
export 'enums.dart';
export 'greetings/greeting.dart';
export 'idea.dart';
export 'idea_support.dart';
export 'meldora_exception.dart';
export 'meldora_profile.dart';
export 'notification_item.dart';
export 'notification_type.dart';
export 'organization.dart';
export 'organization_invitation.dart';
export 'organization_member.dart';
export 'organization_overview.dart';
export 'outcome_summary.dart';
export 'priority_level.dart';
export 'room.dart';
export 'room_activity.dart';
export 'room_category.dart';
export 'room_event.dart';
export 'room_participant.dart';
export 'room_snapshot.dart';
export 'room_status.dart';
export 'room_visibility.dart';
export 'task_comment.dart';
export 'task_status.dart';
export 'vote.dart';
export 'voting_option.dart';
export 'voting_session.dart';
export 'voting_status.dart';
export 'voting_type.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ig2ulro6.ActionTask>,
          _isc.getType<_izrp46nt.AiSummaryResult>,
          _isc.getType<_imwg2wcc.AnalyticsSummary>,
          _isc.getType<_itixckla.AuditLog>,
          _isc.getType<_ijvmy76x.Challenge>,
          _isc.getType<_i79y6kyx.ChallengeStatus>,
          _isc.getType<_ir6mm6q9.CollectiveMoment>,
          _isc.getType<_iyxssxo6.CollectiveMomentType>,
          _isc.getType<_ijes90i9.DashboardSummary>,
          _isc.getType<_idri5ky4.Decision>,
          _isc.getType<_i72t5pn0.DecisionStatus>,
          _isc.getType<_i30690kx.Department>,
          _isc.getType<_i5xvoyw5.DiscussionMessage>,
          _isc.getType<_i6e9dcvd.OrgRole>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_imk6klpb.Idea>,
          _isc.getType<_izjcu1ho.IdeaSupport>,
          _isc.getType<_iq4ny2ht.MeldoraException>,
          _isc.getType<_imhqdorf.MeldoraProfile>,
          _isc.getType<_ibnriwqw.NotificationItem>,
          _isc.getType<_igc0nsfd.NotificationType>,
          _isc.getType<_irjtvpke.Organization>,
          _isc.getType<_i6br66rl.OrganizationInvitation>,
          _isc.getType<_ium4dl39.OrganizationMember>,
          _isc.getType<_isv1egnq.OrganizationOverview>,
          _isc.getType<_ifecov2r.OutcomeSummary>,
          _isc.getType<_i5hi2tep.PriorityLevel>,
          _isc.getType<_ieflxecy.Room>,
          _isc.getType<_ip21nigz.RoomActivity>,
          _isc.getType<_izluahdh.RoomCategory>,
          _isc.getType<_iruib8ha.RoomEvent>,
          _isc.getType<_iw8zamkd.RoomParticipant>,
          _isc.getType<_idho5v64.RoomSnapshot>,
          _isc.getType<_ilj1at52.RoomStatus>,
          _isc.getType<_ist6htdz.RoomVisibility>,
          _isc.getType<_idyelr3t.TaskComment>,
          _isc.getType<_ic097rko.TaskStatus>,
          _isc.getType<_idh2mpcr.Vote>,
          _isc.getType<_iwcp7nla.VotingOption>,
          _isc.getType<_i3tfnmdy.VotingSession>,
          _isc.getType<_i22m9cvy.VotingStatus>,
          _isc.getType<_ikit6tkm.VotingType>,
          _isc.getType<_ig2ulro6.ActionTask?>,
          _isc.getType<_izrp46nt.AiSummaryResult?>,
          _isc.getType<_imwg2wcc.AnalyticsSummary?>,
          _isc.getType<_itixckla.AuditLog?>,
          _isc.getType<_ijvmy76x.Challenge?>,
          _isc.getType<_i79y6kyx.ChallengeStatus?>,
          _isc.getType<_ir6mm6q9.CollectiveMoment?>,
          _isc.getType<_iyxssxo6.CollectiveMomentType?>,
          _isc.getType<_ijes90i9.DashboardSummary?>,
          _isc.getType<_idri5ky4.Decision?>,
          _isc.getType<_i72t5pn0.DecisionStatus?>,
          _isc.getType<_i30690kx.Department?>,
          _isc.getType<_i5xvoyw5.DiscussionMessage?>,
          _isc.getType<_i6e9dcvd.OrgRole?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_imk6klpb.Idea?>,
          _isc.getType<_izjcu1ho.IdeaSupport?>,
          _isc.getType<_iq4ny2ht.MeldoraException?>,
          _isc.getType<_imhqdorf.MeldoraProfile?>,
          _isc.getType<_ibnriwqw.NotificationItem?>,
          _isc.getType<_igc0nsfd.NotificationType?>,
          _isc.getType<_irjtvpke.Organization?>,
          _isc.getType<_i6br66rl.OrganizationInvitation?>,
          _isc.getType<_ium4dl39.OrganizationMember?>,
          _isc.getType<_isv1egnq.OrganizationOverview?>,
          _isc.getType<_ifecov2r.OutcomeSummary?>,
          _isc.getType<_i5hi2tep.PriorityLevel?>,
          _isc.getType<_ieflxecy.Room?>,
          _isc.getType<_ip21nigz.RoomActivity?>,
          _isc.getType<_izluahdh.RoomCategory?>,
          _isc.getType<_iruib8ha.RoomEvent?>,
          _isc.getType<_iw8zamkd.RoomParticipant?>,
          _isc.getType<_idho5v64.RoomSnapshot?>,
          _isc.getType<_ilj1at52.RoomStatus?>,
          _isc.getType<_ist6htdz.RoomVisibility?>,
          _isc.getType<_idyelr3t.TaskComment?>,
          _isc.getType<_ic097rko.TaskStatus?>,
          _isc.getType<_idh2mpcr.Vote?>,
          _isc.getType<_iwcp7nla.VotingOption?>,
          _isc.getType<_i3tfnmdy.VotingSession?>,
          _isc.getType<_i22m9cvy.VotingStatus?>,
          _isc.getType<_ikit6tkm.VotingType?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ip21nigz.RoomActivity>>,
          _isc.getType<List<_irjtvpke.Organization>>,
          _isc.getType<List<_ieflxecy.Room>>,
          _isc.getType<List<_idri5ky4.Decision>>,
          _isc.getType<List<_ig2ulro6.ActionTask>>,
          _isc.getType<List<_i30690kx.Department>>,
          _isc.getType<List<_ium4dl39.OrganizationMember>>,
          _isc.getType<List<_i6br66rl.OrganizationInvitation>>,
          _isc.getType<List<_iw8zamkd.RoomParticipant>>,
          _isc.getType<List<_ijvmy76x.Challenge>>,
          _isc.getType<List<_imk6klpb.Idea>>,
          _isc.getType<List<_i3tfnmdy.VotingSession>>,
          _isc.getType<List<_iwcp7nla.VotingOption>>,
          _isc.getType<List<_i5xvoyw5.DiscussionMessage>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_i21bnd5i.NotificationItem>>,
          _isc.getType<List<_impzkmdr.AuditLog>>,
          _isc.getType<List<String>>,
          _isc.getType<List<int?>>,
          _isc.getType<List<int?>?>,
          _isc.getType<List<_i1m07t4o.VotingOption>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_igo637x2.Organization>>,
          _isc.getType<List<_icgqvnke.Room>>,
          _isc.getType<List<_i5t17fj3.ActionTask>>,
          _isc.getType<List<_iv9x26wg.TaskComment>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'ActionTask',
          'AiSummaryResult',
          'AnalyticsSummary',
          'AuditLog',
          'Challenge',
          'ChallengeStatus',
          'CollectiveMoment',
          'CollectiveMomentType',
          'DashboardSummary',
          'Decision',
          'DecisionStatus',
          'Department',
          'DiscussionMessage',
          'OrgRole',
          'Greeting',
          'Idea',
          'IdeaSupport',
          'MeldoraException',
          'MeldoraProfile',
          'NotificationItem',
          'NotificationType',
          'Organization',
          'OrganizationInvitation',
          'OrganizationMember',
          'OrganizationOverview',
          'OutcomeSummary',
          'PriorityLevel',
          'Room',
          'RoomActivity',
          'RoomCategory',
          'RoomEvent',
          'RoomParticipant',
          'RoomSnapshot',
          'RoomStatus',
          'RoomVisibility',
          'TaskComment',
          'TaskStatus',
          'Vote',
          'VotingOption',
          'VotingSession',
          'VotingStatus',
          'VotingType',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ig2ulro6.ActionTask) {
      return _ig2ulro6.ActionTask.fromJson(data) as T;
    }
    if (t == _izrp46nt.AiSummaryResult) {
      return _izrp46nt.AiSummaryResult.fromJson(data) as T;
    }
    if (t == _imwg2wcc.AnalyticsSummary) {
      return _imwg2wcc.AnalyticsSummary.fromJson(data) as T;
    }
    if (t == _itixckla.AuditLog) {
      return _itixckla.AuditLog.fromJson(data) as T;
    }
    if (t == _ijvmy76x.Challenge) {
      return _ijvmy76x.Challenge.fromJson(data) as T;
    }
    if (t == _i79y6kyx.ChallengeStatus) {
      return _i79y6kyx.ChallengeStatus.fromJson(data) as T;
    }
    if (t == _ir6mm6q9.CollectiveMoment) {
      return _ir6mm6q9.CollectiveMoment.fromJson(data) as T;
    }
    if (t == _iyxssxo6.CollectiveMomentType) {
      return _iyxssxo6.CollectiveMomentType.fromJson(data) as T;
    }
    if (t == _ijes90i9.DashboardSummary) {
      return _ijes90i9.DashboardSummary.fromJson(data) as T;
    }
    if (t == _idri5ky4.Decision) {
      return _idri5ky4.Decision.fromJson(data) as T;
    }
    if (t == _i72t5pn0.DecisionStatus) {
      return _i72t5pn0.DecisionStatus.fromJson(data) as T;
    }
    if (t == _i30690kx.Department) {
      return _i30690kx.Department.fromJson(data) as T;
    }
    if (t == _i5xvoyw5.DiscussionMessage) {
      return _i5xvoyw5.DiscussionMessage.fromJson(data) as T;
    }
    if (t == _i6e9dcvd.OrgRole) {
      return _i6e9dcvd.OrgRole.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _imk6klpb.Idea) {
      return _imk6klpb.Idea.fromJson(data) as T;
    }
    if (t == _izjcu1ho.IdeaSupport) {
      return _izjcu1ho.IdeaSupport.fromJson(data) as T;
    }
    if (t == _iq4ny2ht.MeldoraException) {
      return _iq4ny2ht.MeldoraException.fromJson(data) as T;
    }
    if (t == _imhqdorf.MeldoraProfile) {
      return _imhqdorf.MeldoraProfile.fromJson(data) as T;
    }
    if (t == _ibnriwqw.NotificationItem) {
      return _ibnriwqw.NotificationItem.fromJson(data) as T;
    }
    if (t == _igc0nsfd.NotificationType) {
      return _igc0nsfd.NotificationType.fromJson(data) as T;
    }
    if (t == _irjtvpke.Organization) {
      return _irjtvpke.Organization.fromJson(data) as T;
    }
    if (t == _i6br66rl.OrganizationInvitation) {
      return _i6br66rl.OrganizationInvitation.fromJson(data) as T;
    }
    if (t == _ium4dl39.OrganizationMember) {
      return _ium4dl39.OrganizationMember.fromJson(data) as T;
    }
    if (t == _isv1egnq.OrganizationOverview) {
      return _isv1egnq.OrganizationOverview.fromJson(data) as T;
    }
    if (t == _ifecov2r.OutcomeSummary) {
      return _ifecov2r.OutcomeSummary.fromJson(data) as T;
    }
    if (t == _i5hi2tep.PriorityLevel) {
      return _i5hi2tep.PriorityLevel.fromJson(data) as T;
    }
    if (t == _ieflxecy.Room) {
      return _ieflxecy.Room.fromJson(data) as T;
    }
    if (t == _ip21nigz.RoomActivity) {
      return _ip21nigz.RoomActivity.fromJson(data) as T;
    }
    if (t == _izluahdh.RoomCategory) {
      return _izluahdh.RoomCategory.fromJson(data) as T;
    }
    if (t == _iruib8ha.RoomEvent) {
      return _iruib8ha.RoomEvent.fromJson(data) as T;
    }
    if (t == _iw8zamkd.RoomParticipant) {
      return _iw8zamkd.RoomParticipant.fromJson(data) as T;
    }
    if (t == _idho5v64.RoomSnapshot) {
      return _idho5v64.RoomSnapshot.fromJson(data) as T;
    }
    if (t == _ilj1at52.RoomStatus) {
      return _ilj1at52.RoomStatus.fromJson(data) as T;
    }
    if (t == _ist6htdz.RoomVisibility) {
      return _ist6htdz.RoomVisibility.fromJson(data) as T;
    }
    if (t == _idyelr3t.TaskComment) {
      return _idyelr3t.TaskComment.fromJson(data) as T;
    }
    if (t == _ic097rko.TaskStatus) {
      return _ic097rko.TaskStatus.fromJson(data) as T;
    }
    if (t == _idh2mpcr.Vote) {
      return _idh2mpcr.Vote.fromJson(data) as T;
    }
    if (t == _iwcp7nla.VotingOption) {
      return _iwcp7nla.VotingOption.fromJson(data) as T;
    }
    if (t == _i3tfnmdy.VotingSession) {
      return _i3tfnmdy.VotingSession.fromJson(data) as T;
    }
    if (t == _i22m9cvy.VotingStatus) {
      return _i22m9cvy.VotingStatus.fromJson(data) as T;
    }
    if (t == _ikit6tkm.VotingType) {
      return _ikit6tkm.VotingType.fromJson(data) as T;
    }
    if (t == _isc.getType<_ig2ulro6.ActionTask?>()) {
      return (data != null ? _ig2ulro6.ActionTask.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izrp46nt.AiSummaryResult?>()) {
      return (data != null ? _izrp46nt.AiSummaryResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imwg2wcc.AnalyticsSummary?>()) {
      return (data != null ? _imwg2wcc.AnalyticsSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itixckla.AuditLog?>()) {
      return (data != null ? _itixckla.AuditLog.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijvmy76x.Challenge?>()) {
      return (data != null ? _ijvmy76x.Challenge.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i79y6kyx.ChallengeStatus?>()) {
      return (data != null ? _i79y6kyx.ChallengeStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir6mm6q9.CollectiveMoment?>()) {
      return (data != null ? _ir6mm6q9.CollectiveMoment.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iyxssxo6.CollectiveMomentType?>()) {
      return (data != null
              ? _iyxssxo6.CollectiveMomentType.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idri5ky4.Decision?>()) {
      return (data != null ? _idri5ky4.Decision.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i72t5pn0.DecisionStatus?>()) {
      return (data != null ? _i72t5pn0.DecisionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i30690kx.Department?>()) {
      return (data != null ? _i30690kx.Department.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5xvoyw5.DiscussionMessage?>()) {
      return (data != null ? _i5xvoyw5.DiscussionMessage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6e9dcvd.OrgRole?>()) {
      return (data != null ? _i6e9dcvd.OrgRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imk6klpb.Idea?>()) {
      return (data != null ? _imk6klpb.Idea.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izjcu1ho.IdeaSupport?>()) {
      return (data != null ? _izjcu1ho.IdeaSupport.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iq4ny2ht.MeldoraException?>()) {
      return (data != null ? _iq4ny2ht.MeldoraException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imhqdorf.MeldoraProfile?>()) {
      return (data != null ? _imhqdorf.MeldoraProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ibnriwqw.NotificationItem?>()) {
      return (data != null ? _ibnriwqw.NotificationItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igc0nsfd.NotificationType?>()) {
      return (data != null ? _igc0nsfd.NotificationType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_irjtvpke.Organization?>()) {
      return (data != null ? _irjtvpke.Organization.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6br66rl.OrganizationInvitation?>()) {
      return (data != null
              ? _i6br66rl.OrganizationInvitation.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ium4dl39.OrganizationMember?>()) {
      return (data != null ? _ium4dl39.OrganizationMember.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isv1egnq.OrganizationOverview?>()) {
      return (data != null
              ? _isv1egnq.OrganizationOverview.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ifecov2r.OutcomeSummary?>()) {
      return (data != null ? _ifecov2r.OutcomeSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i5hi2tep.PriorityLevel?>()) {
      return (data != null ? _i5hi2tep.PriorityLevel.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ieflxecy.Room?>()) {
      return (data != null ? _ieflxecy.Room.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ip21nigz.RoomActivity?>()) {
      return (data != null ? _ip21nigz.RoomActivity.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izluahdh.RoomCategory?>()) {
      return (data != null ? _izluahdh.RoomCategory.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iruib8ha.RoomEvent?>()) {
      return (data != null ? _iruib8ha.RoomEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iw8zamkd.RoomParticipant?>()) {
      return (data != null ? _iw8zamkd.RoomParticipant.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idho5v64.RoomSnapshot?>()) {
      return (data != null ? _idho5v64.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ilj1at52.RoomStatus?>()) {
      return (data != null ? _ilj1at52.RoomStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ist6htdz.RoomVisibility?>()) {
      return (data != null ? _ist6htdz.RoomVisibility.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idyelr3t.TaskComment?>()) {
      return (data != null ? _idyelr3t.TaskComment.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ic097rko.TaskStatus?>()) {
      return (data != null ? _ic097rko.TaskStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idh2mpcr.Vote?>()) {
      return (data != null ? _idh2mpcr.Vote.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iwcp7nla.VotingOption?>()) {
      return (data != null ? _iwcp7nla.VotingOption.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3tfnmdy.VotingSession?>()) {
      return (data != null ? _i3tfnmdy.VotingSession.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i22m9cvy.VotingStatus?>()) {
      return (data != null ? _i22m9cvy.VotingStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikit6tkm.VotingType?>()) {
      return (data != null ? _ikit6tkm.VotingType.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ip21nigz.RoomActivity>) {
      return (data as List)
              .map((e) => deserialize<_ip21nigz.RoomActivity>(e))
              .toList()
          as T;
    }
    if (t == List<_irjtvpke.Organization>) {
      return (data as List)
              .map((e) => deserialize<_irjtvpke.Organization>(e))
              .toList()
          as T;
    }
    if (t == List<_ieflxecy.Room>) {
      return (data as List).map((e) => deserialize<_ieflxecy.Room>(e)).toList()
          as T;
    }
    if (t == List<_idri5ky4.Decision>) {
      return (data as List)
              .map((e) => deserialize<_idri5ky4.Decision>(e))
              .toList()
          as T;
    }
    if (t == List<_ig2ulro6.ActionTask>) {
      return (data as List)
              .map((e) => deserialize<_ig2ulro6.ActionTask>(e))
              .toList()
          as T;
    }
    if (t == List<_i30690kx.Department>) {
      return (data as List)
              .map((e) => deserialize<_i30690kx.Department>(e))
              .toList()
          as T;
    }
    if (t == List<_ium4dl39.OrganizationMember>) {
      return (data as List)
              .map((e) => deserialize<_ium4dl39.OrganizationMember>(e))
              .toList()
          as T;
    }
    if (t == List<_i6br66rl.OrganizationInvitation>) {
      return (data as List)
              .map((e) => deserialize<_i6br66rl.OrganizationInvitation>(e))
              .toList()
          as T;
    }
    if (t == List<_iw8zamkd.RoomParticipant>) {
      return (data as List)
              .map((e) => deserialize<_iw8zamkd.RoomParticipant>(e))
              .toList()
          as T;
    }
    if (t == List<_ijvmy76x.Challenge>) {
      return (data as List)
              .map((e) => deserialize<_ijvmy76x.Challenge>(e))
              .toList()
          as T;
    }
    if (t == List<_imk6klpb.Idea>) {
      return (data as List).map((e) => deserialize<_imk6klpb.Idea>(e)).toList()
          as T;
    }
    if (t == List<_i3tfnmdy.VotingSession>) {
      return (data as List)
              .map((e) => deserialize<_i3tfnmdy.VotingSession>(e))
              .toList()
          as T;
    }
    if (t == List<_iwcp7nla.VotingOption>) {
      return (data as List)
              .map((e) => deserialize<_iwcp7nla.VotingOption>(e))
              .toList()
          as T;
    }
    if (t == List<_i5xvoyw5.DiscussionMessage>) {
      return (data as List)
              .map((e) => deserialize<_i5xvoyw5.DiscussionMessage>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i21bnd5i.NotificationItem>) {
      return (data as List)
              .map((e) => deserialize<_i21bnd5i.NotificationItem>(e))
              .toList()
          as T;
    }
    if (t == List<_impzkmdr.AuditLog>) {
      return (data as List)
              .map((e) => deserialize<_impzkmdr.AuditLog>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<int?>) {
      return (data as List).map((e) => deserialize<int?>(e)).toList() as T;
    }
    if (t == _isc.getType<List<int?>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<int?>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i1m07t4o.VotingOption>) {
      return (data as List)
              .map((e) => deserialize<_i1m07t4o.VotingOption>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_igo637x2.Organization>) {
      return (data as List)
              .map((e) => deserialize<_igo637x2.Organization>(e))
              .toList()
          as T;
    }
    if (t == List<_icgqvnke.Room>) {
      return (data as List).map((e) => deserialize<_icgqvnke.Room>(e)).toList()
          as T;
    }
    if (t == List<_i5t17fj3.ActionTask>) {
      return (data as List)
              .map((e) => deserialize<_i5t17fj3.ActionTask>(e))
              .toList()
          as T;
    }
    if (t == List<_iv9x26wg.TaskComment>) {
      return (data as List)
              .map((e) => deserialize<_iv9x26wg.TaskComment>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ig2ulro6.ActionTask => 'ActionTask',
      _izrp46nt.AiSummaryResult => 'AiSummaryResult',
      _imwg2wcc.AnalyticsSummary => 'AnalyticsSummary',
      _itixckla.AuditLog => 'AuditLog',
      _ijvmy76x.Challenge => 'Challenge',
      _i79y6kyx.ChallengeStatus => 'ChallengeStatus',
      _ir6mm6q9.CollectiveMoment => 'CollectiveMoment',
      _iyxssxo6.CollectiveMomentType => 'CollectiveMomentType',
      _ijes90i9.DashboardSummary => 'DashboardSummary',
      _idri5ky4.Decision => 'Decision',
      _i72t5pn0.DecisionStatus => 'DecisionStatus',
      _i30690kx.Department => 'Department',
      _i5xvoyw5.DiscussionMessage => 'DiscussionMessage',
      _i6e9dcvd.OrgRole => 'OrgRole',
      _izw8z7ou.Greeting => 'Greeting',
      _imk6klpb.Idea => 'Idea',
      _izjcu1ho.IdeaSupport => 'IdeaSupport',
      _iq4ny2ht.MeldoraException => 'MeldoraException',
      _imhqdorf.MeldoraProfile => 'MeldoraProfile',
      _ibnriwqw.NotificationItem => 'NotificationItem',
      _igc0nsfd.NotificationType => 'NotificationType',
      _irjtvpke.Organization => 'Organization',
      _i6br66rl.OrganizationInvitation => 'OrganizationInvitation',
      _ium4dl39.OrganizationMember => 'OrganizationMember',
      _isv1egnq.OrganizationOverview => 'OrganizationOverview',
      _ifecov2r.OutcomeSummary => 'OutcomeSummary',
      _i5hi2tep.PriorityLevel => 'PriorityLevel',
      _ieflxecy.Room => 'Room',
      _ip21nigz.RoomActivity => 'RoomActivity',
      _izluahdh.RoomCategory => 'RoomCategory',
      _iruib8ha.RoomEvent => 'RoomEvent',
      _iw8zamkd.RoomParticipant => 'RoomParticipant',
      _idho5v64.RoomSnapshot => 'RoomSnapshot',
      _ilj1at52.RoomStatus => 'RoomStatus',
      _ist6htdz.RoomVisibility => 'RoomVisibility',
      _idyelr3t.TaskComment => 'TaskComment',
      _ic097rko.TaskStatus => 'TaskStatus',
      _idh2mpcr.Vote => 'Vote',
      _iwcp7nla.VotingOption => 'VotingOption',
      _i3tfnmdy.VotingSession => 'VotingSession',
      _i22m9cvy.VotingStatus => 'VotingStatus',
      _ikit6tkm.VotingType => 'VotingType',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('meldora.', '');
    }

    switch (data) {
      case _ig2ulro6.ActionTask():
        return 'ActionTask';
      case _izrp46nt.AiSummaryResult():
        return 'AiSummaryResult';
      case _imwg2wcc.AnalyticsSummary():
        return 'AnalyticsSummary';
      case _itixckla.AuditLog():
        return 'AuditLog';
      case _ijvmy76x.Challenge():
        return 'Challenge';
      case _i79y6kyx.ChallengeStatus():
        return 'ChallengeStatus';
      case _ir6mm6q9.CollectiveMoment():
        return 'CollectiveMoment';
      case _iyxssxo6.CollectiveMomentType():
        return 'CollectiveMomentType';
      case _ijes90i9.DashboardSummary():
        return 'DashboardSummary';
      case _idri5ky4.Decision():
        return 'Decision';
      case _i72t5pn0.DecisionStatus():
        return 'DecisionStatus';
      case _i30690kx.Department():
        return 'Department';
      case _i5xvoyw5.DiscussionMessage():
        return 'DiscussionMessage';
      case _i6e9dcvd.OrgRole():
        return 'OrgRole';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _imk6klpb.Idea():
        return 'Idea';
      case _izjcu1ho.IdeaSupport():
        return 'IdeaSupport';
      case _iq4ny2ht.MeldoraException():
        return 'MeldoraException';
      case _imhqdorf.MeldoraProfile():
        return 'MeldoraProfile';
      case _ibnriwqw.NotificationItem():
        return 'NotificationItem';
      case _igc0nsfd.NotificationType():
        return 'NotificationType';
      case _irjtvpke.Organization():
        return 'Organization';
      case _i6br66rl.OrganizationInvitation():
        return 'OrganizationInvitation';
      case _ium4dl39.OrganizationMember():
        return 'OrganizationMember';
      case _isv1egnq.OrganizationOverview():
        return 'OrganizationOverview';
      case _ifecov2r.OutcomeSummary():
        return 'OutcomeSummary';
      case _i5hi2tep.PriorityLevel():
        return 'PriorityLevel';
      case _ieflxecy.Room():
        return 'Room';
      case _ip21nigz.RoomActivity():
        return 'RoomActivity';
      case _izluahdh.RoomCategory():
        return 'RoomCategory';
      case _iruib8ha.RoomEvent():
        return 'RoomEvent';
      case _iw8zamkd.RoomParticipant():
        return 'RoomParticipant';
      case _idho5v64.RoomSnapshot():
        return 'RoomSnapshot';
      case _ilj1at52.RoomStatus():
        return 'RoomStatus';
      case _ist6htdz.RoomVisibility():
        return 'RoomVisibility';
      case _idyelr3t.TaskComment():
        return 'TaskComment';
      case _ic097rko.TaskStatus():
        return 'TaskStatus';
      case _idh2mpcr.Vote():
        return 'Vote';
      case _iwcp7nla.VotingOption():
        return 'VotingOption';
      case _i3tfnmdy.VotingSession():
        return 'VotingSession';
      case _i22m9cvy.VotingStatus():
        return 'VotingStatus';
      case _ikit6tkm.VotingType():
        return 'VotingType';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ActionTask') {
      return deserialize<_ig2ulro6.ActionTask>(data['data']);
    }
    if (dataClassName == 'AiSummaryResult') {
      return deserialize<_izrp46nt.AiSummaryResult>(data['data']);
    }
    if (dataClassName == 'AnalyticsSummary') {
      return deserialize<_imwg2wcc.AnalyticsSummary>(data['data']);
    }
    if (dataClassName == 'AuditLog') {
      return deserialize<_itixckla.AuditLog>(data['data']);
    }
    if (dataClassName == 'Challenge') {
      return deserialize<_ijvmy76x.Challenge>(data['data']);
    }
    if (dataClassName == 'ChallengeStatus') {
      return deserialize<_i79y6kyx.ChallengeStatus>(data['data']);
    }
    if (dataClassName == 'CollectiveMoment') {
      return deserialize<_ir6mm6q9.CollectiveMoment>(data['data']);
    }
    if (dataClassName == 'CollectiveMomentType') {
      return deserialize<_iyxssxo6.CollectiveMomentType>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_ijes90i9.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'Decision') {
      return deserialize<_idri5ky4.Decision>(data['data']);
    }
    if (dataClassName == 'DecisionStatus') {
      return deserialize<_i72t5pn0.DecisionStatus>(data['data']);
    }
    if (dataClassName == 'Department') {
      return deserialize<_i30690kx.Department>(data['data']);
    }
    if (dataClassName == 'DiscussionMessage') {
      return deserialize<_i5xvoyw5.DiscussionMessage>(data['data']);
    }
    if (dataClassName == 'OrgRole') {
      return deserialize<_i6e9dcvd.OrgRole>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Idea') {
      return deserialize<_imk6klpb.Idea>(data['data']);
    }
    if (dataClassName == 'IdeaSupport') {
      return deserialize<_izjcu1ho.IdeaSupport>(data['data']);
    }
    if (dataClassName == 'MeldoraException') {
      return deserialize<_iq4ny2ht.MeldoraException>(data['data']);
    }
    if (dataClassName == 'MeldoraProfile') {
      return deserialize<_imhqdorf.MeldoraProfile>(data['data']);
    }
    if (dataClassName == 'NotificationItem') {
      return deserialize<_ibnriwqw.NotificationItem>(data['data']);
    }
    if (dataClassName == 'NotificationType') {
      return deserialize<_igc0nsfd.NotificationType>(data['data']);
    }
    if (dataClassName == 'Organization') {
      return deserialize<_irjtvpke.Organization>(data['data']);
    }
    if (dataClassName == 'OrganizationInvitation') {
      return deserialize<_i6br66rl.OrganizationInvitation>(data['data']);
    }
    if (dataClassName == 'OrganizationMember') {
      return deserialize<_ium4dl39.OrganizationMember>(data['data']);
    }
    if (dataClassName == 'OrganizationOverview') {
      return deserialize<_isv1egnq.OrganizationOverview>(data['data']);
    }
    if (dataClassName == 'OutcomeSummary') {
      return deserialize<_ifecov2r.OutcomeSummary>(data['data']);
    }
    if (dataClassName == 'PriorityLevel') {
      return deserialize<_i5hi2tep.PriorityLevel>(data['data']);
    }
    if (dataClassName == 'Room') {
      return deserialize<_ieflxecy.Room>(data['data']);
    }
    if (dataClassName == 'RoomActivity') {
      return deserialize<_ip21nigz.RoomActivity>(data['data']);
    }
    if (dataClassName == 'RoomCategory') {
      return deserialize<_izluahdh.RoomCategory>(data['data']);
    }
    if (dataClassName == 'RoomEvent') {
      return deserialize<_iruib8ha.RoomEvent>(data['data']);
    }
    if (dataClassName == 'RoomParticipant') {
      return deserialize<_iw8zamkd.RoomParticipant>(data['data']);
    }
    if (dataClassName == 'RoomSnapshot') {
      return deserialize<_idho5v64.RoomSnapshot>(data['data']);
    }
    if (dataClassName == 'RoomStatus') {
      return deserialize<_ilj1at52.RoomStatus>(data['data']);
    }
    if (dataClassName == 'RoomVisibility') {
      return deserialize<_ist6htdz.RoomVisibility>(data['data']);
    }
    if (dataClassName == 'TaskComment') {
      return deserialize<_idyelr3t.TaskComment>(data['data']);
    }
    if (dataClassName == 'TaskStatus') {
      return deserialize<_ic097rko.TaskStatus>(data['data']);
    }
    if (dataClassName == 'Vote') {
      return deserialize<_idh2mpcr.Vote>(data['data']);
    }
    if (dataClassName == 'VotingOption') {
      return deserialize<_iwcp7nla.VotingOption>(data['data']);
    }
    if (dataClassName == 'VotingSession') {
      return deserialize<_i3tfnmdy.VotingSession>(data['data']);
    }
    if (dataClassName == 'VotingStatus') {
      return deserialize<_i22m9cvy.VotingStatus>(data['data']);
    }
    if (dataClassName == 'VotingType') {
      return deserialize<_ikit6tkm.VotingType>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('meldora', this);
    _iacc.Protocol().registerHostProtocol('meldora', this);
  }

  @override
  String getModuleName() => 'meldora';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
