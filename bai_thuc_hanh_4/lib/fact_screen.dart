import 'package:flutter/material.dart';

import 'api_service.dart';
import 'cat_card.dart';

class FactScreen extends StatefulWidget {
  const FactScreen({super.key});

  @override
  State<FactScreen> createState() => _FactScreenState();
}

class _FactScreenState extends State<FactScreen> {
  late Future<String?> futureFact;

  @override
  void initState() {
    super.initState();
    futureFact = getRandomFact();
  }

  void refresh() {
    setState(() {
      futureFact = getRandomFact();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CatCard(
          title: 'Cat Fact',
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 120),
              child: Center(
                child: FutureBuilder<String?>(
                  future: futureFact,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    }

                    if (snapshot.hasError) {
                      final error = snapshot.error;
                      return Text(
                        error is ApiException
                            ? error.message
                            : 'Không thể tải dữ liệu. Hãy thử lại.',
                        style: const TextStyle(color: Colors.red),
                      );
                    }

                    if (snapshot.hasData) {
                      return Text(
                        snapshot.data!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          height: 1.55,
                          color: Color(0xFF304944),
                        ),
                      );
                    }

                    return const Text('Không có dữ liệu');
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: refresh, child: const Text('Refresh')),
          ],
        ),
      ),
    );
  }
}
