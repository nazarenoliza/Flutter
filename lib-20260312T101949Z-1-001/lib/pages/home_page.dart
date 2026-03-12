import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Student–Teacher Evaluation System',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Jose Maria College Foundation, Inc.',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Row(
              children: const [
                _RoleChip(label: 'Students'),
                SizedBox(width: 8),
                _RoleChip(label: 'Teachers'),
                SizedBox(width: 8),
                _RoleChip(label: 'Administrators'),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'System Modules',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const _ModuleCard(
              title: 'Authentication Module',
              description:
                  'Login and logout features with role-based access control.',
              icon: Icons.lock_outline,
            ),
            const _ModuleCard(
              title: 'Evaluation Management Module',
              description:
                  'Creation of evaluation forms and submission of responses.',
              icon: Icons.assignment,
            ),
            const _ModuleCard(
              title: 'Computation & Reporting Module',
              description:
                  'Aggregates evaluation results and produces dashboards.',
              icon: Icons.bar_chart,
            ),
            const _ModuleCard(
              title: 'Notification Module',
              description:
                  'Handles email notifications and evaluation reminders.',
              icon: Icons.notifications_active,
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const _ModuleCard({
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 32, color: Theme.of(context).primaryColor),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleChip extends StatelessWidget {
  final String label;
  const _RoleChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      avatar: const Icon(Icons.person, size: 16),
    );
  }
}
