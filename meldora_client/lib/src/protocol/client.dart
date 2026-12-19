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
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:meldora_client/src/protocol/action_task.dart' as _i5t17fj3;
import 'package:meldora_client/src/protocol/ai_summary_result.dart'
    as _ih40hu9m;
import 'package:meldora_client/src/protocol/analytics_summary.dart'
    as _intcalqd;
import 'package:meldora_client/src/protocol/audit_log.dart' as _impzkmdr;
import 'package:meldora_client/src/protocol/challenge.dart' as _ipgybsxs;
import 'package:meldora_client/src/protocol/collective_moment.dart'
    as _i3oen5b2;
import 'package:meldora_client/src/protocol/collective_moment_type.dart'
    as _i12ezimh;
import 'package:meldora_client/src/protocol/dashboard_summary.dart'
    as _ijx2k887;
import 'package:meldora_client/src/protocol/decision.dart' as _ijgy97ys;
import 'package:meldora_client/src/protocol/decision_status.dart' as _isq149us;
import 'package:meldora_client/src/protocol/department.dart' as _iekbhjsv;
import 'package:meldora_client/src/protocol/discussion_message.dart'
    as _ih0haori;
import 'package:meldora_client/src/protocol/enums.dart' as _iwpr4wct;
import 'package:meldora_client/src/protocol/greetings/greeting.dart'
    as _i543a5jj;
import 'package:meldora_client/src/protocol/idea.dart' as _iob7nqpq;
import 'package:meldora_client/src/protocol/meldora_profile.dart' as _imsfewkg;
import 'package:meldora_client/src/protocol/notification_item.dart'
    as _i21bnd5i;
import 'package:meldora_client/src/protocol/organization.dart' as _igo637x2;
import 'package:meldora_client/src/protocol/organization_invitation.dart'
    as _iq5fey5i;
import 'package:meldora_client/src/protocol/organization_member.dart'
    as _iyobvf4o;
import 'package:meldora_client/src/protocol/organization_overview.dart'
    as _igcrwwvg;
import 'package:meldora_client/src/protocol/outcome_summary.dart' as _ixxyhpi9;
import 'package:meldora_client/src/protocol/priority_level.dart' as _ieece2bo;
import 'package:meldora_client/src/protocol/room.dart' as _icgqvnke;
import 'package:meldora_client/src/protocol/room_category.dart' as _ik3njoa7;
import 'package:meldora_client/src/protocol/room_event.dart' as _ifiksra0;
import 'package:meldora_client/src/protocol/room_snapshot.dart' as _ie49x087;
import 'package:meldora_client/src/protocol/room_status.dart' as _izbux915;
import 'package:meldora_client/src/protocol/room_visibility.dart' as _i5skdl80;
import 'package:meldora_client/src/protocol/task_comment.dart' as _iv9x26wg;
import 'package:meldora_client/src/protocol/task_status.dart' as _ipurjfze;
import 'package:meldora_client/src/protocol/voting_option.dart' as _i1m07t4o;
import 'package:meldora_client/src/protocol/voting_session.dart' as _i7z6fhp4;
import 'package:meldora_client/src/protocol/voting_type.dart' as _i9jy1sse;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Database-backed analytics, notifications, audit logs, and optional AI insights.
/// {@category Endpoint}
class EndpointAnalytics extends _isc.EndpointRef {
  EndpointAnalytics(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'analytics';

  /// Returns live database-computed metrics for the user's organizations.
  _ida.Future<_intcalqd.AnalyticsSummary> getAnalyticsSummary({
    int? organizationId,
  }) => caller.callServerEndpoint<_intcalqd.AnalyticsSummary>(
    'analytics',
    'getAnalyticsSummary',
    {'organizationId': organizationId},
  );

  /// Lists notifications belonging to the signed-in user.
  _ida.Future<List<_i21bnd5i.NotificationItem>> listNotifications({
    required bool unreadOnly,
  }) => caller.callServerEndpoint<List<_i21bnd5i.NotificationItem>>(
    'analytics',
    'listNotifications',
    {'unreadOnly': unreadOnly},
  );

  /// Marks a single notification as read (ownership verified).
  _ida.Future<_i21bnd5i.NotificationItem> markNotificationRead(
    int notificationId,
  ) => caller.callServerEndpoint<_i21bnd5i.NotificationItem>(
    'analytics',
    'markNotificationRead',
    {'notificationId': notificationId},
  );

  /// Marks all notifications for the current user as read.
  _ida.Future<void> markAllNotificationsRead() =>
      caller.callServerEndpoint<void>(
        'analytics',
        'markAllNotificationsRead',
        {},
      );

  /// Lists audit logs scoped to authorized organizations or rooms.
  _ida.Future<List<_impzkmdr.AuditLog>> listAuditLogs({
    int? organizationId,
    int? roomId,
    required int limit,
  }) => caller.callServerEndpoint<List<_impzkmdr.AuditLog>>(
    'analytics',
    'listAuditLogs',
    {
      'organizationId': organizationId,
      'roomId': roomId,
      'limit': limit,
    },
  );

  /// Optional AI intelligence summary. Gracefully reports unavailable when no
  /// server-side AI credentials are configured.
  _ida.Future<_ih40hu9m.AiSummaryResult> summarizeRoomWithAi(int roomId) =>
      caller.callServerEndpoint<_ih40hu9m.AiSummaryResult>(
        'analytics',
        'summarizeRoomWithAi',
        {'roomId': roomId},
      );
}

/// Collective Action Engine: challenges, ideas, discussions, live voting,
/// decisions, outcome summaries, and synchronized collective moments.
/// {@category Endpoint}
class EndpointCollaboration extends _isc.EndpointRef {
  EndpointCollaboration(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'collaboration';

  /// Step 1: Introduce a business challenge in a room.
  _ida.Future<_ipgybsxs.Challenge> createChallenge({
    required int roomId,
    required String title,
    required String description,
    required _ieece2bo.PriorityLevel priority,
    DateTime? deadline,
  }) => caller.callServerEndpoint<_ipgybsxs.Challenge>(
    'collaboration',
    'createChallenge',
    {
      'roomId': roomId,
      'title': title,
      'description': description,
      'priority': priority,
      'deadline': deadline,
    },
  );

  /// Step 2: Submit a collective idea.
  _ida.Future<_iob7nqpq.Idea> submitIdea({
    required int roomId,
    int? challengeId,
    required String title,
    required String description,
  }) => caller.callServerEndpoint<_iob7nqpq.Idea>(
    'collaboration',
    'submitIdea',
    {
      'roomId': roomId,
      'challengeId': challengeId,
      'title': title,
      'description': description,
    },
  );

  /// Step 3a: Toggle endorsement/support for an idea (unique per user).
  _ida.Future<_iob7nqpq.Idea> toggleIdeaSupport(int ideaId) =>
      caller.callServerEndpoint<_iob7nqpq.Idea>(
        'collaboration',
        'toggleIdeaSupport',
        {'ideaId': ideaId},
      );

  /// Step 3b: Post a discussion message or host announcement.
  _ida.Future<_ih0haori.DiscussionMessage> postMessage({
    required int roomId,
    int? ideaId,
    required String content,
    required bool isAnnouncement,
  }) => caller.callServerEndpoint<_ih0haori.DiscussionMessage>(
    'collaboration',
    'postMessage',
    {
      'roomId': roomId,
      'ideaId': ideaId,
      'content': content,
      'isAnnouncement': isAnnouncement,
    },
  );

  /// Step 4a: Create a live voting session with options.
  _ida.Future<_i7z6fhp4.VotingSession> createVotingSession({
    required int roomId,
    int? challengeId,
    required String title,
    required String description,
    required _i9jy1sse.VotingType votingType,
    required bool isAnonymous,
    required List<String> optionLabels,
    List<int?>? optionIdeaIds,
    DateTime? deadline,
  }) => caller.callServerEndpoint<_i7z6fhp4.VotingSession>(
    'collaboration',
    'createVotingSession',
    {
      'roomId': roomId,
      'challengeId': challengeId,
      'title': title,
      'description': description,
      'votingType': votingType,
      'isAnonymous': isAnonymous,
      'optionLabels': optionLabels,
      'optionIdeaIds': optionIdeaIds,
      'deadline': deadline,
    },
  );

  /// Step 4b: Cast authoritative backend-validated votes.
  _ida.Future<List<_i1m07t4o.VotingOption>> castVote({
    required int votingSessionId,
    required List<int> optionIds,
  }) => caller.callServerEndpoint<List<_i1m07t4o.VotingOption>>(
    'collaboration',
    'castVote',
    {
      'votingSessionId': votingSessionId,
      'optionIds': optionIds,
    },
  );

  /// Step 4c: Close voting session (host/manager only).
  _ida.Future<_i7z6fhp4.VotingSession> closeVotingSession(
    int votingSessionId,
  ) => caller.callServerEndpoint<_i7z6fhp4.VotingSession>(
    'collaboration',
    'closeVotingSession',
    {'votingSessionId': votingSessionId},
  );

  /// Step 5: Record an authoritative decision (host/manager only).
  _ida.Future<_ijgy97ys.Decision> recordDecision({
    required int roomId,
    int? challengeId,
    int? votingSessionId,
    int? winningIdeaId,
    required String title,
    required String summary,
    required _isq149us.DecisionStatus status,
    String? rationale,
  }) => caller.callServerEndpoint<_ijgy97ys.Decision>(
    'collaboration',
    'recordDecision',
    {
      'roomId': roomId,
      'challengeId': challengeId,
      'votingSessionId': votingSessionId,
      'winningIdeaId': winningIdeaId,
      'title': title,
      'summary': summary,
      'status': status,
      'rationale': rationale,
    },
  );

  /// Step 8: Returns the DB-computed Decision-to-Action outcome summary.
  _ida.Future<_ixxyhpi9.OutcomeSummary> getOutcomeSummary(int roomId) =>
      caller.callServerEndpoint<_ixxyhpi9.OutcomeSummary>(
        'collaboration',
        'getOutcomeSummary',
        {'roomId': roomId},
      );

  /// Triggers a synchronized Collective Moment across all connected room clients.
  _ida.Future<_i3oen5b2.CollectiveMoment> triggerCollectiveMoment({
    required int roomId,
    required _i12ezimh.CollectiveMomentType type,
    required String title,
    required String message,
    required int durationSeconds,
  }) => caller.callServerEndpoint<_i3oen5b2.CollectiveMoment>(
    'collaboration',
    'triggerCollectiveMoment',
    {
      'roomId': roomId,
      'type': type,
      'title': title,
      'message': message,
      'durationSeconds': durationSeconds,
    },
  );

  /// Clears the currently active Collective Moment from a room.
  _ida.Future<void> clearCollectiveMoment(int roomId) =>
      caller.callServerEndpoint<void>(
        'collaboration',
        'clearCollectiveMoment',
        {'roomId': roomId},
      );
}

/// Multi-tenant organization, department, membership, and invitation management.
/// {@category Endpoint}
class EndpointOrganization extends _isc.EndpointRef {
  EndpointOrganization(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'organization';

  /// Creates a new organization and makes the creator its administrator.
  _ida.Future<_igo637x2.Organization> createOrganization({
    required String name,
    String? description,
    String? industry,
  }) => caller.callServerEndpoint<_igo637x2.Organization>(
    'organization',
    'createOrganization',
    {
      'name': name,
      'description': description,
      'industry': industry,
    },
  );

  /// Lists all organizations the signed-in user belongs to.
  _ida.Future<List<_igo637x2.Organization>> listMyOrganizations() =>
      caller.callServerEndpoint<List<_igo637x2.Organization>>(
        'organization',
        'listMyOrganizations',
        {},
      );

  /// Returns full organization details (enforces organization membership).
  _ida.Future<_igcrwwvg.OrganizationOverview> getOrganizationOverview(
    int organizationId,
  ) => caller.callServerEndpoint<_igcrwwvg.OrganizationOverview>(
    'organization',
    'getOrganizationOverview',
    {'organizationId': organizationId},
  );

  /// Creates a department (Administrator or Manager only).
  _ida.Future<_iekbhjsv.Department> createDepartment({
    required int organizationId,
    required String name,
    String? description,
  }) => caller.callServerEndpoint<_iekbhjsv.Department>(
    'organization',
    'createDepartment',
    {
      'organizationId': organizationId,
      'name': name,
      'description': description,
    },
  );

  /// Creates an invitation with a unique secure invite code.
  _ida.Future<_iq5fey5i.OrganizationInvitation> createInvitation({
    required int organizationId,
    int? departmentId,
    required String email,
    required _iwpr4wct.OrgRole role,
  }) => caller.callServerEndpoint<_iq5fey5i.OrganizationInvitation>(
    'organization',
    'createInvitation',
    {
      'organizationId': organizationId,
      'departmentId': departmentId,
      'email': email,
      'role': role,
    },
  );

  /// Accepts an organization invitation using its invite code.
  _ida.Future<_iyobvf4o.OrganizationMember> acceptInvitation(
    String inviteCode,
  ) => caller.callServerEndpoint<_iyobvf4o.OrganizationMember>(
    'organization',
    'acceptInvitation',
    {'inviteCode': inviteCode},
  );

  /// Updates a member's organization role (Administrator only).
  _ida.Future<_iyobvf4o.OrganizationMember> updateMemberRole({
    required int organizationId,
    required _isc.UuidValue memberUserId,
    required _iwpr4wct.OrgRole role,
  }) => caller.callServerEndpoint<_iyobvf4o.OrganizationMember>(
    'organization',
    'updateMemberRole',
    {
      'organizationId': organizationId,
      'memberUserId': memberUserId,
      'role': role,
    },
  );
}

/// Manages the authenticated user's profile and main dashboard summary.
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  /// Returns (or provisions on first login) the signed-in user's profile.
  _ida.Future<_imsfewkg.MeldoraProfile> getMyProfile() =>
      caller.callServerEndpoint<_imsfewkg.MeldoraProfile>(
        'profile',
        'getMyProfile',
        {},
      );

  /// Updates mutable profile details for the signed-in user.
  _ida.Future<_imsfewkg.MeldoraProfile> updateProfile({
    String? displayName,
    String? designation,
    String? avatarUrl,
    int? activeOrganizationId,
    int? departmentId,
  }) => caller.callServerEndpoint<_imsfewkg.MeldoraProfile>(
    'profile',
    'updateProfile',
    {
      'displayName': displayName,
      'designation': designation,
      'avatarUrl': avatarUrl,
      'activeOrganizationId': activeOrganizationId,
      'departmentId': departmentId,
    },
  );

  /// Returns real database-backed data for the MELDORA home dashboard.
  _ida.Future<_ijx2k887.DashboardSummary> getDashboardSummary() =>
      caller.callServerEndpoint<_ijx2k887.DashboardSummary>(
        'profile',
        'getDashboardSummary',
        {},
      );
}

/// Shared collaboration room lifecycle, join validation, and real-time streaming.
/// {@category Endpoint}
class EndpointRoom extends _isc.EndpointRef {
  EndpointRoom(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'room';

  /// Creates a new collaboration room with a cryptographically unique join code.
  _ida.Future<_icgqvnke.Room> createRoom({
    required int organizationId,
    int? departmentId,
    required String name,
    required String description,
    required _ik3njoa7.RoomCategory category,
    required int capacity,
    required _i5skdl80.RoomVisibility visibility,
    required bool allowGuestJoin,
    required bool allowParticipantIdeas,
    required bool allowParticipantComments,
    DateTime? expiresAt,
  }) => caller.callServerEndpoint<_icgqvnke.Room>(
    'room',
    'createRoom',
    {
      'organizationId': organizationId,
      'departmentId': departmentId,
      'name': name,
      'description': description,
      'category': category,
      'capacity': capacity,
      'visibility': visibility,
      'allowGuestJoin': allowGuestJoin,
      'allowParticipantIdeas': allowParticipantIdeas,
      'allowParticipantComments': allowParticipantComments,
      'expiresAt': expiresAt,
    },
  );

  /// Lists rooms accessible to the signed-in user.
  _ida.Future<List<_icgqvnke.Room>> listRooms({
    int? organizationId,
    _izbux915.RoomStatus? status,
  }) => caller.callServerEndpoint<List<_icgqvnke.Room>>(
    'room',
    'listRooms',
    {
      'organizationId': organizationId,
      'status': status,
    },
  );

  /// Joins an existing room by its unique code (validating expiry, capacity,
  /// visibility, and duplicate membership).
  _ida.Future<_ie49x087.RoomSnapshot> joinRoom(String roomCode) =>
      caller.callServerEndpoint<_ie49x087.RoomSnapshot>(
        'room',
        'joinRoom',
        {'roomCode': roomCode},
      );

  /// Marks the caller as offline / left in the room.
  _ida.Future<void> leaveRoom(int roomId) => caller.callServerEndpoint<void>(
    'room',
    'leaveRoom',
    {'roomId': roomId},
  );

  /// Returns the complete authoritative state of a room.
  _ida.Future<_ie49x087.RoomSnapshot> getRoomSnapshot(int roomId) =>
      caller.callServerEndpoint<_ie49x087.RoomSnapshot>(
        'room',
        'getRoomSnapshot',
        {'roomId': roomId},
      );

  /// Updates room status (host or manager only).
  _ida.Future<_icgqvnke.Room> updateRoomStatus({
    required int roomId,
    required _izbux915.RoomStatus status,
  }) => caller.callServerEndpoint<_icgqvnke.Room>(
    'room',
    'updateRoomStatus',
    {
      'roomId': roomId,
      'status': status,
    },
  );

  /// Updates room settings (host or manager only).
  _ida.Future<_icgqvnke.Room> updateRoomSettings({
    required int roomId,
    int? capacity,
    bool? allowParticipantIdeas,
    bool? allowParticipantComments,
    bool? allowGuestJoin,
    DateTime? expiresAt,
  }) => caller.callServerEndpoint<_icgqvnke.Room>(
    'room',
    'updateRoomSettings',
    {
      'roomId': roomId,
      'capacity': capacity,
      'allowParticipantIdeas': allowParticipantIdeas,
      'allowParticipantComments': allowParticipantComments,
      'allowGuestJoin': allowGuestJoin,
      'expiresAt': expiresAt,
    },
  );

  /// Real-time WebSocket stream of authoritative events inside [roomId].
  _ida.Stream<_ifiksra0.RoomEvent> watchRoom(int roomId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ifiksra0.RoomEvent>,
        _ifiksra0.RoomEvent
      >(
        'room',
        'watchRoom',
        {'roomId': roomId},
        {},
      );
}

/// Task generation, assignment, execution progress, and task comments.
/// {@category Endpoint}
class EndpointTask extends _isc.EndpointRef {
  EndpointTask(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'task';

  /// Creates an actionable task (optionally linked to an approved decision).
  _ida.Future<_i5t17fj3.ActionTask> createTask({
    required int roomId,
    int? decisionId,
    required String title,
    required String description,
    _isc.UuidValue? assigneeUserId,
    required _ieece2bo.PriorityLevel priority,
    DateTime? deadline,
  }) => caller.callServerEndpoint<_i5t17fj3.ActionTask>(
    'task',
    'createTask',
    {
      'roomId': roomId,
      'decisionId': decisionId,
      'title': title,
      'description': description,
      'assigneeUserId': assigneeUserId,
      'priority': priority,
      'deadline': deadline,
    },
  );

  /// Lists tasks assigned to or created by the signed-in user.
  _ida.Future<List<_i5t17fj3.ActionTask>> listMyTasks({
    _ipurjfze.TaskStatus? status,
  }) => caller.callServerEndpoint<List<_i5t17fj3.ActionTask>>(
    'task',
    'listMyTasks',
    {'status': status},
  );

  /// Lists all tasks within a room (requires room membership).
  _ida.Future<List<_i5t17fj3.ActionTask>> listRoomTasks(int roomId) =>
      caller.callServerEndpoint<List<_i5t17fj3.ActionTask>>(
        'task',
        'listRoomTasks',
        {'roomId': roomId},
      );

  /// Lists all tasks within an organization (requires org membership).
  _ida.Future<List<_i5t17fj3.ActionTask>> listOrganizationTasks(
    int organizationId,
  ) => caller.callServerEndpoint<List<_i5t17fj3.ActionTask>>(
    'task',
    'listOrganizationTasks',
    {'organizationId': organizationId},
  );

  /// Updates task status and execution progress.
  _ida.Future<_i5t17fj3.ActionTask> updateTaskStatus({
    required int taskId,
    required _ipurjfze.TaskStatus status,
    int? progressPercent,
  }) => caller.callServerEndpoint<_i5t17fj3.ActionTask>(
    'task',
    'updateTaskStatus',
    {
      'taskId': taskId,
      'status': status,
      'progressPercent': progressPercent,
    },
  );

  /// Assigns or reassigns a task to a participant.
  _ida.Future<_i5t17fj3.ActionTask> assignTask({
    required int taskId,
    required _isc.UuidValue assigneeUserId,
  }) => caller.callServerEndpoint<_i5t17fj3.ActionTask>(
    'task',
    'assignTask',
    {
      'taskId': taskId,
      'assigneeUserId': assigneeUserId,
    },
  );

  /// Adds a comment to a task.
  _ida.Future<_iv9x26wg.TaskComment> addTaskComment({
    required int taskId,
    required String content,
  }) => caller.callServerEndpoint<_iv9x26wg.TaskComment>(
    'task',
    'addTaskComment',
    {
      'taskId': taskId,
      'content': content,
    },
  );

  /// Lists comments on a task.
  _ida.Future<List<_iv9x26wg.TaskComment>> listTaskComments(int taskId) =>
      caller.callServerEndpoint<List<_iv9x26wg.TaskComment>>(
        'task',
        'listTaskComments',
        {'taskId': taskId},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i543a5jj.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i543a5jj.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAnalytics analytics = EndpointAnalytics(this);

  late final EndpointCollaboration collaboration = EndpointCollaboration(this);

  late final EndpointOrganization organization = EndpointOrganization(this);

  late final EndpointProfile profile = EndpointProfile(this);

  late final EndpointRoom room = EndpointRoom(this);

  late final EndpointTask task = EndpointTask(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'analytics': analytics,
    'collaboration': collaboration,
    'organization': organization,
    'profile': profile,
    'room': room,
    'task': task,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
