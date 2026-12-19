import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'container_dimension_controller.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonPage(
      page: 1,
      children: [
        const CircleView(),
        const SizedBox(height: 20),
        ElevatedButton.icon(
          icon: const Icon(Icons.arrow_forward),
          label: const Text('Đến Page 2'),
          onPressed: () {
            Navigator.pushNamed(context, '/second');
          },
        ),
      ],
    );
  }
}

class LessonPage extends StatelessWidget {
  final int page;
  final List<Widget> children;

  const LessonPage({super.key, required this.page, required this.children});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Page $page')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(children: children),
          ),
        ),
      ),
    );
  }
}

class CircleView extends StatelessWidget {
  const CircleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ContainerDimensionController>(
      builder: (context, controller, child) {
        final r = controller.radius;
        return Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Container(
                width: r * 2,
                height: r * 2,
                decoration: const BoxDecoration(
                  color: Colors.teal,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Bán kính: ${r.toInt()} px',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ],
        );
      },
    );
  }
}
