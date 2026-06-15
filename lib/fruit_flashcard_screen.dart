import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FruitFlashcardScreen extends StatefulWidget {
  const FruitFlashcardScreen({super.key});

  @override
  State<FruitFlashcardScreen> createState() =>
      _FruitFlashcardScreenState();
}

class _FruitFlashcardScreenState
    extends State<FruitFlashcardScreen> {

  final FlutterTts flutterTts = FlutterTts();

  int currentIndex = 0;

  final List<Map<String, String>> fruits = [
    {"name": "Apple", "emoji": "🍎"},
    {"name": "Banana", "emoji": "🍌"},
    {"name": "Mango", "emoji": "🥭"},
    {"name": "Grapes", "emoji": "🍇"},
    {"name": "Orange", "emoji": "🍊"},
    {"name": "Watermelon", "emoji": "🍉"},
    {"name": "Pineapple", "emoji": "🍍"},
    {"name": "Strawberry", "emoji": "🍓"},
    {"name": "Kiwi", "emoji": "🥝"},
    {"name": "Cherry", "emoji": "🍒"},
    {"name": "Pear", "emoji": "🍐"},
    {"name": "Peach", "emoji": "🍑"},
    {"name": "Coconut", "emoji": "🥥"},
    {"name": "Lemon", "emoji": "🍋"},
    {"name": "Melon", "emoji": "🍈"},
    {"name": "Blueberry", "emoji": "🫐"},
    {"name": "Avocado", "emoji": "🥑"},
    {"name": "Papaya", "emoji": "🥭"},
    {"name": "Mandarin", "emoji": "🍊"},
    {"name": "Sweet Lime", "emoji": "🍋"},
  ];

  Future<void> speak() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);

    await flutterTts.speak(
      fruits[currentIndex]["name"]!,
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = fruits[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Fruit Flash Cards"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Expanded(
              child: GestureDetector(
                onHorizontalDragEnd: (details) {

                  if (details.primaryVelocity! < 0 &&
                      currentIndex < fruits.length - 1) {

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
                    color: Colors.pink,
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
                          fontSize: 40,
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