import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/meldora_providers.dart';
import '../screens/analytics/analytics_screen.dart';
import '../screens/auth/welcome_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/notifications/notifications_screen.dart';
import '../screens/organization/organization_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/rooms/create_room_screen.dart';
import '../screens/rooms/join_room_screen.dart';
import '../screens/rooms/room_workspace_screen.dart';
import '../screens/rooms/rooms_list_screen.dart';
import '../screens/tasks/tasks_screen.dart';
import '../widgets/app_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authNotifierProvider);

  return GoRouter(
    initialLocation: auth.isAuthenticated ? '/dashboard' : '/welcome',
    refreshListenable: auth,
    redirect: (context, state) {
      final loggedIn = auth.isAuthenticated;
      final onWelcome = state.matchedLocation == '/welcome';
      if (!loggedIn && !onWelcome) return '/welcome';
      if (loggedIn && onWelcome) return '/dashboard';
      return null;
    },
    routes: [
      GoRoute(
        path: '/welcome',
        builder: (_, _) => const WelcomeScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AppShell(
          location: state.matchedLocation,
          child: child,
        ),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (_, _) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/rooms',
            builder: (_, _) => const RoomsListScreen(),
          ),
          GoRoute(
            path: '/rooms/create',
            builder: (_, _) => const CreateRoomScreen(),
          ),
          GoRoute(
            path: '/rooms/join',
            builder: (_, _) => const JoinRoomScreen(),
          ),
          GoRoute(
            path: '/rooms/:roomId',
            builder: (context, state) {
              final id = int.tryParse(state.pathParameters['roomId'] ?? '') ?? 0;
              return RoomWorkspaceScreen(roomId: id);
            },
          ),
          GoRoute(
            path: '/tasks',
            builder: (_, _) => const TasksScreen(),
          ),
          GoRoute(
            path: '/organization',
            builder: (_, _) => const OrganizationScreen(),
          ),
          GoRoute(
            path: '/analytics',
            builder: (_, _) => const AnalyticsScreen(),
          ),
          GoRoute(
            path: '/notifications',
            builder: (_, _) => const NotificationsScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (_, _) => const ProfileScreen(),
          ),
        ],
      ),
    ],
  );
});
