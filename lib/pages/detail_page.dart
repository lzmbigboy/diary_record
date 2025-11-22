import 'package:flutter/material.dart';
import '../models/day_model.dart';

class DetailPage extends StatefulWidget {
  final int year;
  final int month;
  final DayModel day;

  const DetailPage({
    super.key,
    required this.year,
    required this.month,
    required this.day,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.year}年 ${widget.month}月 ${widget.day.day}日"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: "主题：用户可改"),
              onChanged: (v) => widget.day.title = v,
            ),
            const SizedBox(height: 16),

            Expanded(
              child: TextField(
                maxLines: null,
                expands: true,
                decoration: const InputDecoration(
                  labelText: "内容：用户可编辑",
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => widget.day.content = v,
              ),
            )
          ],
        ),
      ),
    );
  }
}
