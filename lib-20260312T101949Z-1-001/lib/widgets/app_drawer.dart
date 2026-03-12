import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = ModalRoute.of(context)?.settings.name;

    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xFF1565C0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: const [
                Text(
                  'ST Evaluation System',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Jose Maria College Foundation, Inc.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          _DrawerItem(
            icon: Icons.dashboard,
            title: 'Dashboard',
            subtitle: 'System overview',
            routeName: '/',
            currentRoute: currentRoute,
          ),
          _DrawerItem(
            icon: Icons.lock_outline,
            title: 'Authentication Module',
            subtitle: 'Login / Logout, RBAC',
            routeName: '/auth',
            currentRoute: currentRoute,
          ),
          _DrawerItem(
            icon: Icons.assignment,
            title: 'Evaluation Management',
            subtitle: 'Create & submit evaluations',
            routeName: '/evaluation',
            currentRoute: currentRoute,
          ),
          _DrawerItem(
            icon: Icons.bar_chart,
            title: 'Computation & Reporting',
            subtitle: 'Scores & dashboards',
            routeName: '/reporting',
            currentRoute: currentRoute,
          ),
          _DrawerItem(
            icon: Icons.notifications_active,
            title: 'Notification Module',
            subtitle: 'Email notifications & reminders',
            routeName: '/notifications',
            currentRoute: currentRoute,
          ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Text(
              'Students • Teachers • Administrators',
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String routeName;
  final String? currentRoute;

  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.routeName,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    final bool selected = currentRoute == routeName;

    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 11),
      ),
      selected: selected,
      selectedTileColor: Colors.blue.withOpacity(0.08),
      onTap: () {
        if (!selected) {
          Navigator.pushReplacementNamed(context, routeName);
        } else {
          Navigator.pop(context);
        }
      },
    );
  }
}
