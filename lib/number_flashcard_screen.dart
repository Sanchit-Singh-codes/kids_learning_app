import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class NumberFlashcardScreen extends StatefulWidget {
  const NumberFlashcardScreen({super.key});

  @override
  State<NumberFlashcardScreen> createState() =>
      _NumberFlashcardScreenState();
}

class _NumberFlashcardScreenState
    extends State<NumberFlashcardScreen> {

  final FlutterTts flutterTts = FlutterTts();

  int currentIndex = 0;

  final List<Map<String, dynamic>> numbers = [
    {"number": "1", "word": "One", "emoji": "⭐"},
    {"number": "2", "word": "Two", "emoji": "⭐⭐"},
    {"number": "3", "word": "Three", "emoji": "⭐⭐⭐"},
    {"number": "4", "word": "Four", "emoji": "⭐⭐⭐⭐"},
    {"number": "5", "word": "Five", "emoji": "⭐⭐⭐⭐⭐"},
    {"number": "6", "word": "Six", "emoji": "🌟🌟🌟🌟🌟🌟"},
    {"number": "7", "word": "Seven", "emoji": "🎈🎈🎈🎈🎈🎈🎈"},
    {"number": "8", "word": "Eight", "emoji": "🍎🍎🍎🍎🍎🍎🍎🍎"},
    {"number": "9", "word": "Nine", "emoji": "⚽⚽⚽⚽⚽⚽⚽⚽⚽"},
    {"number": "10", "word": "Ten", "emoji": "🎁🎁🎁🎁🎁🎁🎁🎁🎁🎁"},
  ];

  Future<void> speak() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);

    await flutterTts.speak(
      numbers[currentIndex]["word"],
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = numbers[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Number Flash Cards"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Expanded(
              child: GestureDetector(
                onHorizontalDragEnd: (details) {

                  if (details.primaryVelocity! < 0 &&
                      currentIndex < numbers.length - 1) {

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
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Text(
                        item["number"],
                        style: const TextStyle(
                          fontSize: 100,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        item["emoji"],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 28,
                        ),
                      ),

                      const SizedBox(height: 25),

                      Text(
                        item["word"],
                        style: const TextStyle(
                          fontSize: 38,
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