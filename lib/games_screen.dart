import 'package:flutter/material.dart';
import 'quiz_screen.dart';
import 'color_game_screen.dart';
import 'animal_game_screen.dart';
import 'fruit_game_screen.dart';
import 'memory_match_screen.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 20),
            Text(
              "Games",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),

            Card(
              child: ListTile(
                leading: Icon(Icons.quiz,color: Colors.deepPurple),
                title: Text("Magic Quiz"),
                subtitle: Text("Play quiz and earn stars"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const QuizScreen(),
                    ),
                  );
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.palette,
                  color: Colors.orange,
                ),
                title: const Text("Color Game"),
                subtitle: const Text("Match the correct color"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ColorGameScreen(),
                    ),
                  );
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.pets,
                  color: Colors.green,
                ),
                title: const Text("Animal Game"),
                subtitle: const Text("Guess the correct animal"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AnimalGameScreen(),
                    ),
                  );
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.apple,
                  color: Colors.red,
                ),
                title: const Text("Fruit Game"),
                subtitle: const Text("Guess the correct fruit"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FruitGameScreen(),
                    ),
                  );
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.memory,
                  color: Colors.purple,
                ),
                title: const Text("Memory Match"),
                subtitle: const Text("Match the same cards"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MemoryMatchScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
