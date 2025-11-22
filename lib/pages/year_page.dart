import 'package:flutter/material.dart';
import '../models/year_model.dart';
import 'month_page.dart';

class YearPage extends StatefulWidget {
  const YearPage({super.key});

  @override
  State<YearPage> createState() => _YearPageState();
}

class _YearPageState extends State<YearPage> {
  List<YearModel> years = [
    YearModel(year: 2025),
  ];

  void addYear() {
    int next = (years.last.year + 1);
    years.add(YearModel(year: next));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("年")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton.icon(
            onPressed: addYear,
            icon: const Icon(Icons.add),
            label: const Text("增加年份"),
          ),
          const SizedBox(height: 16),

          ...years.map((y) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MonthPage(year: y)),
                );
              },
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    "${y.year} 年",
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
