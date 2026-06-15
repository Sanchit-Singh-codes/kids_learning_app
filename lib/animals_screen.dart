import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AnimalsScreen extends StatefulWidget {
  const AnimalsScreen({super.key});

  @override
  State<AnimalsScreen> createState() => _AnimalsScreenState();
}

class _AnimalsScreenState extends State<AnimalsScreen> {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    final animals = [
      "🦁 Lion",
      "🐯 Tiger",
      "🐘 Elephant",
      "🐵 Monkey",
      "🐶 Dog",
      "🐱 Cat",
      "🐰 Rabbit",
      "🦓 Zebra",
      "🐻 Bear",
      "🦒 Giraffe",
      "🐴 Horse",
      "🐮 Cow",
      "🐷 Pig",
      "🐔 Hen",
      "🦆 Duck",
      "🐐 Goat",
      "🐑 Sheep",
      "🐪 Camel",
      "🦘 Kangaroo",
      "🦊 Fox",
      "🐺 Wolf",
      "🐼 Panda",
      "🐨 Koala",
      "🦌 Deer",
      "🦔 Hedgehog",
      "🦍 Gorilla",
      "🐧 Penguin",
      "🦚 Peacock",
      "🦜 Parrot",
      "🦢 Swan",
      "🐸 Frog",
      "🐢 Turtle",
      "🐍 Snake",
      "🦎 Lizard",
      "🐬 Dolphin",
      "🦈 Shark",
      "🐙 Octopus",
      "🦀 Crab",
      "🐳 Whale",
      "🦉 Owl",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Animals"),
      ),
      body: ListView.builder(
        itemCount: animals.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              onTap: () {
                String animalName =
                animals[index].replaceAll(RegExp(r'[^\w\s]'), '').trim();
                speak(animalName);
              },
              title: Text(
                animals[index],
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