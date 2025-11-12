import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/detail_title.dart';
import '../widgets/detail_data.dart';

class DetailsPage extends StatelessWidget {
  static const routeName = '/details';

  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;

    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                ),
              ),
              const SizedBox(height: 6),
              DetailTitle(title: exam.subjectName),
              const SizedBox(height: 20),
              DetailData(exam: exam),
              const SizedBox(height: 30),
              // Additional note / rooms emphasized
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Проверете ги просториите и дојдете 15 минути порано.',
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
