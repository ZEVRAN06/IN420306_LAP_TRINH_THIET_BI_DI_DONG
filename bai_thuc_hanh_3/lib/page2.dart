import 'package:material_ui/material_ui.dart';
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

      context.read<ContainerDimensionController>()
          .updateRadius(value.toDouble());

      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page 2'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: radiusController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(
                labelText: 'Nhập bán kính',
                border: const OutlineInputBorder(),
                errorText: error,
              ),
            ),

            ElevatedButton(
              onPressed: capNhat,
              child: const Text('Cập nhật'),
            ),

            const SizedBox(height: 20),

            Consumer<ContainerDimensionController>(
              builder: (context, controller, child) {
                return Column(
                  children: [
                    Text('Bán kính: ${controller.radius}'),

                    const SizedBox(height: 10),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Container(
                        width: controller.radius * 2,
                        height: controller.radius * 2,
                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.push<bool>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Page3(),
                  ),
                );

                if (context.mounted && result == true) {
                  Navigator.pop(context);
                }
              },
              child: const Text('Đến Page 3'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }
}