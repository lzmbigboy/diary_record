import 'package:flutter/material.dart';

class WeekPage extends StatelessWidget {
  const WeekPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("本周视图")),
      body: ListView.builder(
        itemCount: 7,
        itemBuilder: (context, i) {
          return ListTile(
            title: Text("第 ${i + 1} 天"),
            onTap: () {
              Navigator.pushNamed(context, "/day");
            },
          );
        },
      ),
    );
  }
}
