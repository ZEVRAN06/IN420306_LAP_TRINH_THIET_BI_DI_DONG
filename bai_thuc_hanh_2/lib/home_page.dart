import 'package:flutter/material.dart';

import 'travel_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;

  String tuKhoa = '';
  final xe = ['Xe hơi', 'Tàu hỏa', 'Xe đạp'];

  Widget timKiem() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          decoration: const InputDecoration(
            labelText: 'Tìm phương tiện',
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: (value) =>
              setState(() => tuKhoa = value.trim().toLowerCase()),
        ),
        for (int i = 0; i < xe.length; i++)
          if (xe[i].toLowerCase().contains(tuKhoa))
            ListTile(
              title: Text(xe[i]),
              onTap: () {
                FocusScope.of(context).unfocus();
                DefaultTabController.of(context).animateTo(i);
                setState(() => index = 0);
              },
            ),
      ],
    );
  }

  Widget mucMenu(IconData icon, String ten) {
    return ListTile(
      leading: Icon(icon),
      title: Text(ten),
      onTap: () {
        Navigator.pop(context);
        if (ten == 'Chính') {
          setState(() => index = 0);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$ten hiện chưa có nội dung.')),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trương Thị Huỳnh Như')),

      body: IndexedStack(
        index: index,
        children: [
          const TravelPage(),
          timKiem(),
          const Center(
            child: Icon(Icons.camera_alt, size: 100, color: Colors.blue),
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text('Trương Thị Huỳnh Như'),
              accountEmail: Text('student@example.com'),
              currentAccountPicture: CircleAvatar(child: Icon(Icons.person)),
            ),
            mucMenu(Icons.mail, 'Hộp thư'),
            mucMenu(Icons.home, 'Chính'),
            mucMenu(Icons.people, 'Mạng xã hội'),
            mucMenu(Icons.local_offer, 'Khuyến mãi'),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Tìm kiếm'),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: 'Chụp ảnh',
          ),
        ],
      ),
    );
  }
}
