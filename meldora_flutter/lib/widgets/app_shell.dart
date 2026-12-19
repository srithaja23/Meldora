// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/meldora_providers.dart';
import '../theme/meldora_theme.dart';
import '../widgets/meldora_logo.dart';

/// Responsive shell with NavigationRail on wide screens and NavigationBar on mobile.
class AppShell extends ConsumerWidget {
  const AppShell({
    super.key,
    required this.location,
    required this.child,
  });

  final String location;
  final Widget child;

  static const _items = <_NavItem>[
    _NavItem('/dashboard', 'Dashboard', Icons.space_dashboard_outlined, Icons.space_dashboard),
    _NavItem('/rooms', 'Rooms', Icons.groups_outlined, Icons.groups),
    _NavItem('/tasks', 'Tasks', Icons.task_alt_outlined, Icons.task_alt),
    _NavItem('/organization', 'Org', Icons.corporate_fare_outlined, Icons.corporate_fare),
    _NavItem('/analytics', 'Insights', Icons.insights_outlined, Icons.insights),
    _NavItem('/notifications', 'Alerts', Icons.notifications_outlined, Icons.notifications),
    _NavItem('/profile', 'Profile', Icons.person_outline, Icons.person),
  ];

  int _selectedIndex() {
    for (var i = 0; i < _items.length; i++) {
      if (location.startsWith(_items[i].path)) return i;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 900;
    final selected = _selectedIndex();
    final unread = ref.watch(dashboardProvider).asData?.value.unreadNotifications ?? 0;

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            Container(
              width: width >= 1200 ? 228 : 80,
              decoration: const BoxDecoration(
                color: MeldoraColors.navy,
              ),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: width >= 1200 ? 18 : 20,
                        vertical: 20,
                      ),
                      child: MeldoraLogo(
                        size: 34,
                        showWordmark: width >= 1200,
                        light: true,
                      ),
                    ),
                    const Divider(color: Color(0xFF1F2F56)),
                    const SizedBox(height: 10),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        itemCount: _items.length,
                        itemBuilder: (context, i) {
                          final item = _items[i];
                          final active = i == selected;
                          final isAlerts = item.path == '/notifications';
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Material(
                              color: active
                                  ? MeldoraColors.electricBlue.withValues(alpha: 0.22)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: () => context.go(item.path),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 12,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: width >= 1200
                                        ? MainAxisAlignment.start
                                        : MainAxisAlignment.center,
                                    children: [
                                      Badge(
                                        isLabelVisible: isAlerts && unread > 0,
                                        label: Text('$unread'),
                                        child: Icon(
                                          active ? item.activeIcon : item.icon,
                                          color: active
                                              ? MeldoraColors.cyan
                                              : Colors.white70,
                                          size: 21,
                                        ),
                                      ),
                                      if (width >= 1200) ...[
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            item.label,
                                            style: TextStyle(
                                              color: active
                                                  ? Colors.white
                                                  : Colors.white70,
                                              fontWeight: active
                                                  ? FontWeight.w700
                                                  : FontWeight.w500,
                                              fontSize: 13.5,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: width >= 1200
                          ? Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: MeldoraColors.navyLight,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.08),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.cloud_done_outlined,
                                    color: MeldoraColors.cyan,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 8),
                                  const Expanded(
                                    child: Text(
                                      'Serverpod API\nConnected',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 11,
                                        height: 1.3,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const Center(
                              child: Icon(
                                Icons.cloud_done_outlined,
                                color: MeldoraColors.cyan,
                                size: 18,
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(child: child),
          ],
        ),
      );
    }

    // Mobile bottom bar displays 5 primary destinations
    const mobileIndices = [0, 1, 2, 4, 6];
    final mobileSelected = mobileIndices.indexOf(selected);
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: mobileSelected >= 0 ? mobileSelected : 0,
        onDestinationSelected: (idx) => context.go(_items[mobileIndices[idx]].path),
        destinations: [
          for (final idx in mobileIndices)
            NavigationDestination(
              icon: Icon(_items[idx].icon),
              selectedIcon: Icon(_items[idx].activeIcon),
              label: _items[idx].label,
            ),
        ],
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.path, this.label, this.icon, this.activeIcon);
  final String path;
  final String label;
  final IconData icon;
  final IconData activeIcon;
}
