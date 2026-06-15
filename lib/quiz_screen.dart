import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'celebration_screen.dart';


class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final FlutterTts flutterTts = FlutterTts();
  Future<void> speakQuestion() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);

    await flutterTts.speak(
      questions[currentQuestion]["question"],
    );
  }
  int currentQuestion = 0;
  int score = 0;
  int coins = 0;

  bool showResult = false;
  bool isCorrectAnswer = false;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "What comes after A?",
      "options": ["C", "B", "D"],
      "answer": "B",
    },
    {
      "question": "Which animal says Moo?",
      "options": ["Lion", "Cow", "Tiger"],
      "answer": "Cow",
    },
    {
      "question": "What color is a Banana?",
      "options": ["Yellow", "Blue", "Red"],
      "answer": "Yellow",
    },
    {
      "question": "How many legs does a dog have?",
      "options": ["2", "4", "6"],
      "answer": "4",
    },
    {
      "question": "Which fruit is red?",
      "options": ["Apple", "Banana", "Kiwi"],
      "answer": "Apple",
    },
    {
      "question": "What comes after 5?",
      "options": ["6", "8", "4"],
      "answer": "6",
    },
    {
      "question": "Which shape is round?",
      "options": ["Circle", "Square", "Triangle"],
      "answer": "Circle",
    },
    {
      "question": "Which animal is called King of Jungle?",
      "options": ["Lion", "Rabbit", "Dog"],
      "answer": "Lion",
    },
    {
      "question": "What color is grass?",
      "options": ["Green", "Purple", "Black"],
      "answer": "Green",
    },
    {
      "question": "How many fingers do you have?",
      "options": ["10", "6", "8"],
      "answer": "10",
    },
  ];
  @override
  void initState() {
    super.initState();

    Future.delayed(
      const Duration(milliseconds: 800),
          () {
        speakQuestion();
      },
    );
  }

  void checkAnswer(String selectedAnswer) {
    bool isCorrect =
        selectedAnswer == questions[currentQuestion]["answer"];

    if (isCorrect) {
      score++;
      coins += 10;
    }

    setState(() {
      isCorrectAnswer = isCorrect;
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
              speakQuestion();
            },
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CelebrationScreen(
                score: score,
                total: questions.length,
              ),
            ),
          ).then((_) {
            setState(() {
              score = 0;
              coins = 0;
              currentQuestion = 0;
            });
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];

    final buttonColors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.red,
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        title: const Text(
          "🏆 Magic Quiz",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Text(
              "Question ${currentQuestion + 1}/${questions.length}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            LinearProgressIndicator(
              value:
              (currentQuestion + 1) / questions.length,
              minHeight: 12,
              borderRadius: BorderRadius.circular(20),
            ),

            const SizedBox(height: 20),

            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: showResult ? 70 : 0,
              margin: const EdgeInsets.only(bottom: 15),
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
                      ? "✅ Correct!"
                      : "❌ Wrong!",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
                  : null,
            ),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius:
                      BorderRadius.circular(20),
                    ),
                    child: Text(
                      "⭐ $score",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius:
                      BorderRadius.circular(20),
                    ),
                    child: Text(
                      "🪙 $coins",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Colors.deepPurple,
                    Colors.purple,
                  ],
                ),
                borderRadius:
                BorderRadius.circular(25),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: speakQuestion,
                    icon: const Icon(
                      Icons.volume_up,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),

                  Text(
                    question["question"],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            ...(question["options"] as List<String>)
                .asMap()
                .entries
                .map(
                  (entry) {
                int index = entry.key;
                String option = entry.value;

                return Padding(
                  padding:
                  const EdgeInsets.only(bottom: 15),
                  child: SizedBox(
                    width: double.infinity,
                    height: 65,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        buttonColors[index %
                            buttonColors.length],
                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () =>
                          checkAnswer(option),
                      child: Text(
                        option,
                        style: const TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}