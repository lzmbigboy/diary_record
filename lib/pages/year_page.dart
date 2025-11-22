import 'package:flutter/material.dart';

class YearPage extends StatelessWidget {
  const YearPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("2025 年主题")),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,   // 3×4 的月格子
          childAspectRatio: 0.9,
        ),
        itemCount: 12,
        itemBuilder: (context, index) {
          int month = index + 1;
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, "/month",
                  arguments: DateTime(2025, month, 1));
            },
            child: Card(
              elevation: 2,
              child: Center(
                child: Text(
                  "$month 月",
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
