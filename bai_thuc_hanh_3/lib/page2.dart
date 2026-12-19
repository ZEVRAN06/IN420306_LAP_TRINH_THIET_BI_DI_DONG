import 'page1.dart' show CircleView, LessonPage;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'container_dimension_controller.dart';
import 'page3.dart';

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  final radiusController = TextEditingController();
  String? error;

  void capNhat() {
    int? value = int.tryParse(radiusController.text);

    if (value == null || value < 10 || value > 200) {
      setState(() {
        error = 'Bán kính phải từ 10 đến 200';
      });
    } else {
      setState(() {
        error = null;
      });

      context.read<ContainerDimensionController>().updateRadius(
        value.toDouble(),
      );

      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return LessonPage(
      page: 2,
      children: [
        TextField(
          controller: radiusController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onSubmitted: (_) => capNhat(),
          decoration: InputDecoration(
            labelText: 'Bán kính (10–200)',
            prefixIcon: const Icon(Icons.straighten),
            suffixText: 'px',
            errorStyle: const TextStyle(color: Colors.red),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            errorText: error,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(onPressed: capNhat, child: const Text('Cập nhật')),
        const SizedBox(height: 18),
        const CircleView(),
        const SizedBox(height: 12),
        Center(
          child: TextButton.icon(
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Đến Page 3'),
            onPressed: () async {
              final result = await Navigator.push<bool>(
                context,
                MaterialPageRoute(builder: (context) => const Page3()),
              );
              if (context.mounted && result == true) {
                Navigator.pop(context);
              }
            },
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }
}
