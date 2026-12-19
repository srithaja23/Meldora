import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meldora_client/meldora_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';

/// Reactive bridge over Serverpod's `client.auth.authInfoListenable`.
class AuthStateNotifier extends ChangeNotifier {
  AuthStateNotifier() {
    _isAuthenticated = client.auth.isAuthenticated;
    client.auth.authInfoListenable.addListener(_onAuthChanged);
  }

  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  void _onAuthChanged() {
    final next = client.auth.isAuthenticated;
    if (next != _isAuthenticated) {
      _isAuthenticated = next;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await client.auth.signOutDevice();
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_onAuthChanged);
    super.dispose();
  }
}

final authNotifierProvider = Provider<AuthStateNotifier>((ref) {
  final notifier = AuthStateNotifier();
  ref.onDispose(notifier.dispose);
  return notifier;
});

/// Real-time dashboard summary fetched directly from Serverpod / PostgreSQL.
final dashboardProvider = FutureProvider.autoDispose<DashboardSummary>((ref) {
  return client.profile.getDashboardSummary();
});

/// User's organizations.
final organizationsProvider =
    FutureProvider.autoDispose<List<Organization>>((ref) {
  return client.organization.listMyOrganizations();
});

/// Overview for a single organization.
final organizationOverviewProvider = FutureProvider.autoDispose
    .family<OrganizationOverview, int>((ref, orgId) {
  return client.organization.getOrganizationOverview(orgId);
});

/// Rooms accessible to the signed-in user.
final roomsProvider = FutureProvider.autoDispose<List<Room>>((ref) {
  return client.room.listRooms();
});

/// Tasks assigned to or created by the signed-in user.
final myTasksProvider = FutureProvider.autoDispose<List<ActionTask>>((ref) {
  return client.task.listMyTasks();
});

/// Notifications for the signed-in user.
final notificationsProvider =
    FutureProvider.autoDispose<List<NotificationItem>>((ref) {
  return client.analytics.listNotifications(unreadOnly: false);
});

/// Analytics summary computed on the backend from PostgreSQL.
final analyticsProvider = FutureProvider.autoDispose<AnalyticsSummary>((ref) {
  return client.analytics.getAnalyticsSummary();
});

/// Audit logs across user's organizations.
final auditLogsProvider = FutureProvider.autoDispose<List<AuditLog>>((ref) {
  return client.analytics.listAuditLogs(limit: 40);
});

/// Room snapshot fetched from backend.
final roomSnapshotProvider =
    FutureProvider.autoDispose.family<RoomSnapshot, int>((ref, roomId) {
  return client.room.getRoomSnapshot(roomId);
});

/// Outcome summary for a room's Collective Action Engine.
final outcomeSummaryProvider =
    FutureProvider.autoDispose.family<OutcomeSummary, int>((ref, roomId) {
  return client.collaboration.getOutcomeSummary(roomId);
});

/// Live Serverpod WebSocket event stream for a shared collaboration room.
/// Automatically reconnects cleanly on transient drops and avoids fake polling.
final roomEventStreamProvider =
    StreamProvider.autoDispose.family<RoomEvent, int>((ref, roomId) {
  final controller = StreamController<RoomEvent>();
  StreamSubscription<RoomEvent>? sub;
  bool disposed = false;

  void connect() {
    if (disposed) return;
    sub?.cancel();
    sub = client.room.watchRoom(roomId).listen(
      (event) {
        if (!controller.isClosed) controller.add(event);
      },
      onError: (_) {
        if (!disposed) {
          Future<void>.delayed(const Duration(seconds: 3), connect);
        }
      },
      onDone: () {
        if (!disposed) {
          Future<void>.delayed(const Duration(seconds: 3), connect);
        }
      },
      cancelOnError: false,
    );
  }

  connect();
  ref.onDispose(() {
    disposed = true;
    sub?.cancel();
    controller.close();
  });

  return controller.stream;
});
