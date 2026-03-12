import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import '../data/evaluation_repository.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = EvaluationRepository();
    final evaluationCount = repo.allEvaluations.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Module'),
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Notification Module',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'This module will handle email notifications and evaluation '
              'reminders using external APIs (Email API, Google Calendar API).',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Planned Features',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const _BulletRow(
                        text:
                            'Send email notifications to students when new evaluations are available.'),
                    const _BulletRow(
                        text:
                            'Send reminders before evaluation deadlines.'),
                    const _BulletRow(
                        text:
                            'Integrate with Google Calendar API for evaluation scheduling.'),
                    const SizedBox(height: 16),
                    Text(
                      'Today, there are currently $evaluationCount '
                      'evaluation record(s) in the system.\n'
                      'In a full implementation, this count could be used '
                      'to trigger notification jobs.',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            const Text(
              'Note: This is a placeholder implementation. No real emails '
              'are being sent in this version.',
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class _BulletRow extends StatelessWidget {
  final String text;
  const _BulletRow({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  '),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
