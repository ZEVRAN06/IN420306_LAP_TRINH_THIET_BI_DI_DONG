import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blue.shade50,

        appBar: AppBar(
          title: const Text('Hồ sơ cá nhân'),
          centerTitle: true,
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
        ),

        body: Center(
          child: SingleChildScrollView(
            child: Container(
              width: 320,
              margin: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 15,
                    offset: Offset(0, 5),
                  ),
                ],
              ),

              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipOval(
                      child: Image.network(
                        'https://i.pravatar.cc/150?img=12',
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Nguyễn Văn A',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Sinh viên Công nghệ thông tin',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(height: 15),
                    const Divider(),
                    const SizedBox(height: 15),

                    const Row(
                      children: [
                        Icon(Icons.badge, color: Colors.blue),
                        SizedBox(width: 12),
                        Text('MSSV: 123456789'),
                      ],
                    ),

                    const SizedBox(height: 15),

                    const Row(
                      children: [
                        Icon(Icons.school, color: Colors.blue),
                        SizedBox(width: 12),
                        Text('Lớp: CNTT'),
                      ],
                    ),

                    const SizedBox(height: 15),

                    const Row(
                      children: [
                        Icon(Icons.email, color: Colors.blue),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text('student@gmail.com'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    const Row(
                      children: [
                        Icon(Icons.location_on,
                            color: Colors.blue),
                        SizedBox(width: 12),
                        Text('Đồng Tháp, Việt Nam'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}