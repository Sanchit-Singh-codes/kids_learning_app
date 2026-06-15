import 'package:flutter/material.dart';

class FruitGameScreen extends StatefulWidget {
  const FruitGameScreen({super.key});

  @override
  State<FruitGameScreen> createState() => _FruitGameScreenState();
}

class _FruitGameScreenState extends State<FruitGameScreen> {
  int score = 0;
  int currentQuestion = 0;

  bool showResult = false;
  bool isCorrectAnswer = false;

  final List<Map<String, dynamic>> questions = [
    {
      "emoji": "🍎",
      "answer": "Apple",
      "options": ["Apple", "Banana", "Orange", "Mango"],
    },
    {
      "emoji": "🍌",
      "answer": "Banana",
      "options": ["Cherry", "Banana", "Watermelon", "Apple"],
    },
    {
      "emoji": "🥭",
      "answer": "Mango",
      "options": ["Mango", "Lemon", "Kiwi", "Orange"],
    },
    {
      "emoji": "🍊",
      "answer": "Orange",
      "options": ["Apple", "Orange", "Strawberry", "Banana"],
    },
    {
      "emoji": "🍉",
      "answer": "Watermelon",
      "options": ["Watermelon", "Grapes", "Pineapple", "Mango"],
    },
  ];

  void checkAnswer(String selectedFruit) {
    bool correct =
        selectedFruit == questions[currentQuestion]["answer"];

    if (correct) {
      score++;
    }

    setState(() {
      isCorrectAnswer = correct;
      showResult = true;
    });

    Future.delayed(
      const Duration(seconds: 1),
          () {
        setState(() {
          showResult = false;
        });

        if (currentQuestion < questions.length - 1) {
          setState(() {
            currentQuestion++;
          });
        } else {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              title: const Text(
                "🏆 FRUIT MASTER",
                textAlign: TextAlign.center,
              ),
              content: Text(
                "🎉 Amazing Job!\n\n⭐ Score: $score/${questions.length}",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                ),
              ),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);

                    setState(() {
                      score = 0;
                      currentQuestion = 0;
                    });
                  },
                  child: const Text("Play Again"),
                ),
              ],
            ),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
        title: const Text(
          "🍎 Fruit Master",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFF9966),
              Color(0xFFFF5E62),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        "⭐ $score",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "🎯 ${currentQuestion + 1}/${questions.length}",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: showResult ? 70 : 0,
                  decoration: BoxDecoration(
                    color: isCorrectAnswer
                        ? Colors.green
                        : Colors.red,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: (isCorrectAnswer
                            ? Colors.green
                            : Colors.red)
                            .withOpacity(0.7),
                        blurRadius: 25,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  child: showResult
                      ? Center(
                    child: Text(
                      isCorrectAnswer
                          ? "✅ AWESOME!"
                          : "❌ OOPS!",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                      : null,
                ),

                const SizedBox(height: 25),

                const Text(
                  "Which Fruit Am I?",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                Container(
                  height: 180,
                  width: 180,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white70,
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      question["emoji"],
                      style: const TextStyle(
                        fontSize: 100,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 2.2,
                    children:
                    (question["options"] as List<String>)
                        .map(
                          (fruit) => ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(25),
                          ),
                        ),
                        onPressed: () =>
                            checkAnswer(fruit),
                        child: Text(
                          fruit,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}