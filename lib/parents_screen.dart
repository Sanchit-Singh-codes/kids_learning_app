import 'package:flutter/material.dart';


class ParentsScreen extends StatelessWidget {
  const ParentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Parent Dashboard"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.family_restroom,
                    color: Colors.white,
                    size: 50,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Parent Dashboard",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.monetization_on,
                  color: Colors.orange,
                ),
                title: const Text("Total Coins"),
                trailing: Text(
                  " 🪙",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.emoji_events,
                    color: Colors.amber),
                title: Text("Highest Quiz Score"),
                trailing: Text(
                  "8 / 10",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.quiz,
                    color: Colors.blue),
                title: Text("Quizzes Played"),
                trailing: Text(
                  "5",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Learning Progress",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Card(
              child: ListTile(
                leading: Icon(Icons.check_circle,
                    color: Colors.green),
                title: Text("Alphabet"),
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.check_circle,
                    color: Colors.green),
                title: Text("Numbers"),
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.check_circle,
                    color: Colors.green),
                title: Text("Colors"),
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.check_circle,
                    color: Colors.green),
                title: Text("Animals"),
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.check_circle,
                    color: Colors.green),
                title: Text("Fruits"),
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.check_circle,
                    color: Colors.green),
                title: Text("Shapes"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}