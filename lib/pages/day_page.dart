import 'package:flutter/material.dart';

class DayPage extends StatefulWidget {
  const DayPage({super.key});

  @override
  State<DayPage> createState() => _DayPageState();
}

class _DayPageState extends State<DayPage> {
  List<String> items = [];
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final DateTime? date = ModalRoute.of(context)!.settings.arguments as DateTime?;

    return Scaffold(
      appBar: AppBar(title: Text("${date?.year} / ${date?.month} / ${date?.day}")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "输入记录内容",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                items.add(controller.text);
                controller.clear();
              });
            },
            child: const Text("添加记录"),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) {
                return ListTile(
                  title: Text(items[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
