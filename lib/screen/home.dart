
import 'package:flutter/material.dart';
import 'package:flutter_app/components/block.dart';
import 'package:flutter_app/components/mood_selector.dart';

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final void Function() onToggleTheme;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  void doSomething() {
    print("Ronaldo Profile");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: doSomething,
          icon: const Icon(Icons.menu),
        ),
        backgroundColor: Colors.blue,
        title: const Text("Ronaldo Profile"),
        actions: [
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: onToggleTheme,
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Ronaldo's picture
              ClipOval(
                child: Image.asset(
                  'assets/images/ronaldo.png',
                  width: 180,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 10),

              // Name
              const Text(
                "Cristiano Ronaldo",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
              ),

              const SizedBox(height: 8),

              // Footballer badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.sports_soccer,
                      size: 17,
                      color: Colors.yellow,
                    ),
                    SizedBox(width: 4),
                    Text(
                      "Professional Footballer",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Mood selector
              const MoodSelector(),

              const SizedBox(height: 30),

              // Ronaldo's achievements
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    Block(
                      "Ballon d'Or",
                      "assets/images/ronaldo.png",
                      colour: Colors.yellow,
                      number: 5,
                    ),
                    Block(
                      "Champions League",
                      "assets/images/ronaldo.png",
                      colour: Colors.green,
                      number: 5,
                    ),
                    Block(
                      "European Championship",
                      "assets/images/ronaldo.png",
                      colour: Colors.blue,
                      number: 1,
                    ),
                    Block(
                      "Jersey Number",
                      "assets/images/ronaldo.png",
                      colour: Colors.purpleAccent,
                      number: 7,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
