import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AlphabetFlashcardScreen extends StatefulWidget {
  const AlphabetFlashcardScreen({super.key});

  @override
  State<AlphabetFlashcardScreen> createState() =>
      _AlphabetFlashcardScreenState();
}

class _AlphabetFlashcardScreenState
    extends State<AlphabetFlashcardScreen> {

  final FlutterTts flutterTts = FlutterTts();

  int currentIndex = 0;

  final List<Map<String, String>> alphabet = [
    {"letter": "A", "word": "Apple", "emoji": "🍎"},
    {"letter": "B", "word": "Ball", "emoji": "⚽"},
    {"letter": "C", "word": "Cat", "emoji": "🐱"},
    {"letter": "D", "word": "Dog", "emoji": "🐶"},
    {"letter": "E", "word": "Elephant", "emoji": "🐘"},
    {"letter": "F", "word": "Fish", "emoji": "🐟"},
    {"letter": "G", "word": "Goat", "emoji": "🐐"},
    {"letter": "H", "word": "Hen", "emoji": "🐔"},
    {"letter": "I", "word": "Ice Cream", "emoji": "🍦"},
    {"letter": "J", "word": "Joker", "emoji": "🤡"},
    {"letter": "K", "word": "Kite", "emoji": "🪁"},
    {"letter": "L", "word": "Lion", "emoji": "🦁"},
    {"letter": "M", "word": "Monkey", "emoji": "🐵"},
    {"letter": "N", "word": "Nest", "emoji": "🪺"},
    {"letter": "O", "word": "Orange", "emoji": "🍊"},
    {"letter": "P", "word": "Parrot", "emoji": "🦜"},
    {"letter": "Q", "word": "Queen", "emoji": "👑"},
    {"letter": "R", "word": "Rabbit", "emoji": "🐰"},
    {"letter": "S", "word": "Sun", "emoji": "☀️"},
    {"letter": "T", "word": "Tiger", "emoji": "🐯"},
    {"letter": "U", "word": "Umbrella", "emoji": "☂️"},
    {"letter": "V", "word": "Van", "emoji": "🚐"},
    {"letter": "W", "word": "Watch", "emoji": "⌚"},
    {"letter": "X", "word": "Xylophone", "emoji": "🎵"},
    {"letter": "Y", "word": "Yak", "emoji": "🦬"},
    {"letter": "Z", "word": "Zebra", "emoji": "🦓"},
  ];

  Future<void> speak() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);

    await flutterTts.speak(
      "${alphabet[currentIndex]["letter"]} for ${alphabet[currentIndex]["word"]}",
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = alphabet[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Alphabet Flash Cards"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Expanded(
              child: GestureDetector(

                onHorizontalDragEnd: (details) {

                  if (details.primaryVelocity! < 0 &&
                      currentIndex < alphabet.length - 1) {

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
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Text(
                        item["letter"]!,
                        style: const TextStyle(
                          fontSize: 90,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        item["emoji"]!,
                        style: const TextStyle(
                          fontSize: 70,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        item["word"]!,
                        style: const TextStyle(
                          fontSize: 34,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "Tap Card To Hear Voice 🔊",
                        style: TextStyle(
                          color: Colors.white70,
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