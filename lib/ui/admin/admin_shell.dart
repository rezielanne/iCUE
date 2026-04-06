import 'package:flutter/material.dart';
import 'package:icue_ph/theme/app_theme.dart';
import 'package:icue_ph/ui/admin/admin_dashboard_screen.dart';
import 'package:icue_ph/ui/admin/admin_create_announcement_screen.dart';

class AdminShell extends StatefulWidget {
  final VoidCallback onLogout;

  const AdminShell({super.key, required this.onLogout});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const AdminDashboardScreen(),
      const AdminCreateAnnouncementScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('iCUE PH Admin'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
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
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded),
            label: 'Overview',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline_rounded),
            selectedIcon: Icon(Icons.add_circle_rounded),
            label: 'New Post',
          ),
        ],
      ),
    );
  }
}


