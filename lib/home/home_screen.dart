import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    var iconsTabs = [
      Icon(Icons.abc),
      Icon(Icons.directions_bike),
      Icon(Icons.directions_train),
    ];
    return DefaultTabController(
      length: iconsTabs.length,
      initialIndex: currentIndex,
      child: Scaffold(
        appBar: AppBar(
          title: Center(child: const Text("Home Screen")),
          bottom: TabBar(
            tabs: List.generate(
              iconsTabs.length,
              (index) => Tab(icon: iconsTabs[index]),
            ),
            onTap: (index) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
        ),
        body: switch (currentIndex) {
          0 => Container(color: Colors.red),
          1 => Container(color: Colors.blue),
          2 => Container(color: Colors.yellow),
          int() => throw UnimplementedError(),
        },
        // TabBarView(
        //   children: List.generate(
        //     iconsTabs.length,
        //     (index) => iconsTabs[index],
        //   ),
        // ),
      ),
    );
  }
}
