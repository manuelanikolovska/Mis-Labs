import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final Color backgroundColor;

  const ExamCard({Key? key, required this.exam, required this.backgroundColor}) : super(key: key);

  Color getTextColor() {
    final now = DateTime.now();
    if (exam.dateTime.isBefore(now)) {
      return Colors.white; // минат испит
    } else if (exam.dateTime.year == now.year &&
               exam.dateTime.month == now.month &&
               exam.dateTime.day == now.day) {
      return Colors.black87; // денес
    } else {
      return Colors.black87; // идни
    }
  }

  String getTimeRemaining() {
    final now = DateTime.now();
    if (exam.dateTime.isAfter(now)) {
      final diff = exam.dateTime.difference(now);
      final days = diff.inDays;
      final hours = diff.inHours % 24;
      return "$days дена, $hours часа";
    } else {
      return "Испитот е поминат";
    }
  }

  @override
  Widget build(BuildContext context) {
    final textColor = getTextColor();

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ExamDetailScreen(exam: exam),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black45,
              offset: Offset(2, 2),
              blurRadius: 6,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exam.name,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  "${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year} ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2,'0')}",
                  style: TextStyle(color: textColor),
                ),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.meeting_room, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  exam.rooms.join(", "),
                  style: TextStyle(color: textColor),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              getTimeRemaining(),
              style: TextStyle(color: textColor, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;
  const ExamDetailScreen({Key? key, required this.exam}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final remaining = exam.dateTime.isAfter(now)
        ? exam.dateTime.difference(now)
        : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Детали за испит"),
        backgroundColor: const Color(0xFF1D2A44),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Име на предмет: ${exam.name}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text("Датум и време: ${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year} ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2,'0')}"),
            const SizedBox(height: 8),
            Text("Простории: ${exam.rooms.join(", ")}"),
            const SizedBox(height: 8),
            if (remaining != null)
              Text("Преостанато време до испит: ${remaining.inDays} дена, ${remaining.inHours % 24} часа"),
            if (remaining == null)
              const Text("Испитот е поминат"),
          ],
        ),
      ),
    );
  }
}
