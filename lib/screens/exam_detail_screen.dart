import 'package:flutter/material.dart';
import '../models/exam.dart';
import 'package:intl/intl.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({Key? key, required this.exam}) : super(key: key);

  String getDateFormatted(DateTime date) {
    return DateFormat('dd.MM.yyyy').format(date);
  }

  String getTimeFormatted(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }

  String getTimeRemaining() {
    final now = DateTime.now();
    final difference = exam.dateTime.difference(now);
    final days = difference.inDays;
    final hours = difference.inHours % 24;
    if (difference.isNegative) return "Испитот е поминат";
    return "$days дена, $hours часа";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(exam.name),
        backgroundColor: const Color(0xFF1D2A44),
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        color: const Color(0xFF1D2A44),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Датум: ${getDateFormatted(exam.dateTime)}", style: const TextStyle(color: Colors.white, fontSize: 18)),
            const SizedBox(height: 8),
            Text("Време: ${getTimeFormatted(exam.dateTime)}", style: const TextStyle(color: Colors.white, fontSize: 18)),
            const SizedBox(height: 8),
            Text("Простории: ${exam.rooms.join(', ')}", style: const TextStyle(color: Colors.white, fontSize: 18)),
            const SizedBox(height: 16),
            Text("Време до испит: ${getTimeRemaining()}", style: const TextStyle(color: Colors.white70, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
