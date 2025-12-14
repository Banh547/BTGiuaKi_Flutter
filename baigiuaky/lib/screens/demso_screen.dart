import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int counter = 0; // biến đếm số

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text('🍄', style: TextStyle(fontSize: 22)),
            SizedBox(width: 8),
            Text(
              'Ứng dụng Đếm số',
              style: TextStyle(color: Color.fromARGB(255, 252, 249, 242)),
            ),
          ],
        ),
        backgroundColor: const Color.fromARGB(255, 128, 66, 209),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$counter', // hiển thị số hiện tại
              style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      counter++; // tăng số
                    });
                  },
                  child: const Text('Tăng'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[700],
                  ),
                  onPressed: () {
                    setState(() {
                      counter = 0; // đặt lại
                    });
                  },
                  child: const Text(
                    'Đặt lại',
                    style: TextStyle(color: Color.fromARGB(255, 236, 232, 218)),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      counter--; // giảm số
                    });
                  },
                  child: const Text('Giảm'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
