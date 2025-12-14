import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  static const List<Map<String, Object>> hotels = [
    {
      'name': 'aNhill Boutique',
      'rating': 9.5,
      'reviews': 95,
      'description': 'Huế - Cách bạn 0,6km • 1 suite riêng tư • 1 giường',
      'price': 109,
      'reviewText': 'Xuất sắc',
      'image':
          'https://ik.imagekit.io/tvlk/blog/2025/07/villa-la-gi-2.png?tr=q-70,c-at_max,w-500,h-300,dpr-2',
    },
    {
      'name': 'An Nam Hue Boutique',
      'rating': 9.2,
      'reviews': 34,
      'description':
          'Tuyệt hảo • Cư Chinh - Cách bạn 0.9km • 1 phòng khách sạn- 1 giường',
      'price': 120,
      'reviewText': 'Tuyệt hảo',
      'image':
          'https://ik.imagekit.io/tvlk/blog/2025/07/villa-la-gi-18.png?tr=q-70,c-at_max,w-500,h-300,dpr-2',
    },
    {
      'name': 'Huế Jade Hill Villa',
      'rating': 8.0,
      'reviews': 1,
      'description':
          'Cư Chinh- Cách bạn 1.3km • 1 biệt thự nguyên căn (1000 m²) •4 giường- 3 phòng ngủ-1 phòng khách-3 phòng tắm',
      'price': 285,
      'reviewText': 'Rất tốt',
      'image':
          'https://ik.imagekit.io/tvlk/blog/2025/07/villa-la-gi-13.png?tr=q-70,c-at_max,w-500,h-300,dpr-2',
    },
    {
      'name': 'Êm Villa',
      'rating': 9.1,
      'reviews': 22,
      'description': 'Gần trung tâm • View vườn • Bữa sáng miễn phí',
      'price': 98,
      'reviewText': 'Xuất sắc',
      'image':
          'https://ik.imagekit.io/tvlk/blog/2025/07/villa-la-gi-8.png?tr=q-70,c-at_max,w-500,h-300,dpr-2',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); // quay lại MenuScreen
          },
        ),
        title: Padding(
          padding: const EdgeInsets.only(top: 20), // đẩy xuống 20px
          child: Row(
            children: const [
              Expanded(
                child: Text(
                  'Xung quanh vị trí hiện tại',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                Icons.calendar_today_outlined,
                size: 18,
                color: Colors.orange,
              ),
              SizedBox(width: 6),
              Text(
                '23 tháng 10 - 24 tháng 10',
                style: TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          // Thanh sắp xếp / lọc / bản đồ
          Container(
            color: const Color(0xfff5f5f5),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.sort, color: Colors.blue),
                  label: const Text(
                    "Sắp xếp",
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.filter_alt_outlined,
                    color: Colors.blue,
                  ),
                  label: const Text(
                    "Lọc",
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.map_outlined, color: Colors.blue),
                  label: const Text(
                    "Bản đồ",
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ],
            ),
          ),
          // Danh sách khách sạn
          Expanded(
            child: ListView.builder(
              itemCount: hotels.length,
              itemBuilder: (context, index) {
                final hotel = hotels[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.horizontal(
                          left: Radius.circular(12),
                        ),
                        child: Image.network(
                          hotel['image'] as String,
                          height: 120,
                          width: 140,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  'Bao bữa sáng',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                hotel['name'] as String,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 6),
                              // Hàng ngôi sao + rating
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Chỉ hiển thị sao cho khách sạn 1 và 4
                                  if (index == 0 || index == 3)
                                    Row(
                                      children: List.generate(
                                        5,
                                        (i) => const Icon(
                                          Icons.star,
                                          color: Colors.orange,
                                          size: 14,
                                        ),
                                      ),
                                    ),
                                  if (index == 0 || index == 3)
                                    const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.blue,
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                        child: Text(
                                          (hotel['rating'] as Object)
                                              .toString(),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        "${hotel['reviewText']} · ${hotel['reviews']} đánh giá",
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                hotel['description'] as String,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "US\$${hotel['price']}",
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
