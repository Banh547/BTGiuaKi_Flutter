import 'dart:math';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // ===== 5 màu cố định =====
  final List<Color> fixedColors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.purple,
  ];

  final List<String> fixedColorNames = [
    "Màu đỏ",
    "Màu xanh lá",
    "Màu xanh dương",
    "Màu vàng",
    "Màu tím",
  ];

  // Màu hiện tại
  late Color currentColor;
  late String currentName;

  @override
  void initState() {
    super.initState();
    currentColor = Colors.white;
    currentName = "Màu trắng";
  }

  void changeColor() {
    final random = Random();
    int index = random.nextInt(fixedColors.length);

    setState(() {
      currentColor = fixedColors[index];
      currentName = fixedColorNames[index];
    });
  }

  void resetColor() {
    setState(() {
      currentColor = Colors.white;
      currentName = "Màu trắng";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.lightGreen,
        title: const Text("Ứng dụng đổi màu nền"),
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        color: currentColor,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ===== HIỂN THỊ TÊN MÀU =====
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  currentName,
                  style: const TextStyle(
                    fontSize: 26,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: changeColor,
                child: const Text("Đổi màu"),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: resetColor,
                child: const Text("Đặt lại"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
