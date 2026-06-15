import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ColorFlashcardScreen extends StatefulWidget {
  const ColorFlashcardScreen({super.key});

  @override
  State<ColorFlashcardScreen> createState() =>
      _ColorFlashcardScreenState();
}

class _ColorFlashcardScreenState
    extends State<ColorFlashcardScreen> {

  final FlutterTts flutterTts = FlutterTts();

  int currentIndex = 0;

  final List<Map<String, dynamic>> colors = [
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

  Future<void> speak() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);

    await flutterTts.speak(
      colors[currentIndex]["name"],
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = colors[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Color Flash Cards"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Expanded(
              child: GestureDetector(
                onHorizontalDragEnd: (details) {

                  if (details.primaryVelocity! < 0 &&
                      currentIndex < colors.length - 1) {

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
                    color: item["color"],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          color: item["color"],
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 5,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      Text(
                        item["name"],
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: item["name"] == "White"
                              ? Colors.black
                              : Colors.white,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        "Tap Card To Hear Voice 🔊",
                        style: TextStyle(
                          fontSize: 16,
                          color: item["name"] == "White"
                              ? Colors.black54
                              : Colors.white70,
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