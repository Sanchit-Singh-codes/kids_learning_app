import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FruitsScreen extends StatefulWidget {
  const FruitsScreen({super.key});

  @override
  State<FruitsScreen> createState() => _FruitsScreenState();
}

class _FruitsScreenState extends State<FruitsScreen> {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    final fruits = [
      "🍎 Apple",
      "🍌 Banana",
      "🥭 Mango",
      "🍇 Grapes",
      "🍊 Orange",
      "🍉 Watermelon",
      "🍍 Pineapple",
      "🍓 Strawberry",
      "🥝 Kiwi",
      "🍒 Cherry",
      "🍐 Pear",
      "🍑 Peach",
      "🥥 Coconut",
      "🍋 Lemon",
      "🍈 Melon",
      "🫐 Blueberry",
      "🍏 Green Apple",
      "🍅 Tomato",
      "🥭 Papaya",
      "🍊 Tangerine",
      "🍇 Black Grapes",
      "🍒 Red Cherry",
      "🥝 Golden Kiwi",
      "🍍 Sweet Pineapple",
      "🍉 Mini Watermelon",
      "🥑 Avocado",
      "🍈 Muskmelon",
      "🍎 Red Apple",
      "🍊 Mandarin",
      "🍋 Sweet Lime",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Fruits"),
      ),
      body: ListView.builder(
        itemCount: fruits.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              onTap: () {
                String fruitName =
                fruits[index].replaceAll(RegExp(r'[^\w\s]'), '').trim();
                speak(fruitName);
              },
              title: Text(
                fruits[index],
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