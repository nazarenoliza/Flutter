import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import '../data/evaluation_repository.dart';
import '../models/evaluation.dart';

class EvaluationManagementPage extends StatefulWidget {
  const EvaluationManagementPage({super.key});

  @override
  State<EvaluationManagementPage> createState() =>
      _EvaluationManagementPageState();
}

class _EvaluationManagementPageState extends State<EvaluationManagementPage> {
  final _formKey = GlobalKey<FormState>();

  final List<String> _teachers = [
    'Prof. Santos',
    'Prof. Dela Cruz',
    'Prof. Ramirez',
  ];

  final List<String> _questions = const [
    'Explains the lesson clearly',
    'Uses appropriate teaching methods',
    'Encourages student participation',
    'Is fair in grading and assessment',
  ];

  String? _selectedTeacher;
  final Map<String, int> _scores = {};
  final TextEditingController _commentsController = TextEditingController();

  @override
  void dispose() {
    _commentsController.dispose();
    super.dispose();
  }

  void _submitEvaluation() {
    if (_selectedTeacher == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a teacher.')),
      );
      return;
    }

    // Check that all questions have a score
    if (_scores.length != _questions.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please rate all questions.')),
      );
      return;
    }

    final evaluation = Evaluation(
      teacherName: _selectedTeacher!,
      scores: Map<String, int>.from(_scores),
      comments: _commentsController.text.trim().isEmpty
          ? null
          : _commentsController.text.trim(),
    );

    EvaluationRepository().addEvaluation(evaluation);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Evaluation submitted successfully.'),
      ),
    );

    // Reset form
    setState(() {
      _selectedTeacher = null;
      _scores.clear();
      _commentsController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Evaluation Management Module'),
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Submit Teacher Evaluation',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'This page allows students to submit evaluations for their '
                'teachers based on the criteria defined by the institution.',
                style: TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 16),

              // TEACHER DROPDOWN
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Select Teacher',
                      border: OutlineInputBorder(),
                    ),
                    value: _selectedTeacher,
                    items: _teachers
                        .map((t) => DropdownMenuItem(
                              value: t,
                              child: Text(t),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedTeacher = value;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // RATING QUESTIONS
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
                        'Rate the following (1 = Poor, 5 = Excellent):',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ..._questions.map((question) {
                        final currentScore = _scores[question] ?? 0;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              question,
                              style: const TextStyle(fontSize: 13),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(5, (index) {
                                final value = index + 1;
                                final isSelected = value == currentScore;
                                return ChoiceChip(
                                  label: Text('$value'),
                                  selected: isSelected,
                                  onSelected: (_) {
                                    setState(() {
                                      _scores[question] = value;
                                    });
                                  },
                                );
                              }),
                            ),
                            const SizedBox(height: 8),
                          ],
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // COMMENTS
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextFormField(
                    controller: _commentsController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Additional Comments (optional)',
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton.icon(
                  onPressed: _submitEvaluation,
                  icon: const Icon(Icons.send),
                  label: const Text('Submit Evaluation'),
                ),
              ),

              const SizedBox(height: 8),
              const Text(
                'Note: Data is stored in memory only (no database yet). '
                'It resets when the app restarts.',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
