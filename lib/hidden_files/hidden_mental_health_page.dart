import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'dart:math';
  Widget _buildBreathingExercise() {
    return Center(
      child: Column(
        children: [
          const Text('Inhale deeply...', style: TextStyle(color: Colors.white, fontSize: 16)),
          const SizedBox(height: 10),
          Icon(Icons.circle, color: Colors.blueAccent, size: 40),
          const SizedBox(height: 10),
          const Text('Exhale slowly...', style: TextStyle(color: Colors.white, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildGratitudeJournal() {
    return Center(
      child: Column(
        children: [
          const Text('What are you grateful for today?', style: TextStyle(color: Colors.white, fontSize: 16)),
          const SizedBox(height: 10),
          Icon(Icons.book, color: Colors.amber, size: 40),
        ],
      ),
    );
  }

  Widget _buildAffirmations() {
    return Center(
      child: Column(
        children: [
          const Text('You are strong. You are capable.', style: TextStyle(color: Colors.white, fontSize: 16)),
          const SizedBox(height: 10),
          Icon(Icons.star, color: Colors.purple, size: 40),
        ],
      ),
    );
  }

  Widget _buildMindfulness() {
    return Center(
      child: Column(
        children: [
          const Text('What do you see, hear, and feel right now?', style: TextStyle(color: Colors.white, fontSize: 16)),
          const SizedBox(height: 10),
          Icon(Icons.self_improvement, color: Colors.green, size: 40),
        ],
      ),
    );
  }

  Widget _buildMoodHistory() {
    return Center(
      child: Column(
        children: [
          const Text('Mood history and analytics coming soon!', style: TextStyle(color: Colors.white, fontSize: 16)),
          const SizedBox(height: 10),
          Icon(Icons.emoji_emotions, color: Colors.teal, size: 40),
        ],
      ),
    );
  }
final Random _random = Random();
List<Widget> _buildRandomSparkles() {
  return List.generate(10, (i) {
    final left = _random.nextDouble() * 320 + 20;
    final top = _random.nextDouble() * 500 + 40;
    final size = (_random.nextDouble() * 16 + 8).toInt();
    final opacity = _random.nextDouble() * 0.5 + 0.3;
    return Positioned(
      left: left,
      top: top,
      child: AnimatedOpacity(
        opacity: 0.7,
        duration: Duration(milliseconds: 900 + _random.nextInt(600)),
        child: Container(
          width: size.toDouble(),
          height: size.toDouble(),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                Colors.purpleAccent.withOpacity(opacity),
                Colors.white.withOpacity(opacity * 0.7),
              ],
            ),
          ),
        ),
      ),
    );
  });
}

class HiddenMentalHealthPage extends StatefulWidget {
  const HiddenMentalHealthPage({super.key});

  @override
  State<HiddenMentalHealthPage> createState() => _HiddenMentalHealthPageState();
}

class _HiddenMentalHealthExpertCard {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final Widget content;
  const _HiddenMentalHealthExpertCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.content,
  });
}

class _HiddenMentalHealthPageState extends State<HiddenMentalHealthPage> with SingleTickerProviderStateMixin {
  late PageController _cardController;
  late AnimationController _bgController;
  late Animation<double> _bgAnimation;
  int _currentCard = 0;
  late List<_HiddenMentalHealthExpertCard> _expertCards;

  @override
  void initState() {
    super.initState();
    _cardController = PageController();
    _bgController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat(reverse: true);
    _bgAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _bgController, curve: Curves.easeInOut),
    );
    _initExpertCards();
  }

  void _initExpertCards() {
    _expertCards = [
      _HiddenMentalHealthExpertCard(
        title: 'Mindfulness',
        description: 'Practice being present in the moment.',
        icon: Icons.self_improvement,
        color: Colors.green,
        content: _buildMindfulness(),
      ),
      _HiddenMentalHealthExpertCard(
        title: 'Mood Tracker',
        description: 'Track your mood and see your progress.',
        icon: Icons.emoji_emotions,
        color: Colors.teal,
        content: _buildMoodHistory(),
      ),
      _HiddenMentalHealthExpertCard(
        title: 'Breathing Exercise',
        description: 'Relax with guided breathing.',
        icon: Icons.circle,
        color: Colors.blueAccent,
        content: _buildBreathingExercise(),
      ),
      _HiddenMentalHealthExpertCard(
        title: 'Gratitude Journal',
        description: 'Reflect on what you are grateful for.',
        icon: Icons.book,
        color: Colors.amber,
        content: _buildGratitudeJournal(),
      ),
      _HiddenMentalHealthExpertCard(
        title: 'Affirmations',
        description: 'Positive affirmations for your day.',
        icon: Icons.star,
        color: Colors.purple,
        content: _buildAffirmations(),
      ),
    ];
    _expertCards.shuffle();
  }

  @override
  void dispose() {
    _cardController.dispose();
    _bgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedBuilder(
        animation: _bgAnimation,
        builder: (context, child) {
          return Stack(
            children: [
              ..._buildRandomSparkles(),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color.lerp(Colors.deepPurple, Colors.blue, _bgAnimation.value)!,
                        Color.lerp(Colors.amber, Colors.pink, _bgAnimation.value)!,
                        Color.lerp(Colors.indigo, Colors.cyan, _bgAnimation.value)!,
                      ],
                    ),
                  ),
                  child: SafeArea(
                    child: Column(
                      children: [
                        Shimmer.fromColors(
                          baseColor: Colors.purple,
                          highlightColor: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 18.0),
                            child: Center(
                              child: Text(
                                '🧠 Mental Health Expert',
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.1,
                                  color: Colors.purple,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: PageView.builder(
                            controller: _cardController,
                            itemCount: _expertCards.length,
                            onPageChanged: (i) => setState(() => _currentCard = i),
                            itemBuilder: (context, i) {
                              final card = _expertCards[i];
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 600),
                                curve: Curves.easeInOut,
                                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [card.color.withOpacity(0.7), Colors.black.withOpacity(0.7)],
                                  ),
                                  borderRadius: BorderRadius.circular(30),
                                  boxShadow: [
                                    BoxShadow(
                                      color: card.color.withOpacity(0.3),
                                      blurRadius: 18,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(card.icon, color: card.color, size: 48),
                                    const SizedBox(height: 18),
                                    Text(
                                      card.title,
                                      style: TextStyle(
                                        color: card.color,
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      card.description,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 18),
                                    card.content,
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(_expertCards.length, (i) {
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: _currentCard == i ? 18 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: _currentCard == i ? Colors.white : Colors.white24,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
