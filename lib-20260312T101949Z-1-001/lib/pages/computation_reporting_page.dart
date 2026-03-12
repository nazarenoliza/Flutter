import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import '../data/evaluation_repository.dart';

class ComputationReportingPage extends StatefulWidget {
  const ComputationReportingPage({super.key});

  @override
  State<ComputationReportingPage> createState() =>
      _ComputationReportingPageState();
}

class _ComputationReportingPageState extends State<ComputationReportingPage> {
  @override
  Widget build(BuildContext context) {
    final repo = EvaluationRepository();
    final averages = repo.averageScorePerTeacher();
    final evaluations = repo.allEvaluations;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Computation & Reporting Module'),
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Computation & Reporting Module',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'This page summarizes submitted evaluations and computes the '
              'average rating per teacher.',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 16),

            // SUMMARY CARD
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Total Evaluations Submitted'),
                subtitle: Text('${evaluations.length} record(s)'),
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Average Scores per Teacher',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),

            Expanded(
              child: averages.isEmpty
                  ? const Center(
                      child: Text(
                        'No evaluations have been submitted yet.\n'
                        'Go to Evaluation Management and submit one.',
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView(
                      children: averages.entries.map((entry) {
                        final teacherName = entry.key;
                        final avg = entry.value;
                        final count =
                            repo.evaluationCountForTeacher(teacherName);

                        return Card(
                          elevation: 2,
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: const Icon(Icons.person),
                            title: Text(teacherName),
                            subtitle: Text(
                              'Average Score: ${avg.toStringAsFixed(2)} '
                              'from $count evaluation(s)',
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            ),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  setState(() {
                    // just rebuild to reflect latest repository data
                  });
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Refresh'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
