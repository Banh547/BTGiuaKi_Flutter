import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const String title = "Venice";
    const String subtitle = "Italy";

    return Scaffold(
      appBar: AppBar(title: const Text('HomePage'), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Ảnh lớn
            Image.network(
              "https://plus.unsplash.com/premium_photo-1661953180092-94e620a0d1ba?auto=format&fit=crop&q=80&w=870",
              width: double.infinity,
              height: 240,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 16),

            // Tên + rating
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  // Bên trái: Tên và phụ đề
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          subtitle,
                          style: TextStyle(fontSize: 18, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),

                  // Bên phải: Ngôi sao + số lượng
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.red),
                      SizedBox(width: 6),
                      Text(
                        '41',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Các nút hành động
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ActionButton(
                    icon: Icons.call,
                    label: "CALL",
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Gọi: +81 123-456-789')),
                    ),
                  ),
                  _ActionButton(
                    icon: Icons.near_me,
                    label: "ROUTE",
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Mở bản đồ...')),
                    ),
                  ),
                  _ActionButton(
                    icon: Icons.share,
                    label: "SHARE",
                    onTap: () => ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text('Chia sẻ...'))),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Mô tả
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Venice là một thành phố thuộc phía đông bắc nước Ý, đồng thời là thủ phủ của vùng Veneto. '
                'Nơi đây được xây dựng trên một nhóm gồm 118 hòn đảo, được chia tách bởi các kênh đào. '
                'Venice được mệnh danh là một "viên ngọc quý" của ngành du lịch thế giới '
                'và thường được miêu tả như một giấc mơ trên mặt nước.',
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16, height: 1.4),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).primaryColor; // SỬA LỖI Ở ĐÂY

    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 28, color: color),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
