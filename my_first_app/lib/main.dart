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
                      child: Image.asset(
                        'assets/images/avt.jpg',
                        width: 130,
                        height: 130,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 20),

                    const Text(
                      'TRƯƠNG THỊ HUỲNH NHƯ',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Sinh viên Đại Học Đồng Tháp',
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
                        Text('MSSV: 0024416008'),
                      ],
                    ),

                    const SizedBox(height: 15),

                    const Row(
                      children: [
                        Icon(Icons.school, color: Colors.blue),
                        SizedBox(width: 12),
                        Text('Lớp: ĐHCNTT24A-IT'),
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