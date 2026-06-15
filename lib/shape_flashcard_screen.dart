import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ShapeFlashcardScreen extends StatefulWidget {
  const ShapeFlashcardScreen({super.key});

  @override
  State<ShapeFlashcardScreen> createState() =>
      _ShapeFlashcardScreenState();
}

class _ShapeFlashcardScreenState
    extends State<ShapeFlashcardScreen> {

  final FlutterTts flutterTts = FlutterTts();

  int currentIndex = 0;

  final List<Map<String, String>> shapes = [
    {"name": "Circle", "emoji": "⭕"},
    {"name": "Square", "emoji": "⬜"},
    {"name": "Triangle", "emoji": "🔺"},
    {"name": "Star", "emoji": "⭐"},
    {"name": "Heart", "emoji": "❤️"},
    {"name": "Diamond", "emoji": "🔷"},
    {"name": "Rectangle", "emoji": "🟦"},
    {"name": "Oval", "emoji": "🥚"},
    {"name": "Pentagon", "emoji": "⬟"},
    {"name": "Hexagon", "emoji": "⬢"},
    {"name": "Inverted Triangle", "emoji": "🔻"},
    {"name": "Rhombus", "emoji": "💠"},
    {"name": "Crescent", "emoji": "🌙"},
    {"name": "Five Point Star", "emoji": "⭐"},
    {"name": "Kite Shape", "emoji": "🔶"},
  ];

  Future<void> speak() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);

    await flutterTts.speak(
      shapes[currentIndex]["name"]!,
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = shapes[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Shape Flash Cards"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Expanded(
              child: GestureDetector(
                onHorizontalDragEnd: (details) {

                  if (details.primaryVelocity! < 0 &&
                      currentIndex < shapes.length - 1) {

                    setState(() {
                      currentIndex++;
                    });

                  } else if (details.primaryVelocity! > 0 &&
                      currentIndex > 0) {

                    setState(() {
                      currentIndex--;
                    });
                  }
                },

                onTap: speak,

                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Text(
                        item["emoji"]!,
                        style: const TextStyle(
                          fontSize: 120,
                        ),
                      ),

                      const SizedBox(height: 25),

                      Text(
                        item["name"]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 36,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 25),

                      const Text(
                        "Tap Card To Hear Voice 🔊",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "⬅ Swipe Left / Right ➡",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}