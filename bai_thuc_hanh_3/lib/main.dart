import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'container_dimension_controller.dart';
import 'page1.dart';
import 'page2.dart';
import 'page3.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ContainerDimensionController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài thực hành 3',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xff08665e),
        scaffoldBackgroundColor: const Color(0xffedf5f2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xffedf5f2),
          foregroundColor: Color(0xff123d39),
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff08665e),
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const Page1(),
        '/second': (context) => const Page2(),
        '/third': (context) => const Page3(),
      },
    );
  }
}
