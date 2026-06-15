import 'package:flutter/material.dart';
import 'dart:math';

class MemoryMatchScreen extends StatefulWidget {
  const MemoryMatchScreen({super.key});

  @override
  State<MemoryMatchScreen> createState() => _MemoryMatchScreenState();
}

class _MemoryMatchScreenState extends State<MemoryMatchScreen> {
  List<String> cards = [
    "🍎","🍎",
    "🦁","🦁",
    "⭐","⭐",
    "🚗","🚗",
    "🎈","🎈",
    "🐶","🐶",
  ];

  List<bool> revealed = [];
  List<bool> matched = [];

  int? firstIndex;
  int moves = 0;

  @override
  void initState() {
    super.initState();

    cards.shuffle(Random());

    revealed = List.generate(cards.length, (_) => false);
    matched = List.generate(cards.length, (_) => false);
  }

  int get matchCount =>
      matched.where((e) => e).length ~/ 2;

  void resetGame() {
    setState(() {
      cards.shuffle(Random());
      revealed =
          List.generate(cards.length, (_) => false);
      matched =
          List.generate(cards.length, (_) => false);
      firstIndex = null;
      moves = 0;
    });
  }

  void onCardTap(int index) async {
    if (revealed[index] || matched[index]) return;

    setState(() {
      revealed[index] = true;
    });

    if (firstIndex == null) {
      firstIndex = index;
      return;
    }

    moves++;

    if (cards[firstIndex!] == cards[index]) {
      setState(() {
        matched[firstIndex!] = true;
        matched[index] = true;
      });

      firstIndex = null;

      if (matched.every((e) => e)) {
        Future.delayed(
          const Duration(milliseconds: 500),
              () {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(25),
                ),
                title: const Text(
                  "🏆 MEMORY MASTER",
                  textAlign: TextAlign.center,
                ),
                content: Text(
                  "🎉 Amazing Job!\n\n🎯 Moves: $moves",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),
                actions: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      resetGame();
                    },
                    child: const Text("Play Again"),
                  ),
                ],
              ),
            );
          },
        );
      }
    } else {
      int previous = firstIndex!;

      firstIndex = null;

      await Future.delayed(
        const Duration(milliseconds: 700),
      );

      setState(() {
        revealed[previous] = false;
        revealed[index] = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🧠 Memory Match"),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF6A11CB),
              Color(0xFF2575FC),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(25),
                ),
                child: Column(
                  children: [
                    const Text(
                      "🧠 Memory Match",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "🎯 Moves: $moves",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    Text(
                      "⭐ Matches: $matchCount / 6",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: GridView.builder(
                  itemCount: cards.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                  ),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () =>
                          onCardTap(index),
                      child: AnimatedContainer(
                        duration:
                        const Duration(
                            milliseconds: 300),
                        decoration:
                        BoxDecoration(
                          color: matched[index]
                              ? Colors.greenAccent
                              : revealed[index]
                              ? Colors.white
                              : Colors.deepPurple,
                          borderRadius:
                          BorderRadius.circular(
                              25),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 10,
                              offset:
                              const Offset(
                                  0, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            revealed[index] ||
                                matched[index]
                                ? cards[index]
                                : "🎴",
                            style:
                            const TextStyle(
                              fontSize: 42,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              ElevatedButton.icon(
                onPressed: resetGame,
                icon: const Icon(Icons.refresh),
                label: const Text(
                  "Reset Game",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}