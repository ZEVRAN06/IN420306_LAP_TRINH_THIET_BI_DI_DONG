import 'package:flutter/material.dart';

import 'page1.dart' show CircleView, LessonPage;

class Page3 extends StatelessWidget {
  const Page3({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonPage(
      page: 3,
      children: [
        const CircleView(),
        const SizedBox(height: 20),
        ElevatedButton.icon(
          icon: const Icon(Icons.home_outlined),
          label: const Text('Về Page 1'),
          onPressed: () {
            Navigator.pop(context, true);
          },
        ),
      ],
    );
  }
}
