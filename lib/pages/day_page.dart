import 'package:flutter/material.dart';
import '../models/month_model.dart';
import '../models/day_model.dart';
import 'detail_page.dart';

class DayPage extends StatefulWidget {
  final int year;
  final MonthModel month;

  const DayPage({
    super.key,
    required this.year,
    required this.month,
  });

  @override
  State<DayPage> createState() => _DayPageState();
}

class _DayPageState extends State<DayPage> {
  late List<DayModel> days;

  @override
  void initState() {
    super.initState();
    int dayCount = DateUtils.getDaysInMonth(widget.year, widget.month.month);
    days = List.generate(dayCount, (i) => DayModel(day: i + 1));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.year}年 ${widget.month.month}月"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: "用户的月总结"),
              onChanged: (v) => widget.month.summary = v,
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                crossAxisCount: 7,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: [
                  for (final d in days)
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailPage(
                              year: widget.year,
                              month: widget.month.month,
                              day: d,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(),
                        ),
                        child: Text("${d.day}"),
                      ),
                    )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
