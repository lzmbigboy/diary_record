import 'package:flutter/material.dart';
import '../models/year_model.dart';
import '../models/month_model.dart';
import 'day_page.dart';

class MonthPage extends StatefulWidget {
  final YearModel year;

  const MonthPage({super.key, required this.year});

  @override
  State<MonthPage> createState() => _MonthPageState();
}

class _MonthPageState extends State<MonthPage> {
  final List<MonthModel> months =
      List.generate(12, (i) => MonthModel(month: i + 1));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${widget.year.year} 年")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: "可改：用户的年总结",
              ),
              onChanged: (v) => widget.year.summary = v,
            ),
            const SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: months.map((m) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DayPage(
                            year: widget.year.year,
                            month: m,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "${m.month}月",
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
