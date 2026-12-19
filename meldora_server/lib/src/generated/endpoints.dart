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
import 'package:meldora_server/src/generated/collective_moment_type.dart'
    as _i30si685;
import 'package:meldora_server/src/generated/decision_status.dart' as _itp84k7j;
import 'package:meldora_server/src/generated/enums.dart' as _imjtfsao;
import 'package:meldora_server/src/generated/priority_level.dart' as _itq3nqzm;
import 'package:meldora_server/src/generated/room_category.dart' as _i7uc2h7x;
import 'package:meldora_server/src/generated/room_status.dart' as _i0ct6a6d;
import 'package:meldora_server/src/generated/room_visibility.dart' as _ihmfxv6r;
import 'package:meldora_server/src/generated/task_status.dart' as _i0dc6p9b;
import 'package:meldora_server/src/generated/voting_type.dart' as _iuc66fj7;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/analytics_endpoint.dart' as _ibbhv9ku;
import '../endpoints/collaboration_endpoint.dart' as _it38s895;
import '../endpoints/organization_endpoint.dart' as _i8tughdc;
import '../endpoints/profile_endpoint.dart' as _i2cx2pww;
import '../endpoints/room_endpoint.dart' as _io7erjyw;
import '../endpoints/task_endpoint.dart' as _idmllfay;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'analytics': _ibbhv9ku.AnalyticsEndpoint()
        ..initialize(
          server,
          'analytics',
          null,
        ),
      'collaboration': _it38s895.CollaborationEndpoint()
        ..initialize(
          server,
          'collaboration',
          null,
        ),
      'organization': _i8tughdc.OrganizationEndpoint()
        ..initialize(
          server,
          'organization',
          null,
        ),
      'profile': _i2cx2pww.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'room': _io7erjyw.RoomEndpoint()
        ..initialize(
          server,
          'room',
          null,
        ),
      'task': _idmllfay.TaskEndpoint()
        ..initialize(
          server,
          'task',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['analytics'] = _is.EndpointConnector(
      name: 'analytics',
      endpoint: endpoints['analytics']!,
      methodConnectors: {
        'getAnalyticsSummary': _is.MethodConnector(
          name: 'getAnalyticsSummary',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['analytics'] as _ibbhv9ku.AnalyticsEndpoint)
                  .getAnalyticsSummary(
                    session,
                    organizationId: params['organizationId'],
                  ),
        ),
        'listNotifications': _is.MethodConnector(
          name: 'listNotifications',
          params: {
            'unreadOnly': _is.ParameterDescription(
              name: 'unreadOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['analytics'] as _ibbhv9ku.AnalyticsEndpoint)
                  .listNotifications(
                    session,
                    unreadOnly: params['unreadOnly'],
                  ),
        ),
        'markNotificationRead': _is.MethodConnector(
          name: 'markNotificationRead',
          params: {
            'notificationId': _is.ParameterDescription(
              name: 'notificationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['analytics'] as _ibbhv9ku.AnalyticsEndpoint)
                  .markNotificationRead(
                    session,
                    params['notificationId'],
                  ),
        ),
        'markAllNotificationsRead': _is.MethodConnector(
          name: 'markAllNotificationsRead',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['analytics'] as _ibbhv9ku.AnalyticsEndpoint)
                  .markAllNotificationsRead(session),
        ),
        'listAuditLogs': _is.MethodConnector(
          name: 'listAuditLogs',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['analytics'] as _ibbhv9ku.AnalyticsEndpoint)
                  .listAuditLogs(
                    session,
                    organizationId: params['organizationId'],
                    roomId: params['roomId'],
                    limit: params['limit'],
                  ),
        ),
        'summarizeRoomWithAi': _is.MethodConnector(
          name: 'summarizeRoomWithAi',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['analytics'] as _ibbhv9ku.AnalyticsEndpoint)
                  .summarizeRoomWithAi(
                    session,
                    params['roomId'],
                  ),
        ),
      },
    );
    connectors['collaboration'] = _is.EndpointConnector(
      name: 'collaboration',
      endpoint: endpoints['collaboration']!,
      methodConnectors: {
        'createChallenge': _is.MethodConnector(
          name: 'createChallenge',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'priority': _is.ParameterDescription(
              name: 'priority',
              type: _is.getType<_itq3nqzm.PriorityLevel>(),
              nullable: false,
            ),
            'deadline': _is.ParameterDescription(
              name: 'deadline',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collaboration']
                          as _it38s895.CollaborationEndpoint)
                      .createChallenge(
                        session,
                        roomId: params['roomId'],
                        title: params['title'],
                        description: params['description'],
                        priority: params['priority'],
                        deadline: params['deadline'],
                      ),
        ),
        'submitIdea': _is.MethodConnector(
          name: 'submitIdea',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collaboration']
                          as _it38s895.CollaborationEndpoint)
                      .submitIdea(
                        session,
                        roomId: params['roomId'],
                        challengeId: params['challengeId'],
                        title: params['title'],
                        description: params['description'],
                      ),
        ),
        'toggleIdeaSupport': _is.MethodConnector(
          name: 'toggleIdeaSupport',
          params: {
            'ideaId': _is.ParameterDescription(
              name: 'ideaId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collaboration']
                          as _it38s895.CollaborationEndpoint)
                      .toggleIdeaSupport(
                        session,
                        params['ideaId'],
                      ),
        ),
        'postMessage': _is.MethodConnector(
          name: 'postMessage',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'ideaId': _is.ParameterDescription(
              name: 'ideaId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'content': _is.ParameterDescription(
              name: 'content',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isAnnouncement': _is.ParameterDescription(
              name: 'isAnnouncement',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collaboration']
                          as _it38s895.CollaborationEndpoint)
                      .postMessage(
                        session,
                        roomId: params['roomId'],
                        ideaId: params['ideaId'],
                        content: params['content'],
                        isAnnouncement: params['isAnnouncement'],
                      ),
        ),
        'createVotingSession': _is.MethodConnector(
          name: 'createVotingSession',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'votingType': _is.ParameterDescription(
              name: 'votingType',
              type: _is.getType<_iuc66fj7.VotingType>(),
              nullable: false,
            ),
            'isAnonymous': _is.ParameterDescription(
              name: 'isAnonymous',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'optionLabels': _is.ParameterDescription(
              name: 'optionLabels',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'optionIdeaIds': _is.ParameterDescription(
              name: 'optionIdeaIds',
              type: _is.getType<List<int?>?>(),
              nullable: true,
            ),
            'deadline': _is.ParameterDescription(
              name: 'deadline',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collaboration']
                          as _it38s895.CollaborationEndpoint)
                      .createVotingSession(
                        session,
                        roomId: params['roomId'],
                        challengeId: params['challengeId'],
                        title: params['title'],
                        description: params['description'],
                        votingType: params['votingType'],
                        isAnonymous: params['isAnonymous'],
                        optionLabels: params['optionLabels'],
                        optionIdeaIds: params['optionIdeaIds'],
                        deadline: params['deadline'],
                      ),
        ),
        'castVote': _is.MethodConnector(
          name: 'castVote',
          params: {
            'votingSessionId': _is.ParameterDescription(
              name: 'votingSessionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'optionIds': _is.ParameterDescription(
              name: 'optionIds',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collaboration']
                          as _it38s895.CollaborationEndpoint)
                      .castVote(
                        session,
                        votingSessionId: params['votingSessionId'],
                        optionIds: params['optionIds'],
                      ),
        ),
        'closeVotingSession': _is.MethodConnector(
          name: 'closeVotingSession',
          params: {
            'votingSessionId': _is.ParameterDescription(
              name: 'votingSessionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collaboration']
                          as _it38s895.CollaborationEndpoint)
                      .closeVotingSession(
                        session,
                        params['votingSessionId'],
                      ),
        ),
        'recordDecision': _is.MethodConnector(
          name: 'recordDecision',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'votingSessionId': _is.ParameterDescription(
              name: 'votingSessionId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'winningIdeaId': _is.ParameterDescription(
              name: 'winningIdeaId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'summary': _is.ParameterDescription(
              name: 'summary',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_itp84k7j.DecisionStatus>(),
              nullable: false,
            ),
            'rationale': _is.ParameterDescription(
              name: 'rationale',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collaboration']
                          as _it38s895.CollaborationEndpoint)
                      .recordDecision(
                        session,
                        roomId: params['roomId'],
                        challengeId: params['challengeId'],
                        votingSessionId: params['votingSessionId'],
                        winningIdeaId: params['winningIdeaId'],
                        title: params['title'],
                        summary: params['summary'],
                        status: params['status'],
                        rationale: params['rationale'],
                      ),
        ),
        'getOutcomeSummary': _is.MethodConnector(
          name: 'getOutcomeSummary',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collaboration']
                          as _it38s895.CollaborationEndpoint)
                      .getOutcomeSummary(
                        session,
                        params['roomId'],
                      ),
        ),
        'triggerCollectiveMoment': _is.MethodConnector(
          name: 'triggerCollectiveMoment',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_i30si685.CollectiveMomentType>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'durationSeconds': _is.ParameterDescription(
              name: 'durationSeconds',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collaboration']
                          as _it38s895.CollaborationEndpoint)
                      .triggerCollectiveMoment(
                        session,
                        roomId: params['roomId'],
                        type: params['type'],
                        title: params['title'],
                        message: params['message'],
                        durationSeconds: params['durationSeconds'],
                      ),
        ),
        'clearCollectiveMoment': _is.MethodConnector(
          name: 'clearCollectiveMoment',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collaboration']
                          as _it38s895.CollaborationEndpoint)
                      .clearCollectiveMoment(
                        session,
                        params['roomId'],
                      ),
        ),
      },
    );
    connectors['organization'] = _is.EndpointConnector(
      name: 'organization',
      endpoint: endpoints['organization']!,
      methodConnectors: {
        'createOrganization': _is.MethodConnector(
          name: 'createOrganization',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'industry': _is.ParameterDescription(
              name: 'industry',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organization'] as _i8tughdc.OrganizationEndpoint)
                      .createOrganization(
                        session,
                        name: params['name'],
                        description: params['description'],
                        industry: params['industry'],
                      ),
        ),
        'listMyOrganizations': _is.MethodConnector(
          name: 'listMyOrganizations',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organization'] as _i8tughdc.OrganizationEndpoint)
                      .listMyOrganizations(session),
        ),
        'getOrganizationOverview': _is.MethodConnector(
          name: 'getOrganizationOverview',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organization'] as _i8tughdc.OrganizationEndpoint)
                      .getOrganizationOverview(
                        session,
                        params['organizationId'],
                      ),
        ),
        'createDepartment': _is.MethodConnector(
          name: 'createDepartment',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organization'] as _i8tughdc.OrganizationEndpoint)
                      .createDepartment(
                        session,
                        organizationId: params['organizationId'],
                        name: params['name'],
                        description: params['description'],
                      ),
        ),
        'createInvitation': _is.MethodConnector(
          name: 'createInvitation',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_imjtfsao.OrgRole>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organization'] as _i8tughdc.OrganizationEndpoint)
                      .createInvitation(
                        session,
                        organizationId: params['organizationId'],
                        departmentId: params['departmentId'],
                        email: params['email'],
                        role: params['role'],
                      ),
        ),
        'acceptInvitation': _is.MethodConnector(
          name: 'acceptInvitation',
          params: {
            'inviteCode': _is.ParameterDescription(
              name: 'inviteCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organization'] as _i8tughdc.OrganizationEndpoint)
                      .acceptInvitation(
                        session,
                        params['inviteCode'],
                      ),
        ),
        'updateMemberRole': _is.MethodConnector(
          name: 'updateMemberRole',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'memberUserId': _is.ParameterDescription(
              name: 'memberUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_imjtfsao.OrgRole>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organization'] as _i8tughdc.OrganizationEndpoint)
                      .updateMemberRole(
                        session,
                        organizationId: params['organizationId'],
                        memberUserId: params['memberUserId'],
                        role: params['role'],
                      ),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getMyProfile(session),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'designation': _is.ParameterDescription(
              name: 'designation',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'avatarUrl': _is.ParameterDescription(
              name: 'avatarUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'activeOrganizationId': _is.ParameterDescription(
              name: 'activeOrganizationId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .updateProfile(
                    session,
                    displayName: params['displayName'],
                    designation: params['designation'],
                    avatarUrl: params['avatarUrl'],
                    activeOrganizationId: params['activeOrganizationId'],
                    departmentId: params['departmentId'],
                  ),
        ),
        'getDashboardSummary': _is.MethodConnector(
          name: 'getDashboardSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getDashboardSummary(session),
        ),
      },
    );
    connectors['room'] = _is.EndpointConnector(
      name: 'room',
      endpoint: endpoints['room']!,
      methodConnectors: {
        'createRoom': _is.MethodConnector(
          name: 'createRoom',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_i7uc2h7x.RoomCategory>(),
              nullable: false,
            ),
            'capacity': _is.ParameterDescription(
              name: 'capacity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'visibility': _is.ParameterDescription(
              name: 'visibility',
              type: _is.getType<_ihmfxv6r.RoomVisibility>(),
              nullable: false,
            ),
            'allowGuestJoin': _is.ParameterDescription(
              name: 'allowGuestJoin',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'allowParticipantIdeas': _is.ParameterDescription(
              name: 'allowParticipantIdeas',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'allowParticipantComments': _is.ParameterDescription(
              name: 'allowParticipantComments',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'expiresAt': _is.ParameterDescription(
              name: 'expiresAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _io7erjyw.RoomEndpoint).createRoom(
                    session,
                    organizationId: params['organizationId'],
                    departmentId: params['departmentId'],
                    name: params['name'],
                    description: params['description'],
                    category: params['category'],
                    capacity: params['capacity'],
                    visibility: params['visibility'],
                    allowGuestJoin: params['allowGuestJoin'],
                    allowParticipantIdeas: params['allowParticipantIdeas'],
                    allowParticipantComments:
                        params['allowParticipantComments'],
                    expiresAt: params['expiresAt'],
                  ),
        ),
        'listRooms': _is.MethodConnector(
          name: 'listRooms',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i0ct6a6d.RoomStatus?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _io7erjyw.RoomEndpoint).listRooms(
                    session,
                    organizationId: params['organizationId'],
                    status: params['status'],
                  ),
        ),
        'joinRoom': _is.MethodConnector(
          name: 'joinRoom',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _io7erjyw.RoomEndpoint).joinRoom(
                session,
                params['roomCode'],
              ),
        ),
        'leaveRoom': _is.MethodConnector(
          name: 'leaveRoom',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _io7erjyw.RoomEndpoint).leaveRoom(
                    session,
                    params['roomId'],
                  ),
        ),
        'getRoomSnapshot': _is.MethodConnector(
          name: 'getRoomSnapshot',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _io7erjyw.RoomEndpoint).getRoomSnapshot(
                    session,
                    params['roomId'],
                  ),
        ),
        'updateRoomStatus': _is.MethodConnector(
          name: 'updateRoomStatus',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i0ct6a6d.RoomStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _io7erjyw.RoomEndpoint)
                  .updateRoomStatus(
                    session,
                    roomId: params['roomId'],
                    status: params['status'],
                  ),
        ),
        'updateRoomSettings': _is.MethodConnector(
          name: 'updateRoomSettings',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'capacity': _is.ParameterDescription(
              name: 'capacity',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'allowParticipantIdeas': _is.ParameterDescription(
              name: 'allowParticipantIdeas',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'allowParticipantComments': _is.ParameterDescription(
              name: 'allowParticipantComments',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'allowGuestJoin': _is.ParameterDescription(
              name: 'allowGuestJoin',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'expiresAt': _is.ParameterDescription(
              name: 'expiresAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _io7erjyw.RoomEndpoint)
                  .updateRoomSettings(
                    session,
                    roomId: params['roomId'],
                    capacity: params['capacity'],
                    allowParticipantIdeas: params['allowParticipantIdeas'],
                    allowParticipantComments:
                        params['allowParticipantComments'],
                    allowGuestJoin: params['allowGuestJoin'],
                    expiresAt: params['expiresAt'],
                  ),
        ),
        'watchRoom': _is.MethodStreamConnector(
          name: 'watchRoom',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['room'] as _io7erjyw.RoomEndpoint).watchRoom(
                session,
                params['roomId'],
              ),
        ),
      },
    );
    connectors['task'] = _is.EndpointConnector(
      name: 'task',
      endpoint: endpoints['task']!,
      methodConnectors: {
        'createTask': _is.MethodConnector(
          name: 'createTask',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'decisionId': _is.ParameterDescription(
              name: 'decisionId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'assigneeUserId': _is.ParameterDescription(
              name: 'assigneeUserId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'priority': _is.ParameterDescription(
              name: 'priority',
              type: _is.getType<_itq3nqzm.PriorityLevel>(),
              nullable: false,
            ),
            'deadline': _is.ParameterDescription(
              name: 'deadline',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['task'] as _idmllfay.TaskEndpoint).createTask(
                    session,
                    roomId: params['roomId'],
                    decisionId: params['decisionId'],
                    title: params['title'],
                    description: params['description'],
                    assigneeUserId: params['assigneeUserId'],
                    priority: params['priority'],
                    deadline: params['deadline'],
                  ),
        ),
        'listMyTasks': _is.MethodConnector(
          name: 'listMyTasks',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i0dc6p9b.TaskStatus?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['task'] as _idmllfay.TaskEndpoint).listMyTasks(
                    session,
                    status: params['status'],
                  ),
        ),
        'listRoomTasks': _is.MethodConnector(
          name: 'listRoomTasks',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['task'] as _idmllfay.TaskEndpoint).listRoomTasks(
                    session,
                    params['roomId'],
                  ),
        ),
        'listOrganizationTasks': _is.MethodConnector(
          name: 'listOrganizationTasks',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['task'] as _idmllfay.TaskEndpoint)
                  .listOrganizationTasks(
                    session,
                    params['organizationId'],
                  ),
        ),
        'updateTaskStatus': _is.MethodConnector(
          name: 'updateTaskStatus',
          params: {
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i0dc6p9b.TaskStatus>(),
              nullable: false,
            ),
            'progressPercent': _is.ParameterDescription(
              name: 'progressPercent',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['task'] as _idmllfay.TaskEndpoint)
                  .updateTaskStatus(
                    session,
                    taskId: params['taskId'],
                    status: params['status'],
                    progressPercent: params['progressPercent'],
                  ),
        ),
        'assignTask': _is.MethodConnector(
          name: 'assignTask',
          params: {
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'assigneeUserId': _is.ParameterDescription(
              name: 'assigneeUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['task'] as _idmllfay.TaskEndpoint).assignTask(
                    session,
                    taskId: params['taskId'],
                    assigneeUserId: params['assigneeUserId'],
                  ),
        ),
        'addTaskComment': _is.MethodConnector(
          name: 'addTaskComment',
          params: {
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'content': _is.ParameterDescription(
              name: 'content',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['task'] as _idmllfay.TaskEndpoint).addTaskComment(
                    session,
                    taskId: params['taskId'],
                    content: params['content'],
                  ),
        ),
        'listTaskComments': _is.MethodConnector(
          name: 'listTaskComments',
          params: {
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['task'] as _idmllfay.TaskEndpoint)
                  .listTaskComments(
                    session,
                    params['taskId'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
