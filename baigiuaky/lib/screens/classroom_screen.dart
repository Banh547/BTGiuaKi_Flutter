import 'dart:math';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<String> classroomNames = const [
    "XML và ứng dụng - nhóm 1",
    "Lập trình ứng dụng cho các t... ",
    "Lập trình ứng dụng cho các t... ",
    "Lập trình ứng dụng cho các t... ",
    "Lập trình ứng dụng cho các t... ",
  ];

  final List<String> teacherNames = const [
    "2025-2026.1.TIN4583.001",
    "2025-2026.1.TIN4403.006",
    "2025-2026.1.TIN4403.005",
    "2025-2026.1.TIN4403.004",
    "2025-2026.1.TIN4403.003",
  ];

  final List<String> studentNames = const [
    "58 học viên",
    "55 học viên",
    "52 học viên",
    "50 học viên",
    "52 học viên",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Classroom'), centerTitle: true),
      body: myBody(),
    );
  }

  Widget myBody() {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 12),
      children: List.generate(
        classroomNames.length,
        (index) => itemClassroom(
          classroomNames[index],
          teacherNames[index],
          studentNames[index],
        ),
      ),
    );
  }

  Widget itemClassroom(
    String classroomName,
    String teacherName,
    String studentName,
  ) {
    final random = Random();
    final randomColor =
        Colors.primaries[random.nextInt(Colors.primaries.length)].shade200;

    return Container(
      margin: const EdgeInsets.only(top: 0, left: 20, right: 20, bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: randomColor,
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
      ),
      height: 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          leftChild(classroomName, teacherName, studentName),
          rightChild(),
        ],
      ),
    );
  }

  Widget rightChild() {
    return Align(
      alignment: Alignment.topRight,
      child: IconButton(
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        onPressed: () {
          debugPrint('More clicked');
        },
        icon: const Icon(Icons.more_horiz),
      ),
    );
  }

  Widget leftChild(String className, String teacherName, String studentName) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              className,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(teacherName),
          ],
        ),
        Text(studentName),
      ],
    );
  }
}
