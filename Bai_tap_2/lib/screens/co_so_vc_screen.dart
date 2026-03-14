import 'package:flutter/material.dart';
import 'main_screen.dart';

class CoSoVCScreen extends StatelessWidget {
  const CoSoVCScreen({super.key});

  static const _items = [
    ['🏫', 'Giảng đường', '50+ phòng học hiện đại', '#e8f0fb'],
    ['🔬', 'Phòng thí nghiệm', '30+ lab chuyên ngành', '#e8f5e9'],
    ['📚', 'Thư viện', '100.000+ đầu sách', '#fff3e0'],
    ['💻', 'Phòng máy tính', '20 phòng, 800+ máy', '#fce4ec'],
    ['⚽', 'Sân thể thao', 'Bóng đá, bơi lội, gym', '#f3e5f5'],
    ['🏠', 'Ký túc xá', '2.000+ chỗ ở SV', '#e0f2f1'],
    ['🍽️', 'Căn tin', 'Phục vụ 3.000 SV/ngày', '#fff8e1'],
    ['🅿️', 'Bãi xe', 'Rộng rãi, an toàn 24/7', '#e8eaf6'],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          color: kBlue,
          child: const Text('Cơ sở vật chất',
              style: TextStyle(color: Colors.white, fontSize: 16,
                  fontWeight: FontWeight.w500)),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 10,
              mainAxisSpacing: 10, childAspectRatio: 1.1,
            ),
            itemCount: _items.length,
            itemBuilder: (_, i) {
              final item = _items[i];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFe0e6f0)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 52, height: 52,
                      decoration: BoxDecoration(
                        color: Color(int.parse('0xFF${item[3].substring(1)}')),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(child: Text(item[0],
                          style: const TextStyle(fontSize: 24))),
                    ),
                    const SizedBox(height: 8),
                    Text(item[1], style: const TextStyle(fontWeight: FontWeight.w500,
                        fontSize: 12, color: kBlue)),
                    const SizedBox(height: 2),
                    Text(item[2], style: const TextStyle(fontSize: 10,
                        color: Colors.grey)),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
