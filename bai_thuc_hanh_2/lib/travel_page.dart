import 'package:flutter/material.dart';

import 'form_page.dart';

class TravelPage extends StatelessWidget {
  const TravelPage({super.key});

  Widget phuongTien(IconData icon, Color mau, String moTa) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: FittedBox(child: Icon(icon, size: 140, color: mau)),
        ),
        Text(moTa, style: const TextStyle(fontSize: 18)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const TabBar(
          tabs: [
            Tab(icon: Icon(Icons.directions_car), text: 'Xe hơi'),
            Tab(icon: Icon(Icons.train), text: 'Tàu hỏa'),
            Tab(icon: Icon(Icons.directions_bike), text: 'Xe đạp'),
          ],
        ),
        Expanded(
          child: TabBarView(
            children: [
              phuongTien(
                Icons.directions_car,
                Colors.blue,
                'Linh hoạt trên từng cung đường',
              ),
              phuongTien(
                Icons.train,
                Colors.orange,
                'Ngắm cảnh qua ô cửa toa tàu',
              ),
              phuongTien(
                Icons.directions_bike,
                Colors.green,
                'Đạp xe thư giãn mỗi ngày',
              ),
            ],
          ),
        ),
        SafeArea(
          child: ElevatedButton.icon(
            icon: const Icon(Icons.person_add),
            label: const Text('Đăng ký thông tin'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FormPage()),
              );
            },
          ),
        ),
      ],
    );
  }
}
