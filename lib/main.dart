
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  void doSomething() {
    print("Profile");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: doSomething,
            icon: const Icon(Icons.menu),
          ),
          backgroundColor: Colors.blue,
          title: const Text("Ronaldo Profile"),
        ),

        body: Center(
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
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Short biography
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  "Cristiano Ronaldo is a Portuguese footballer "
                  "known for his incredible skills, speed, and "
                  "goal-scoring ability. He is one of the greatest "
                  "football players in history.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),

              const SizedBox(height: 30),

              // Information cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.yellowAccent,
                      ),
                      child: const Column(
                        children: [
                          Icon(Icons.flag, size: 30),
                          SizedBox(height: 10),
                          Text("Portugal"),
                          Text("Country"),
                        ],
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.purpleAccent,
                      ),
                      child: const Column(
                        children: [
                          Icon(Icons.sports_soccer, size: 30),
                          SizedBox(height: 10),
                          Text("Football"),
                          Text("Sport"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
