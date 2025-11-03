import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class MindPalacePage extends StatefulWidget {
  const MindPalacePage({super.key});

  @override
  State<MindPalacePage> createState() => _MindPalacePageState();
}

class _MindPalacePageState extends State<MindPalacePage> {
  int currentPuzzleIndex = 0;

  final List<Map<String, dynamic>> puzzles = [
    {
      'type': 'riddle',
      'question':
          'I am invisible but affect your mood. I can be positive or negative. What am I?',
      'answer': 'mindset',
      'hint': 'Think about something that shapes how you see the world',
    },
    {
      'type': 'math',
      'question':
          'If you practice gratitude for 5 minutes every day for a week, how many minutes total?',
      'answer': '35',
      'hint': '5 minutes × 7 days',
    },
    {
      'type': 'logic',
      'question': 'What grows stronger when shared and lighter when divided?',
      'answer': 'happiness',
      'hint': 'Think about emotions and human connections',
    },
    {
      'type': 'pattern',
      'question': 'Complete the sequence: Stress → Breathe → Calm → ? → Peace',
      'answer': 'relax',
      'hint': 'What comes after being calm?',
    },
    {
      'type': 'wordplay',
      'question':
          'Rearrange TIMER to find something that helps with mental health.',
      'answer': 'merit',
      'hint': 'Think about self-worth and recognition',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: const Text('Mind Palace'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple.shade600, Colors.purple.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                children: [
                  Icon(Icons.psychology, size: 60, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'Welcome to Mind Palace',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Challenge your mind with puzzles and riddles 🧩',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Progress Section
            Consumer<SettingsProvider>(
              builder: (context, settings, child) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Puzzle Progress',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        LinearProgressIndicator(
                          value: settings.completedPuzzles.length / 3.0,
                          backgroundColor: Colors.grey.shade300,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.purple,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Completed: ${settings.completedPuzzles.length}/3 puzzles',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Current Puzzle Section
            Consumer<SettingsProvider>(
              builder: (context, settings, child) {
                if (settings.completedPuzzles.length >= 3) {
                  return _buildCompletionMessage();
                }
                return _buildCurrentPuzzle();
              },
            ),
            const SizedBox(height: 20),

            // Puzzle Categories
            const Text(
              'Puzzle Categories',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            _buildCategoryCard(
              'Logic Puzzles',
              'Test your reasoning skills',
              Icons.lightbulb_outline,
              Colors.orange,
              () => _showCategoryPuzzles(context, 'logic'),
            ),

            _buildCategoryCard(
              'Math Challenges',
              'Exercise your numerical thinking',
              Icons.calculate,
              Colors.blue,
              () => _showCategoryPuzzles(context, 'math'),
            ),

            _buildCategoryCard(
              'Word Games',
              'Play with language and vocabulary',
              Icons.text_fields,
              Colors.green,
              () => _showCategoryPuzzles(context, 'wordplay'),
            ),

            _buildCategoryCard(
              'Riddles & Mysteries',
              'Solve enigmatic questions',
              Icons.help_outline,
              Colors.red,
              () => _showCategoryPuzzles(context, 'riddle'),
            ),

            const SizedBox(height: 20),

            // Brain Training Tips
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '🧠 Brain Training Tips',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildTipItem('Take breaks between difficult puzzles'),
                    _buildTipItem('Don\'t rush - thinking time is valuable'),
                    _buildTipItem('Try different approaches to problems'),
                    _buildTipItem('Learn from mistakes and wrong answers'),
                    _buildTipItem(
                      'Practice regularly to improve cognitive skills',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompletionMessage() {
    return Card(
      color: Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.celebration, size: 60, color: Colors.green),
            const SizedBox(height: 10),
            const Text(
              'Congratulations!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'You\'ve completed all required puzzles and unlocked the Mind Palace!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () => _resetPuzzles(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
              ),
              child: const Text('Try More Puzzles'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentPuzzle() {
    final puzzle = puzzles[currentPuzzleIndex];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(_getPuzzleIcon(puzzle['type']), color: Colors.purple),
                const SizedBox(width: 8),
                Text(
                  'Current Puzzle - ${_getPuzzleTypeName(puzzle['type'])}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              puzzle['question'],
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 15),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Your Answer',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.edit),
              ),
              onSubmitted: (answer) =>
                  _checkAnswer(context, answer.toLowerCase().trim()),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                TextButton.icon(
                  onPressed: () => _showHint(context, puzzle['hint']),
                  icon: const Icon(Icons.help_outline),
                  label: const Text('Hint'),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () => _skipPuzzle(context),
                  child: const Text('Skip'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(
    String title,
    String description,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }

  Widget _buildTipItem(String tip) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Expanded(child: Text(tip, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  IconData _getPuzzleIcon(String type) {
    switch (type) {
      case 'riddle':
        return Icons.help_outline;
      case 'math':
        return Icons.calculate;
      case 'logic':
        return Icons.lightbulb_outline;
      case 'pattern':
        return Icons.pattern;
      case 'wordplay':
        return Icons.text_fields;
      default:
        return Icons.psychology;
    }
  }

  String _getPuzzleTypeName(String type) {
    switch (type) {
      case 'riddle':
        return 'Riddle';
      case 'math':
        return 'Math Challenge';
      case 'logic':
        return 'Logic Puzzle';
      case 'pattern':
        return 'Pattern Recognition';
      case 'wordplay':
        return 'Word Game';
      default:
        return 'Puzzle';
    }
  }

  void _checkAnswer(BuildContext context, String answer) {
    final settings = Provider.of<SettingsProvider>(context, listen: false);
    final puzzle = puzzles[currentPuzzleIndex];

    if (answer == puzzle['answer']) {
      settings.completePuzzle('puzzle_${currentPuzzleIndex + 1}');

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('🎉 Correct!'),
          content: const Text('Well done! You solved the puzzle correctly.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _nextPuzzle();
              },
              child: const Text('Next Puzzle'),
            ),
          ],
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('🤔 Try Again'),
          content: Text(
            'Not quite right. The correct answer was: ${puzzle['answer']}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _nextPuzzle();
              },
              child: const Text('Continue'),
            ),
          ],
        ),
      );
    }
  }

  void _showHint(BuildContext context, String hint) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('💡 Hint'),
        content: Text(hint),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  void _skipPuzzle(BuildContext context) {
    final puzzle = puzzles[currentPuzzleIndex];
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Skip Puzzle'),
        content: Text(
          'The answer was: ${puzzle['answer']}\n\nWould you like to continue to the next puzzle?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _nextPuzzle();
            },
            child: const Text('Next Puzzle'),
          ),
        ],
      ),
    );
  }

  void _nextPuzzle() {
    setState(() {
      currentPuzzleIndex = (currentPuzzleIndex + 1) % puzzles.length;
    });
  }

  void _resetPuzzles(BuildContext context) {
    setState(() {
      currentPuzzleIndex = 0;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Puzzles reset! Try solving them again.'),
        backgroundColor: Colors.purple,
      ),
    );
  }

  void _showCategoryPuzzles(BuildContext context, String category) {
    final categoryPuzzles = puzzles
        .where((p) => p['type'] == category)
        .toList();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${_getPuzzleTypeName(category)} Puzzles'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: categoryPuzzles.map((puzzle) {
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(puzzle['question']),
                ),
              );
            }).toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
