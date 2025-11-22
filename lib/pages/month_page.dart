import 'package:flutter/material.dart';

class MonthPage extends StatelessWidget {
  const MonthPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DateTime month = ModalRoute.of(context)!.settings.arguments as DateTime;

    return Scaffold(
      appBar: AppBar(title: Text("${month.year} 年 ${month.month} 月")),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7, // 7天视图
        ),
        itemCount: DateTime(month.year, month.month + 1, 0).day,
        itemBuilder: (context, index) {
          int day = index + 1;

          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                "/day",
                arguments: DateTime(month.year, month.month, day),
              );
            },
            child: Card(
              elevation: 1,
              child: Center(
                child: Text("$day"),
              ),
            ),
          );
        },
      ),
    );
  }
}
