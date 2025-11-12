import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../screens/details.dart';
import 'package:intl/intl.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.dateTime.isBefore(now);
    final formattedDate = DateFormat('dd.MM.yyyy').format(exam.dateTime);
    final formattedTime = DateFormat('HH:mm').format(exam.dateTime);

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, DetailsPage.routeName, arguments: exam);
      },
      child: Card(
        color: isPast ? Colors.grey.shade200 : Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: isPast ? Colors.grey.shade400 : Colors.blue.shade200, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Left icon box
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isPast ? Colors.grey.shade300 : Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.school,
                  size: 30,
                  color: isPast ? Colors.grey.shade700 : Colors.blue.shade700,
                ),
              ),
              const SizedBox(width: 12),
              // Middle text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isPast ? Colors.grey.shade800 : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 16),
                        const SizedBox(width: 6),
                        Text('$formattedDate  •  $formattedTime'),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 16),
                        const SizedBox(width: 6),
                        Expanded(child: Text(exam.rooms.join(', '))),
                      ],
                    ),
                  ],
                ),
              ),
              // Right badge - small indicator
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isPast ? Icons.check_circle : Icons.schedule,
                    color: isPast ? Colors.green : Colors.orange,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
