import 'package:flutter/material.dart';
import 'package:icue_ph/theme/app_theme.dart';
import 'package:icue_ph/ui/user/user_home_screen.dart';
import 'package:icue_ph/ui/user/user_alerts_screen.dart';
import 'package:icue_ph/ui/user/user_settings_screen.dart';
import 'package:icue_ph/models/announcement.dart';
import 'package:icue_ph/services/dummy_data_service.dart';

class UserShell extends StatefulWidget {
  final VoidCallback onLogout;

  const UserShell({super.key, required this.onLogout});

  @override
  State<UserShell> createState() => _UserShellState();
}

class _UserShellState extends State<UserShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final alertsCount = DummyDataService.getAnnouncements()
        .where((a) =>
            a.isVerifiedSource &&
            (a.type == AnnouncementType.weather ||
                a.type == AnnouncementType.disaster))
        .length;

    final pages = [
      const UserHomeScreen(),
      const UserAlertsScreen(),
      const UserSettingsScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Image.asset(
              'assets/images/icue_logo.png',
              height: 65,
            ),
            const SizedBox(width: 8),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded,
                color: AppTheme.primaryGreen),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: Colors.grey),
            onPressed: widget.onLogout,
            tooltip: 'Switch role',
          ),
        ],
      ),
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        indicatorColor: AppTheme.primaryGreen.withOpacity(0.12),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: _AlertsIcon(
              count: alertsCount,
              selected: false,
            ),
            selectedIcon: _AlertsIcon(
              count: alertsCount,
              selected: true,
            ),
            label: 'Alerts',
          ),
          const NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class _AlertsIcon extends StatelessWidget {
  final int count;
  final bool selected;

  const _AlertsIcon({
    required this.count,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final displayCount = count > 99 ? '99+' : '$count';

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(
          selected ? Icons.notifications_rounded : Icons.notifications_outlined,
        ),
        if (count > 0)
          Positioned(
            right: -4,
            top: -4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              constraints: const BoxConstraints(
                minWidth: 16,
                minHeight: 16,
              ),
              child: Center(
                child: Text(
                  displayCount,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
