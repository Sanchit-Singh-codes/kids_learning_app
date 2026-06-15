import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ShapesScreen extends StatefulWidget {
  const ShapesScreen({super.key});

  @override
  State<ShapesScreen> createState() => _ShapesScreenState();
}

class _ShapesScreenState extends State<ShapesScreen> {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    final shapes = [
      "⭕ Circle",
      "⬜ Square",
      "🔺 Triangle",
      "⭐ Star",
      "❤️ Heart",
      "🔷 Diamond",
      "🟦 Rectangle",
      "🥚 Oval",
      "⬟ Pentagon",
      "⬢ Hexagon",
      "🔻 Inverted Triangle",
      "💠 Rhombus",
      "🌙 Crescent",
      "⭐ Five Point Star",
      "🔶 Kite Shape",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Shapes"),
      ),
      body: ListView.builder(
        itemCount: shapes.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              onTap: () {
                String shapeName =
                shapes[index].replaceAll(RegExp(r'[^\w\s]'), '').trim();
                speak(shapeName);
              },
              title: Text(
                shapes[index],
                style: const TextStyle(
                  fontSize: 24,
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