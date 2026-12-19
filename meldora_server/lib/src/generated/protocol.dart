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
import 'package:meldora_server/src/generated/action_task.dart' as _iae2l8gi;
import 'package:meldora_server/src/generated/audit_log.dart' as _igh17kjr;
import 'package:meldora_server/src/generated/notification_item.dart'
    as _i4f3563l;
import 'package:meldora_server/src/generated/organization.dart' as _ixfk6v7d;
import 'package:meldora_server/src/generated/room.dart' as _i08ylnc0;
import 'package:meldora_server/src/generated/task_comment.dart' as _iaj7gvjq;
import 'package:meldora_server/src/generated/voting_option.dart' as _i5hqv9qe;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ig2ulro6.ActionTask>,
          _is.getType<_izrp46nt.AiSummaryResult>,
          _is.getType<_imwg2wcc.AnalyticsSummary>,
          _is.getType<_itixckla.AuditLog>,
          _is.getType<_ijvmy76x.Challenge>,
          _is.getType<_i79y6kyx.ChallengeStatus>,
          _is.getType<_ir6mm6q9.CollectiveMoment>,
          _is.getType<_iyxssxo6.CollectiveMomentType>,
          _is.getType<_ijes90i9.DashboardSummary>,
          _is.getType<_idri5ky4.Decision>,
          _is.getType<_i72t5pn0.DecisionStatus>,
          _is.getType<_i30690kx.Department>,
          _is.getType<_i5xvoyw5.DiscussionMessage>,
          _is.getType<_i6e9dcvd.OrgRole>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_imk6klpb.Idea>,
          _is.getType<_izjcu1ho.IdeaSupport>,
          _is.getType<_iq4ny2ht.MeldoraException>,
          _is.getType<_imhqdorf.MeldoraProfile>,
          _is.getType<_ibnriwqw.NotificationItem>,
          _is.getType<_igc0nsfd.NotificationType>,
          _is.getType<_irjtvpke.Organization>,
          _is.getType<_i6br66rl.OrganizationInvitation>,
          _is.getType<_ium4dl39.OrganizationMember>,
          _is.getType<_isv1egnq.OrganizationOverview>,
          _is.getType<_ifecov2r.OutcomeSummary>,
          _is.getType<_i5hi2tep.PriorityLevel>,
          _is.getType<_ieflxecy.Room>,
          _is.getType<_ip21nigz.RoomActivity>,
          _is.getType<_izluahdh.RoomCategory>,
          _is.getType<_iruib8ha.RoomEvent>,
          _is.getType<_iw8zamkd.RoomParticipant>,
          _is.getType<_idho5v64.RoomSnapshot>,
          _is.getType<_ilj1at52.RoomStatus>,
          _is.getType<_ist6htdz.RoomVisibility>,
          _is.getType<_idyelr3t.TaskComment>,
          _is.getType<_ic097rko.TaskStatus>,
          _is.getType<_idh2mpcr.Vote>,
          _is.getType<_iwcp7nla.VotingOption>,
          _is.getType<_i3tfnmdy.VotingSession>,
          _is.getType<_i22m9cvy.VotingStatus>,
          _is.getType<_ikit6tkm.VotingType>,
          _is.getType<_ig2ulro6.ActionTask?>,
          _is.getType<_izrp46nt.AiSummaryResult?>,
          _is.getType<_imwg2wcc.AnalyticsSummary?>,
          _is.getType<_itixckla.AuditLog?>,
          _is.getType<_ijvmy76x.Challenge?>,
          _is.getType<_i79y6kyx.ChallengeStatus?>,
          _is.getType<_ir6mm6q9.CollectiveMoment?>,
          _is.getType<_iyxssxo6.CollectiveMomentType?>,
          _is.getType<_ijes90i9.DashboardSummary?>,
          _is.getType<_idri5ky4.Decision?>,
          _is.getType<_i72t5pn0.DecisionStatus?>,
          _is.getType<_i30690kx.Department?>,
          _is.getType<_i5xvoyw5.DiscussionMessage?>,
          _is.getType<_i6e9dcvd.OrgRole?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_imk6klpb.Idea?>,
          _is.getType<_izjcu1ho.IdeaSupport?>,
          _is.getType<_iq4ny2ht.MeldoraException?>,
          _is.getType<_imhqdorf.MeldoraProfile?>,
          _is.getType<_ibnriwqw.NotificationItem?>,
          _is.getType<_igc0nsfd.NotificationType?>,
          _is.getType<_irjtvpke.Organization?>,
          _is.getType<_i6br66rl.OrganizationInvitation?>,
          _is.getType<_ium4dl39.OrganizationMember?>,
          _is.getType<_isv1egnq.OrganizationOverview?>,
          _is.getType<_ifecov2r.OutcomeSummary?>,
          _is.getType<_i5hi2tep.PriorityLevel?>,
          _is.getType<_ieflxecy.Room?>,
          _is.getType<_ip21nigz.RoomActivity?>,
          _is.getType<_izluahdh.RoomCategory?>,
          _is.getType<_iruib8ha.RoomEvent?>,
          _is.getType<_iw8zamkd.RoomParticipant?>,
          _is.getType<_idho5v64.RoomSnapshot?>,
          _is.getType<_ilj1at52.RoomStatus?>,
          _is.getType<_ist6htdz.RoomVisibility?>,
          _is.getType<_idyelr3t.TaskComment?>,
          _is.getType<_ic097rko.TaskStatus?>,
          _is.getType<_idh2mpcr.Vote?>,
          _is.getType<_iwcp7nla.VotingOption?>,
          _is.getType<_i3tfnmdy.VotingSession?>,
          _is.getType<_i22m9cvy.VotingStatus?>,
          _is.getType<_ikit6tkm.VotingType?>,
          _is.getType<List<String>>,
          _is.getType<List<_ip21nigz.RoomActivity>>,
          _is.getType<List<_irjtvpke.Organization>>,
          _is.getType<List<_ieflxecy.Room>>,
          _is.getType<List<_idri5ky4.Decision>>,
          _is.getType<List<_ig2ulro6.ActionTask>>,
          _is.getType<List<_i30690kx.Department>>,
          _is.getType<List<_ium4dl39.OrganizationMember>>,
          _is.getType<List<_i6br66rl.OrganizationInvitation>>,
          _is.getType<List<_iw8zamkd.RoomParticipant>>,
          _is.getType<List<_ijvmy76x.Challenge>>,
          _is.getType<List<_imk6klpb.Idea>>,
          _is.getType<List<_i3tfnmdy.VotingSession>>,
          _is.getType<List<_iwcp7nla.VotingOption>>,
          _is.getType<List<_i5xvoyw5.DiscussionMessage>>,
          _is.getType<List<int>>,
          _is.getType<List<_i4f3563l.NotificationItem>>,
          _is.getType<List<_igh17kjr.AuditLog>>,
          _is.getType<List<String>>,
          _is.getType<List<int?>>,
          _is.getType<List<int?>?>,
          _is.getType<List<_i5hqv9qe.VotingOption>>,
          _is.getType<List<int>>,
          _is.getType<List<_ixfk6v7d.Organization>>,
          _is.getType<List<_i08ylnc0.Room>>,
          _is.getType<List<_iae2l8gi.ActionTask>>,
          _is.getType<List<_iaj7gvjq.TaskComment>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'action_task',
      dartName: 'ActionTask',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'decisionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'assigneeUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'assigneeName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdByUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'priority',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:PriorityLevel',
          columnDefault: '\'medium\'',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TaskStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'deadline',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'progressPercent',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'action_task_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'action_task_fk_1',
          columns: ['organizationId'],
          referenceTable: 'organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'action_task_fk_2',
          columns: ['decisionId'],
          referenceTable: 'decision',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'action_task_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'action_task_assignee_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'assigneeUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'action_task_org_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'audit_log',
      dartName: 'AuditLog',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'actorUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'actorName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'resourceType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'resourceId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'details',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'audit_log_fk_0',
          columns: ['organizationId'],
          referenceTable: 'organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'audit_log_fk_1',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'audit_log_org_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'audit_log_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'challenge',
      dartName: 'Challenge',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'priority',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:PriorityLevel',
          columnDefault: '\'medium\'',
        ),
        _isp.ColumnDefinition(
          name: 'deadline',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdByUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'createdByName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ChallengeStatus',
          columnDefault: '\'open\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'challenge_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'challenge_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'decision',
      dartName: 'Decision',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'challengeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'votingSessionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'winningIdeaId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DecisionStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'decidedByUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'decidedByName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'rationale',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'totalVotesSnapshot',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'decidedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'decision_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'decision_fk_1',
          columns: ['challengeId'],
          referenceTable: 'challenge',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'decision_fk_2',
          columns: ['votingSessionId'],
          referenceTable: 'voting_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'decision_fk_3',
          columns: ['winningIdeaId'],
          referenceTable: 'idea',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'decision_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'department',
      dartName: 'Department',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'headUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'department_fk_0',
          columns: ['organizationId'],
          referenceTable: 'organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'department_org_name_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'name',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'discussion_message',
      dartName: 'DiscussionMessage',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'ideaId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'authorUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'authorName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'content',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isAnnouncement',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'discussion_message_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'discussion_message_fk_1',
          columns: ['ideaId'],
          referenceTable: 'idea',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'discussion_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'idea',
      dartName: 'Idea',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'challengeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'authorUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'authorName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'supportCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'submitted\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'idea_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'idea_fk_1',
          columns: ['challengeId'],
          referenceTable: 'challenge',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'idea_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'challengeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'idea_support',
      dartName: 'IdeaSupport',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ideaId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'idea_support_fk_0',
          columns: ['ideaId'],
          referenceTable: 'idea',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'idea_support_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ideaId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'meldora_profile',
      dartName: 'MeldoraProfile',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'avatarUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'activeOrganizationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'designation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'Member\'',
        ),
        _isp.ColumnDefinition(
          name: 'defaultRole',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OrgRole',
          columnDefault: '\'employee\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'meldora_profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'meldora_profile_fk_1',
          columns: ['activeOrganizationId'],
          referenceTable: 'organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'meldora_profile_fk_2',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'meldora_profile_auth_user_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'notification_item',
      dartName: 'NotificationItem',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'recipientUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:NotificationType',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isRead',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'notification_item_fk_0',
          columns: ['organizationId'],
          referenceTable: 'organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'notification_item_fk_1',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'notification_recipient_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isRead',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'organization',
      dartName: 'Organization',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'industry',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'logoUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdByUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'organization_slug_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'organization_invitation',
      dartName: 'OrganizationInvitation',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OrgRole',
          columnDefault: '\'employee\'',
        ),
        _isp.ColumnDefinition(
          name: 'inviteCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'invitedByUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'organization_invitation_fk_0',
          columns: ['organizationId'],
          referenceTable: 'organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'organization_invitation_fk_1',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'org_invite_code_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'inviteCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'org_invite_org_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'organization_member',
      dartName: 'OrganizationMember',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'designation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'Member\'',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OrgRole',
          columnDefault: '\'employee\'',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'organization_member_fk_0',
          columns: ['organizationId'],
          referenceTable: 'organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'organization_member_fk_1',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'org_member_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'org_member_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'room',
      dartName: 'Room',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RoomCategory',
        ),
        _isp.ColumnDefinition(
          name: 'roomCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hostUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'hostName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'capacity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '50',
        ),
        _isp.ColumnDefinition(
          name: 'visibility',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RoomVisibility',
          columnDefault: '\'organization\'',
        ),
        _isp.ColumnDefinition(
          name: 'allowGuestJoin',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'allowParticipantIdeas',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'allowParticipantComments',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RoomStatus',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'activeMomentJson',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'room_fk_0',
          columns: ['organizationId'],
          referenceTable: 'organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'room_fk_1',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'room_code_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'room_org_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'room_activity',
      dartName: 'RoomActivity',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'actorUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'actorName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'eventType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'entityType',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'entityId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'room_activity_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'room_activity_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'room_participant',
      dartName: 'RoomParticipant',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OrgRole',
          columnDefault: '\'employee\'',
        ),
        _isp.ColumnDefinition(
          name: 'isHost',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isOnline',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'lastSeenAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'room_participant_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'room_participant_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'room_participant_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'task_comment',
      dartName: 'TaskComment',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'taskId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'authorUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'authorName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'content',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'task_comment_fk_0',
          columns: ['taskId'],
          referenceTable: 'action_task',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'task_comment_task_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'taskId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'vote',
      dartName: 'Vote',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'votingSessionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'optionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'voterUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'voterName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'vote_fk_0',
          columns: ['votingSessionId'],
          referenceTable: 'voting_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'vote_fk_1',
          columns: ['optionId'],
          referenceTable: 'voting_option',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'vote_unique_choice_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'votingSessionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'voterUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'optionId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'vote_session_voter_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'votingSessionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'voterUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'voting_option',
      dartName: 'VotingOption',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'votingSessionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'ideaId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'label',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'voteCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'displayOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'voting_option_fk_0',
          columns: ['votingSessionId'],
          referenceTable: 'voting_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'voting_option_fk_1',
          columns: ['ideaId'],
          referenceTable: 'idea',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'voting_option_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'votingSessionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'voting_session',
      dartName: 'VotingSession',
      schema: 'public',
      module: 'meldora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'challengeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'votingType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:VotingType',
          columnDefault: '\'singleChoice\'',
        ),
        _isp.ColumnDefinition(
          name: 'isAnonymous',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:VotingStatus',
          columnDefault: '\'open\'',
        ),
        _isp.ColumnDefinition(
          name: 'deadline',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdByUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'closedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'voting_session_fk_0',
          columns: ['roomId'],
          referenceTable: 'room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'voting_session_fk_1',
          columns: ['challengeId'],
          referenceTable: 'challenge',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'voting_session_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_ig2ulro6.ActionTask?>()) {
      return (data != null ? _ig2ulro6.ActionTask.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izrp46nt.AiSummaryResult?>()) {
      return (data != null ? _izrp46nt.AiSummaryResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imwg2wcc.AnalyticsSummary?>()) {
      return (data != null ? _imwg2wcc.AnalyticsSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_itixckla.AuditLog?>()) {
      return (data != null ? _itixckla.AuditLog.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijvmy76x.Challenge?>()) {
      return (data != null ? _ijvmy76x.Challenge.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i79y6kyx.ChallengeStatus?>()) {
      return (data != null ? _i79y6kyx.ChallengeStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir6mm6q9.CollectiveMoment?>()) {
      return (data != null ? _ir6mm6q9.CollectiveMoment.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iyxssxo6.CollectiveMomentType?>()) {
      return (data != null
              ? _iyxssxo6.CollectiveMomentType.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_idri5ky4.Decision?>()) {
      return (data != null ? _idri5ky4.Decision.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i72t5pn0.DecisionStatus?>()) {
      return (data != null ? _i72t5pn0.DecisionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i30690kx.Department?>()) {
      return (data != null ? _i30690kx.Department.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5xvoyw5.DiscussionMessage?>()) {
      return (data != null ? _i5xvoyw5.DiscussionMessage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6e9dcvd.OrgRole?>()) {
      return (data != null ? _i6e9dcvd.OrgRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imk6klpb.Idea?>()) {
      return (data != null ? _imk6klpb.Idea.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izjcu1ho.IdeaSupport?>()) {
      return (data != null ? _izjcu1ho.IdeaSupport.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iq4ny2ht.MeldoraException?>()) {
      return (data != null ? _iq4ny2ht.MeldoraException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imhqdorf.MeldoraProfile?>()) {
      return (data != null ? _imhqdorf.MeldoraProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibnriwqw.NotificationItem?>()) {
      return (data != null ? _ibnriwqw.NotificationItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igc0nsfd.NotificationType?>()) {
      return (data != null ? _igc0nsfd.NotificationType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_irjtvpke.Organization?>()) {
      return (data != null ? _irjtvpke.Organization.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6br66rl.OrganizationInvitation?>()) {
      return (data != null
              ? _i6br66rl.OrganizationInvitation.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ium4dl39.OrganizationMember?>()) {
      return (data != null ? _ium4dl39.OrganizationMember.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isv1egnq.OrganizationOverview?>()) {
      return (data != null
              ? _isv1egnq.OrganizationOverview.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifecov2r.OutcomeSummary?>()) {
      return (data != null ? _ifecov2r.OutcomeSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i5hi2tep.PriorityLevel?>()) {
      return (data != null ? _i5hi2tep.PriorityLevel.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ieflxecy.Room?>()) {
      return (data != null ? _ieflxecy.Room.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ip21nigz.RoomActivity?>()) {
      return (data != null ? _ip21nigz.RoomActivity.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izluahdh.RoomCategory?>()) {
      return (data != null ? _izluahdh.RoomCategory.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iruib8ha.RoomEvent?>()) {
      return (data != null ? _iruib8ha.RoomEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iw8zamkd.RoomParticipant?>()) {
      return (data != null ? _iw8zamkd.RoomParticipant.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_idho5v64.RoomSnapshot?>()) {
      return (data != null ? _idho5v64.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ilj1at52.RoomStatus?>()) {
      return (data != null ? _ilj1at52.RoomStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ist6htdz.RoomVisibility?>()) {
      return (data != null ? _ist6htdz.RoomVisibility.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_idyelr3t.TaskComment?>()) {
      return (data != null ? _idyelr3t.TaskComment.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ic097rko.TaskStatus?>()) {
      return (data != null ? _ic097rko.TaskStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idh2mpcr.Vote?>()) {
      return (data != null ? _idh2mpcr.Vote.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iwcp7nla.VotingOption?>()) {
      return (data != null ? _iwcp7nla.VotingOption.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3tfnmdy.VotingSession?>()) {
      return (data != null ? _i3tfnmdy.VotingSession.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i22m9cvy.VotingStatus?>()) {
      return (data != null ? _i22m9cvy.VotingStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikit6tkm.VotingType?>()) {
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
    if (t == List<_i4f3563l.NotificationItem>) {
      return (data as List)
              .map((e) => deserialize<_i4f3563l.NotificationItem>(e))
              .toList()
          as T;
    }
    if (t == List<_igh17kjr.AuditLog>) {
      return (data as List)
              .map((e) => deserialize<_igh17kjr.AuditLog>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<int?>) {
      return (data as List).map((e) => deserialize<int?>(e)).toList() as T;
    }
    if (t == _is.getType<List<int?>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<int?>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i5hqv9qe.VotingOption>) {
      return (data as List)
              .map((e) => deserialize<_i5hqv9qe.VotingOption>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_ixfk6v7d.Organization>) {
      return (data as List)
              .map((e) => deserialize<_ixfk6v7d.Organization>(e))
              .toList()
          as T;
    }
    if (t == List<_i08ylnc0.Room>) {
      return (data as List).map((e) => deserialize<_i08ylnc0.Room>(e)).toList()
          as T;
    }
    if (t == List<_iae2l8gi.ActionTask>) {
      return (data as List)
              .map((e) => deserialize<_iae2l8gi.ActionTask>(e))
              .toList()
          as T;
    }
    if (t == List<_iaj7gvjq.TaskComment>) {
      return (data as List)
              .map((e) => deserialize<_iaj7gvjq.TaskComment>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('meldora', this);
    _iacs.Protocol().registerHostProtocol('meldora', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ig2ulro6.ActionTask:
        return _ig2ulro6.ActionTask.t;
      case _itixckla.AuditLog:
        return _itixckla.AuditLog.t;
      case _ijvmy76x.Challenge:
        return _ijvmy76x.Challenge.t;
      case _idri5ky4.Decision:
        return _idri5ky4.Decision.t;
      case _i30690kx.Department:
        return _i30690kx.Department.t;
      case _i5xvoyw5.DiscussionMessage:
        return _i5xvoyw5.DiscussionMessage.t;
      case _imk6klpb.Idea:
        return _imk6klpb.Idea.t;
      case _izjcu1ho.IdeaSupport:
        return _izjcu1ho.IdeaSupport.t;
      case _imhqdorf.MeldoraProfile:
        return _imhqdorf.MeldoraProfile.t;
      case _ibnriwqw.NotificationItem:
        return _ibnriwqw.NotificationItem.t;
      case _irjtvpke.Organization:
        return _irjtvpke.Organization.t;
      case _i6br66rl.OrganizationInvitation:
        return _i6br66rl.OrganizationInvitation.t;
      case _ium4dl39.OrganizationMember:
        return _ium4dl39.OrganizationMember.t;
      case _ieflxecy.Room:
        return _ieflxecy.Room.t;
      case _ip21nigz.RoomActivity:
        return _ip21nigz.RoomActivity.t;
      case _iw8zamkd.RoomParticipant:
        return _iw8zamkd.RoomParticipant.t;
      case _idyelr3t.TaskComment:
        return _idyelr3t.TaskComment.t;
      case _idh2mpcr.Vote:
        return _idh2mpcr.Vote.t;
      case _iwcp7nla.VotingOption:
        return _iwcp7nla.VotingOption.t;
      case _i3tfnmdy.VotingSession:
        return _i3tfnmdy.VotingSession.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
