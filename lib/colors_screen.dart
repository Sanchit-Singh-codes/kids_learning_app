import 'package:flutter/material.dart';

class ColorsScreen extends StatelessWidget {
  const ColorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = [
      {"name": "Red", "color": Colors.red},
      {"name": "Blue", "color": Colors.blue},
      {"name": "Green", "color": Colors.green},
      {"name": "Yellow", "color": Colors.yellow},
      {"name": "Orange", "color": Colors.orange},
      {"name": "Purple", "color": Colors.purple},
      {"name": "Pink", "color": Colors.pink},
      {"name": "Brown", "color": Colors.brown},
      {"name": "Black", "color": Colors.black},
      {"name": "White", "color": Colors.white},
      {"name": "Grey", "color": Colors.grey},
      {"name": "Cyan", "color": Colors.cyan},
      {"name": "Indigo", "color": Colors.indigo},
      {"name": "Lime", "color": Colors.lime},
      {"name": "Teal", "color": Colors.teal},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Colors"),
      ),
      body: ListView.builder(
        itemCount: colors.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: colors[index]["color"] as Color,
              ),
              title: Text(
                colors[index]["name"] as String,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}