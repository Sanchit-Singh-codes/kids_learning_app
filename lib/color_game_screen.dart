import 'package:flutter/material.dart';

class ColorGameScreen extends StatefulWidget {
  const ColorGameScreen({super.key});

  @override
  State<ColorGameScreen> createState() => _ColorGameScreenState();
}

class _ColorGameScreenState extends State<ColorGameScreen> {
  int score = 0;
  int currentQuestion = 0;

  bool showResult = false;
  bool isCorrectAnswer = false;

  final List<Map<String, dynamic>> questions = [
    {
      "answer": Colors.red,
      "correctText": "RED",
      "options": ["RED", "BLUE", "GREEN", "YELLOW"],
    },
    {
      "answer": Colors.blue,
      "correctText": "BLUE",
      "options": ["GREEN", "BLUE", "RED", "ORANGE"],
    },
    {
      "answer": Colors.green,
      "correctText": "GREEN",
      "options": ["GREEN", "PURPLE", "RED", "YELLOW"],
    },
    {
      "answer": Colors.yellow,
      "correctText": "YELLOW",
      "options": ["BLUE", "YELLOW", "RED", "GREEN"],
    },
    {
      "answer": Colors.orange,
      "correctText": "ORANGE",
      "options": ["ORANGE", "GREEN", "BLACK", "PURPLE"],
    },
  ];

  void checkAnswer(String selectedText) {
    bool correct =
        selectedText == questions[currentQuestion]["correctText"];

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
                "🏆 COLOR MASTER",
                textAlign: TextAlign.center,
              ),
              content: Text(
                "🎉 Amazing Job!\n\n⭐ Score: $score/${questions.length}",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20),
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
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        title: const Text(
          "🎨 Color Master",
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
              Color(0xFF667EEA),
              Color(0xFF764BA2),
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

                const SizedBox(height: 30),

                const Text(
                  "Which Color Is This?",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  height: 180,
                  width: 180,
                  decoration: BoxDecoration(
                    color: question["answer"],
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: question["answer"],
                        blurRadius: 35,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 2.2,
                    children:
                    (question["options"] as List<String>)
                        .map(
                          (option) => ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(25),
                          ),
                        ),
                        onPressed: () =>
                            checkAnswer(option),
                        child: Text(
                          option,
                          style: const TextStyle(
                            fontSize: 20,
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