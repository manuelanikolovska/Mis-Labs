import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  ExamListScreen({Key? key}) : super(key: key);

  final List<Exam> exams = [
    Exam(name: "Мобилни информациски системи", dateTime: DateTime(2025, 11, 15, 9, 0), rooms: ["215"]),
    Exam(name: "Структурно програмирање", dateTime: DateTime(2025, 11, 16, 10, 30), rooms: ["13"]),
    Exam(name: "Дискретна математика", dateTime: DateTime(2023, 5, 10, 13, 0), rooms: ["12"]), // минат
    Exam(name: "База на податоци", dateTime: DateTime(2025, 11, 18, 11, 0), rooms: ["139"]),
    Exam(name: "Веб програмирање", dateTime: DateTime(2025, 11, 19, 14, 30), rooms: ["215"]),
    Exam(name: "Маркетинг", dateTime: DateTime(2025, 11, 20, 9, 30), rooms: ["200аб"]),
    Exam(name: "База на податоци", dateTime: DateTime(2025, 11, 21, 12, 0), rooms: ["200в"]),
    Exam(name: "Компјутерски мрежи и безбедност", dateTime: DateTime(2025, 11, 22, 10, 0), rooms: ["2"]),
    Exam(name: "Бизнис статистика", dateTime: DateTime(2025, 11, 23, 15, 0), rooms: ["3"]),
    Exam(name: "Оперативни системи", dateTime: DateTime(2025, 11, 24, 16, 0), rooms: ["12"]),
  ]..sort((a, b) => a.dateTime.compareTo(b.dateTime));

  Color getCardColor(Exam exam) {
    final now = DateTime.now();
    if (exam.dateTime.isBefore(now)) {
      return const Color(0xFF9B1B30); // минат - Rich Burgundy
    } else if (exam.dateTime.year == now.year &&
               exam.dateTime.month == now.month &&
               exam.dateTime.day == now.day) {
      return const Color(0xFFFFC107); // денес - златна
    } else {
      return const Color(0xFF4DB6AC); // идни - Soft Teal
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Распоред за испити - 223279",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            shadows: [
              Shadow(offset: Offset(1,1), blurRadius: 2, color: Colors.black45)
            ],
          ),
        ),
        backgroundColor: const Color(0xFF1D2A44),
        centerTitle: true,
        elevation: 4,
      ),
      body: Container(
        color: const Color(0xFF1D2A44),
        child: ListView.builder(
          itemCount: exams.length,
          itemBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              child: ExamCard(
                exam: exams[index],
                backgroundColor: getCardColor(exams[index]),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        color: const Color(0xFF1D2A44),
        child: Text(
          "Вкупно испити: ${exams.length}",
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
