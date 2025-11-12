import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Hardcoded листа на минимум 10 испити (named parameters used above)
  List<Exam> getExams() {
    final exams = <Exam>[
      Exam(subjectName: 'Дискретна математика', dateTime: DateTime(2025, 10, 20, 9, 0), rooms: ['Л2']),
      Exam(subjectName: 'Физика', dateTime: DateTime(2025, 10, 25, 12, 0), rooms: ['Л3']),
      Exam(subjectName: 'Структурно програмирање', dateTime: DateTime(2025, 11, 10, 10, 0), rooms: ['Л215', 'Л13']),
      Exam(subjectName: 'Електрични кола', dateTime: DateTime(2025, 11, 15, 9, 30), rooms: ['Л2']),
      Exam(subjectName: 'Бази на податоци', dateTime: DateTime(2025, 11, 20, 11, 0), rooms: ['Л138']),
      Exam(subjectName: 'Објектно-ориентирано програмирање', dateTime: DateTime(2025, 11, 22, 8, 0), rooms: ['Л12']),
      Exam(subjectName: 'Калкулус', dateTime: DateTime(2025, 12, 1, 10, 0), rooms: ['Л3']),
      Exam(subjectName: 'Оперативни системи', dateTime: DateTime(2025, 12, 5, 9, 0), rooms: ['Л12']),
      Exam(subjectName: 'Компјутерски мрежи и безбедност', dateTime: DateTime(2025, 12, 10, 10, 0), rooms: ['Л215']),
      Exam(subjectName: 'Алгоритми и податочни структури', dateTime: DateTime(2025, 12, 15, 13, 0), rooms: ['Л200АБ']),
      // add a couple more spanning before/after current date to show past/future
      Exam(subjectName: 'Софтверско инженерство', dateTime: DateTime(2025, 9, 30, 14, 0), rooms: ['Л200В']),
      Exam(subjectName: 'Мобилни информациски системи', dateTime: DateTime(2026, 1, 10, 10, 0), rooms: ['Л138']),
    ];

    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return exams;
  }

  @override
  Widget build(BuildContext context) {
    final exams = getExams();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 211227'),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          return ExamCard(exam: exams[index]);
        },
      ),
      bottomNavigationBar: Container(
        color: Colors.deepPurple,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: [
            const SizedBox(width: 12),
            const Icon(Icons.event_note, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Вкупно испити: ${exams.length}',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            // badge design
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${exams.where((e) => e.dateTime.isAfter(DateTime.now())).length} идни',
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(width: 12),
          ],
        ),
      ),
    );
  }
}
