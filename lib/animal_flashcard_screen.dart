import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AnimalFlashcardScreen extends StatefulWidget {
  const AnimalFlashcardScreen({super.key});

  @override
  State<AnimalFlashcardScreen> createState() =>
      _AnimalFlashcardScreenState();
}

class _AnimalFlashcardScreenState
    extends State<AnimalFlashcardScreen> {

  final FlutterTts flutterTts = FlutterTts();

  int currentIndex = 0;

  final List<Map<String, String>> animals = [
    {"name": "Lion", "emoji": "🦁"},
    {"name": "Tiger", "emoji": "🐯"},
    {"name": "Elephant", "emoji": "🐘"},
    {"name": "Monkey", "emoji": "🐵"},
    {"name": "Dog", "emoji": "🐶"},
    {"name": "Cat", "emoji": "🐱"},
    {"name": "Rabbit", "emoji": "🐰"},
    {"name": "Zebra", "emoji": "🦓"},
    {"name": "Bear", "emoji": "🐻"},
    {"name": "Giraffe", "emoji": "🦒"},
    {"name": "Horse", "emoji": "🐴"},
    {"name": "Cow", "emoji": "🐮"},
    {"name": "Pig", "emoji": "🐷"},
    {"name": "Hen", "emoji": "🐔"},
    {"name": "Duck", "emoji": "🦆"},
    {"name": "Goat", "emoji": "🐐"},
    {"name": "Sheep", "emoji": "🐑"},
    {"name": "Camel", "emoji": "🐪"},
    {"name": "Kangaroo", "emoji": "🦘"},
    {"name": "Fox", "emoji": "🦊"},
    {"name": "Wolf", "emoji": "🐺"},
    {"name": "Panda", "emoji": "🐼"},
    {"name": "Koala", "emoji": "🐨"},
    {"name": "Deer", "emoji": "🦌"},
    {"name": "Hedgehog", "emoji": "🦔"},
    {"name": "Gorilla", "emoji": "🦍"},
    {"name": "Penguin", "emoji": "🐧"},
    {"name": "Peacock", "emoji": "🦚"},
    {"name": "Parrot", "emoji": "🦜"},
    {"name": "Swan", "emoji": "🦢"},
    {"name": "Frog", "emoji": "🐸"},
    {"name": "Turtle", "emoji": "🐢"},
    {"name": "Snake", "emoji": "🐍"},
    {"name": "Lizard", "emoji": "🦎"},
    {"name": "Dolphin", "emoji": "🐬"},
    {"name": "Shark", "emoji": "🦈"},
    {"name": "Octopus", "emoji": "🐙"},
    {"name": "Crab", "emoji": "🦀"},
    {"name": "Whale", "emoji": "🐳"},
    {"name": "Owl", "emoji": "🦉"},
  ];

  Future<void> speak() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);

    await flutterTts.speak(
      animals[currentIndex]["name"]!,
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = animals[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Animal Flash Cards"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Expanded(
              child: GestureDetector(
                onHorizontalDragEnd: (details) {

                  if (details.primaryVelocity! < 0 &&
                      currentIndex < animals.length - 1) {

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
                    color: Colors.green,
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