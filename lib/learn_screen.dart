import 'package:flutter/material.dart';
import 'animals_screen.dart';
import 'fruits_screen.dart';
import 'shapes_screen.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'alphabet_flashcard_screen.dart';
import 'color_flashcard_screen.dart';
import 'number_flashcard_screen.dart';
import 'animal_flashcard_screen.dart';
import 'fruit_flashcard_screen.dart';
import 'shape_flashcard_screen.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Learn & Explore",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Choose a category and start learning",
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [

                  LearnCard(
                    title: "Alphabet",
                    icon: Icons.abc,
                    color: Colors.deepPurple,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AlphabetFlashcardScreen(),
                        ),
                      );
                    },
                  ),

                  LearnCard(
                    title: "Numbers",
                    icon: Icons.numbers,
                    color: Colors.blue,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NumberFlashcardScreen(),
                        ),
                      );
                    },
                  ),

                  LearnCard(
                    title: "Colors",
                    icon: Icons.palette,
                    color: Colors.orange,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ColorFlashcardScreen(),
                        ),
                      );
                    },
                  ),

                  LearnCard(
                    title: "Animals",
                    icon: Icons.pets,
                    color: Colors.green,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AnimalFlashcardScreen(),
                        ),
                      );
                    },
                  ),

                  LearnCard(
                    title: "Shapes",
                    icon: Icons.category,
                    color: Colors.red,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ShapeFlashcardScreen(),
                        ),
                      );
                    },
                  ),

                  LearnCard(
                    title: "Fruits",
                    icon: Icons.apple,
                    color: Colors.pink,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FruitFlashcardScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LearnCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const LearnCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(25),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: const [
            BoxShadow(
              blurRadius: 8,
              color: Colors.black12,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: color.withOpacity(0.15),
              child: Icon(
                icon,
                size: 45,
                color: color,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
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

class AlphabetScreen extends StatefulWidget {
  const AlphabetScreen({super.key});

  @override
  State<AlphabetScreen> createState() => _AlphabetScreenState();
}

class _AlphabetScreenState extends State<AlphabetScreen> {
  final FlutterTts flutterTts = FlutterTts();

  @override
  Widget build(BuildContext context) {
    final alphabet = [
      "A - Apple 🍎",
      "B - Ball ⚽",
      "C - Cat 🐱",
      "D - Dog 🐶",
      "E - Elephant 🐘",
      "F - Fish 🐟",
      "G - Goat 🐐",
      "H - Hen 🐔",
      "I - Ice Cream 🍦",
      "J - Joker 🤡",
      "K - Kite 🪁",
      "L - Lion 🦁",
      "M - Monkey 🐵",
      "N - Nest 🪺",
      "O - Orange 🍊",
      "P - Parrot 🦜",
      "Q - Queen 👑",
      "R - Rabbit 🐰",
      "S - Sun ☀️",
      "T - Tiger 🐯",
      "U - Umbrella ☂️",
      "V - Van 🚐",
      "W - Watch ⌚",
      "X - Xylophone 🎵",
      "Y - Yak 🦬",
      "Z - Zebra 🦓",
    ];
    Future<void> speak(String text) async {
      await flutterTts.setLanguage("en-US");
      await flutterTts.setSpeechRate(0.4);
      await flutterTts.speak(text);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Alphabet"),
      ),
      body: ListView.builder(
        itemCount: alphabet.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              onTap: () {
                speak(
                  alphabet[index]
                      .replaceAll("🍎", "")
                      .replaceAll("⚽", "")
                      .replaceAll("🐱", "")
                      .replaceAll("🐶", "")
                      .replaceAll("🐘", "")
                      .replaceAll("🐟", "")
                      .replaceAll("🐐", "")
                      .replaceAll("🐔", "")
                      .replaceAll("🍦", "")
                      .replaceAll("🤡", "")
                      .replaceAll("🪁", "")
                      .replaceAll("🦁", "")
                      .replaceAll("🐵", "")
                      .replaceAll("🪺", "")
                      .replaceAll("🍊", "")
                      .replaceAll("🦜", "")
                      .replaceAll("👑", "")
                      .replaceAll("🐰", "")
                      .replaceAll("☀️", "")
                      .replaceAll("🐯", "")
                      .replaceAll("☂️", "")
                      .replaceAll("🚐", "")
                      .replaceAll("⌚", "")
                      .replaceAll("🎵", "")
                      .replaceAll("🦬", "")
                      .replaceAll("🦓", ""),
                );
              },
              title: Text(
                alphabet[index],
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

class NumbersScreen extends StatefulWidget {
  const NumbersScreen({super.key});

  @override
  State<NumbersScreen> createState() => _NumbersScreenState();
}

class _NumbersScreenState extends State<NumbersScreen> {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    final numbers = List.generate(
      100,
          (index) => "${index + 1}",
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Numbers"),
      ),
      body: ListView.builder(
        itemCount: numbers.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              onTap: () {
                speak(numbers[index]);
              },
              title: Text(
                numbers[index],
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

class ColorsScreen extends StatefulWidget {
  const ColorsScreen({super.key});

  @override
  State<ColorsScreen> createState() => _ColorsScreenState();
}

class _ColorsScreenState extends State<ColorsScreen> {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.speak(text);
  }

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
              onTap: () {
                speak(colors[index]["name"] as String);
              },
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