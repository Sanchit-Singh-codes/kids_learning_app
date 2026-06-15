import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AnimalGameScreen extends StatefulWidget {
  const AnimalGameScreen({super.key});

  @override
  State<AnimalGameScreen> createState() => _AnimalGameScreenState();
}

class _AnimalGameScreenState extends State<AnimalGameScreen> {
  final FlutterTts flutterTts = FlutterTts();

  int score = 0;
  int currentQuestion = 0;

  bool showResult = false;
  bool isCorrectAnswer = false;

  Future<void> speakAnimal() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);

    await flutterTts.speak(
      "Who am I? Choose the correct animal",
    );
  }

  final List<Map<String, dynamic>> questions = [
    {
      "emoji": "🦁",
      "answer": "Lion",
      "options": ["Lion", "Dog", "Cat", "Rabbit"],
    },
    {
      "emoji": "🐘",
      "answer": "Elephant",
      "options": ["Monkey", "Elephant", "Dog", "Cat"],
    },
    {
      "emoji": "🐯",
      "answer": "Tiger",
      "options": ["Bear", "Tiger", "Pig", "Cow"],
    },
    {
      "emoji": "🐵",
      "answer": "Monkey",
      "options": ["Dog", "Monkey", "Lion", "Cow"],
    },
    {
      "emoji": "🐰",
      "answer": "Rabbit",
      "options": ["Cat", "Rabbit", "Panda", "Tiger"],
    },
  ];

  @override
  void initState() {
    super.initState();

    Future.delayed(
      const Duration(milliseconds: 800),
          () {
        speakAnimal();
      },
    );
  }

  void checkAnswer(String selectedAnimal) {
    bool correct =
        selectedAnimal == questions[currentQuestion]["answer"];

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

          Future.delayed(
            const Duration(milliseconds: 300),
                () {
              speakAnimal();
            },
          );
        } else {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              title: const Text(
                "🏆 ANIMAL MASTER",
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

                    Future.delayed(
                      const Duration(milliseconds: 500),
                          () {
                        speakAnimal();
                      },
                    );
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
          "🦁 Animal Master",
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
              Color(0xFF11998E),
              Color(0xFF38EF7D),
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
                  "Who Am I?",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                IconButton(
                  onPressed: speakAnimal,
                  icon: const Icon(
                    Icons.volume_up,
                    color: Colors.white,
                    size: 35,
                  ),
                ),

                const SizedBox(height: 15),

                Container(
                  height: 180,
                  width: 180,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.8),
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
                          (animal) => ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(25),
                          ),
                        ),
                        onPressed: () =>
                            checkAnswer(animal),
                        child: Text(
                          animal,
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