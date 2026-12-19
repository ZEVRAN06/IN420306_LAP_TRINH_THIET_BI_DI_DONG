import 'package:material_ui/material_ui.dart';

class TravelPage extends StatelessWidget {
  const TravelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: const [
          TabBar(
            tabs: [
              Tab(icon: Icon(Icons.directions_car)),
              Tab(icon: Icon(Icons.train)),
              Tab(icon: Icon(Icons.directions_bike)),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                Center(
                  child: Icon(Icons.directions_car, size: 100),
                ),
                Center(
                  child: Icon(Icons.train, size: 100),
                ),
                Center(
                  child: Icon(Icons.directions_bike, size: 100),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}