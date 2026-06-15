import 'package:flutter/material.dart';
import 'learn_screen.dart';
import 'animals_screen.dart';
import 'fruits_screen.dart';
import 'shapes_screen.dart';
import 'parent_login_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Colors.deepPurple,
                    Colors.purple,
                  ],
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "👋 Hello Kid!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Let's Learn & Play!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.monetization_on,
                    color: Colors.white,
                    size: 40,
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Coins",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
              Text(
                "120 🪙",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "📚 Continue Learning",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              children: [

                CategoryCard(
                  "Alphabet",
                  Icons.abc,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AlphabetScreen(),
                      ),
                    );
                  },
                ),

                CategoryCard(
                  "Numbers",
                  Icons.numbers,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const NumbersScreen(),
                      ),
                    );
                  },
                ),

                CategoryCard(
                  "Colors",
                  Icons.palette,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ColorsScreen(),
                      ),
                    );
                  },
                ),

                CategoryCard(
                  "Animals",
                  Icons.pets,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AnimalsScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              "🔥 Popular Activities",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              children: [

                CategoryCard(
                  "Shapes",
                  Icons.category,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ShapesScreen(),
                      ),
                    );
                  },
                ),

                CategoryCard(
                  "Fruits",
                  Icons.apple,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FruitsScreen(),
                      ),
                    );
                  },
                ),

                const CategoryCard(
                  "Quiz",
                  Icons.quiz,
                ),

                CategoryCard(
                  "Parents",
                  Icons.family_restroom,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ParentLoginScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback? onTap;

  const CategoryCard(
      this.title,
      this.icon, {
        super.key,
        this.onTap,
      });

  Color getCardColor() {
    switch (title) {
      case "Alphabet":
        return Colors.deepPurple;
      case "Numbers":
        return Colors.blue;
      case "Colors":
        return Colors.orange;
      case "Animals":
        return Colors.green;
      case "Shapes":
        return Colors.red;
      case "Fruits":
        return Colors.pink;
      case "Quiz":
        return Colors.teal;
      default:
        return Colors.indigo;
    }
  }

  String getSubtitle() {
    switch (title) {
      case "Alphabet":
        return "Learn A-Z";
      case "Numbers":
        return "Count 1-100";
      case "Colors":
        return "Color Fun";
      case "Animals":
        return "Animal World";
      case "Shapes":
        return "Shape Learning";
      case "Fruits":
        return "Fruit Names";
      case "Quiz":
        return "Play & Learn";
      default:
        return "Kids Learning";
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: getCardColor(),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: getCardColor().withOpacity(0.35),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 55,
                color: Colors.white,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                getSubtitle(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}