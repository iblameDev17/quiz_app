import 'package:flutter/material.dart';

class AlphabetLessonScreen extends StatelessWidget {
  // Map of letters to their corresponding symbols (emojis)
  final Map<String, String> letterSymbols = {
    'A': '🍎', // Apple
    'B': '🐻', // Bear
    'C': '🐱', // Cat
    'D': '🐶', // Dog
    'E': '🐘', // Elephant
    'F': '🐟', // Fish
    'G': '🦒', // Giraffe
    'H': '🏠', // House
    'I': '🧊', // Ice
    'J': '🦒', // Jaguar (using giraffe as placeholder)
    'K': '🦘', // Kangaroo
    'L': '🦁', // Lion
    'M': '🐒', // Monkey
    'N': '🦏', // Rhinoceros (placeholder)
    'O': '🦉', // Owl
    'P': '🐼', // Panda
    'Q': '🦆', // Duck (placeholder)
    'R': '🐰', // Rabbit
    'S': '🐍', // Snake
    'T': '🐯', // Tiger
    'U': '🦄', // Unicorn
    'V': '🦇', // Bat (placeholder)
    'W': '🐺', // Wolf
    'X': '❌', // X mark
    'Y': '🟡', // Yellow circle
    'Z': '🦓', // Zebra
  };

  // Map of letters to their spelling words
  final Map<String, String> letterSpellings = {
    'A': 'Apple',
    'B': 'Bear',
    'C': 'Cat',
    'D': 'Dog',
    'E': 'Elephant',
    'F': 'Fish',
    'G': 'Giraffe',
    'H': 'House',
    'I': 'Ice',
    'J': 'Jaguar',
    'K': 'Kangaroo',
    'L': 'Lion',
    'M': 'Monkey',
    'N': 'Rhinoceros',
    'O': 'Owl',
    'P': 'Panda',
    'Q': 'Duck',
    'R': 'Rabbit',
    'S': 'Snake',
    'T': 'Tiger',
    'U': 'Unicorn',
    'V': 'Bat',
    'W': 'Wolf',
    'X': 'Cross',
    'Y': 'Yellow',
    'Z': 'Zebra',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Learn ',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              TextSpan(
                text: 'Alphabets',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFFEB3B),
                ),
              ),
            ],
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 4,
          childAspectRatio: 0.5, // Make cells taller to fit three elements
          children: List.generate(26, (index) {
            String letter = String.fromCharCode(65 + index); // A to Z
            String symbol = letterSymbols[letter] ?? '❓'; // Default to question mark if not found
            String spelling = letterSpellings[letter] ?? 'Unknown';
            return Card(
              color: Color(0xFF4FC3F7), // Light Blue
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      letter,
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      symbol,
                      style: TextStyle(fontSize: 20),
                    ),
                    Text(
                      spelling,
                      style: TextStyle(fontSize: 14, color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}