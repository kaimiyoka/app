import 'package:flutter/material.dart';
import 'dart:math';

class ConstellationStoriesPage extends StatefulWidget {
  const ConstellationStoriesPage({super.key});

  @override
  State<ConstellationStoriesPage> createState() => _ConstellationStoriesPageState();
}

class _ConstellationStoriesPageState extends State<ConstellationStoriesPage>
    with TickerProviderStateMixin {
  late AnimationController _starTwinkleController;
  late AnimationController _connectionController;
  
  List<StarPoint> stars = [];
  List<int> connectedStars = [];
  String currentConstellation = '';
  bool isCompleted = false;
  
  final Map<String, ConstellationData> constellations = {
    'Ursa Major': ConstellationData(
      name: 'Ursa Major (The Great Bear)',
      pattern: [0, 1, 2, 3, 4, 5, 6],
      story: 'In Greek mythology, this represents Callisto, who was transformed into a bear. Filipino sailors called this "Balatik" - the belt of the great hunter.',
      fact: 'The Big Dipper is part of Ursa Major. Its stars are 79 to 124 light-years away from Earth.',
      quiz: {
        'question': 'What did Filipino sailors call Ursa Major?',
        'answers': ['Balatik', 'Bituin', 'Buwaya', 'Bangka'],
        'correct': 0,
      },
      icon: '🐻',
      color: Colors.blue,
    ),
    'Orion': ConstellationData(
      name: 'Orion (The Hunter)',
      pattern: [7, 8, 9, 10, 11, 12, 13],
      story: 'The mighty hunter of Greek mythology. In Philippine folklore, this represents "Mga Tatlong Maria" (Three Marys) - three sisters who guide fishermen home.',
      fact: 'Orion\'s belt consists of three bright stars: Alnitak, Alnilam, and Mintaka. The Orion Nebula is a stellar nursery where new stars are born.',
      quiz: {
        'question': 'How many main stars form Orion\'s belt?',
        'answers': ['Two', 'Three', 'Four', 'Five'],
        'correct': 1,
      },
      icon: '🏹',
      color: Colors.orange,
    ),
    'Cassiopeia': ConstellationData(
      name: 'Cassiopeia (The Queen)',
      pattern: [14, 15, 16, 17, 18],
      story: 'The vain queen who boasted about her beauty. Filipino ancestors saw this as "Tupig" - a rice cake pattern that reminded them of home during long sea voyages.',
      fact: 'Cassiopeia is easily recognizable by its W shape. It\'s circumpolar in northern latitudes, meaning it never sets below the horizon.',
      quiz: {
        'question': 'What shape does Cassiopeia form in the sky?',
        'answers': ['M shape', 'W shape', 'L shape', 'V shape'],
        'correct': 1,
      },
      icon: '👑',
      color: Colors.purple,
    ),
  };
  
  @override
  void initState() {
    super.initState();
    _starTwinkleController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);
    
    _connectionController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    
    _generateStars();
  }

  @override
  void dispose() {
    _starTwinkleController.dispose();
    _connectionController.dispose();
    super.dispose();
  }

  void _generateStars() {
    final random = Random();
    stars.clear();
    
    // Generate stars for Ursa Major (Big Dipper)
    stars.addAll([
      StarPoint(offset: const Offset(100, 150), brightness: 0.9),
      StarPoint(offset: const Offset(130, 120), brightness: 0.8),
      StarPoint(offset: const Offset(170, 110), brightness: 0.9),
      StarPoint(offset: const Offset(210, 120), brightness: 0.7),
      StarPoint(offset: const Offset(240, 140), brightness: 0.8),
      StarPoint(offset: const Offset(200, 180), brightness: 0.6),
      StarPoint(offset: const Offset(160, 170), brightness: 0.7),
    ]);
    
    // Generate stars for Orion
    stars.addAll([
      StarPoint(offset: const Offset(300, 200), brightness: 0.9), // Betelgeuse
      StarPoint(offset: const Offset(350, 180), brightness: 0.8), // Bellatrix
      StarPoint(offset: const Offset(320, 240), brightness: 0.9), // Alnitak
      StarPoint(offset: const Offset(340, 250), brightness: 0.9), // Alnilam
      StarPoint(offset: const Offset(360, 260), brightness: 0.9), // Mintaka
      StarPoint(offset: const Offset(320, 300), brightness: 0.8), // Saiph
      StarPoint(offset: const Offset(380, 320), brightness: 0.9), // Rigel
    ]);
    
    // Generate stars for Cassiopeia
    stars.addAll([
      StarPoint(offset: const Offset(80, 300), brightness: 0.8),
      StarPoint(offset: const Offset(110, 280), brightness: 0.9),
      StarPoint(offset: const Offset(140, 300), brightness: 0.8),
      StarPoint(offset: const Offset(170, 275), brightness: 0.7),
      StarPoint(offset: const Offset(200, 295), brightness: 0.8),
    ]);
    
    // Add random background stars
    for (int i = 0; i < 30; i++) {
      stars.add(StarPoint(
        offset: Offset(
          random.nextDouble() * 400,
          random.nextDouble() * 500 + 100,
        ),
        brightness: 0.1 + random.nextDouble() * 0.4,
        isBackground: true,
      ));
    }
  }

  void _onStarTap(int index) {
    if (isCompleted) return;
    
    setState(() {
      if (connectedStars.contains(index)) {
        connectedStars.remove(index);
      } else {
        connectedStars.add(index);
        _checkConstellation();
      }
    });
  }

  void _checkConstellation() {
    for (String name in constellations.keys) {
      final constellation = constellations[name]!;
      if (_listsEqual(connectedStars, constellation.pattern)) {
        setState(() {
          currentConstellation = name;
          isCompleted = true;
        });
        _connectionController.forward();
        _showConstellationStory(constellation);
        break;
      }
    }
  }

  bool _listsEqual(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (!b.contains(a[i])) return false;
    }
    return true;
  }

  void _showConstellationStory(ConstellationData constellation) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => ConstellationDialog(
        constellation: constellation,
        onClose: _reset,
      ),
    );
  }

  void _reset() {
    setState(() {
      connectedStars.clear();
      currentConstellation = '';
      isCompleted = false;
    });
    _connectionController.reset();
    Navigator.pop(context);
  }

  void _showHint() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text(
          '✨ Constellation Guide',
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Find these patterns:',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 15),
            ...constellations.entries.map((entry) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Text(
                    entry.value.icon,
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      entry.key,
                      style: TextStyle(
                        color: entry.value.color,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 15),
            const Text(
              'Tap stars to connect them and form constellations!',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!', style: TextStyle(color: Colors.blue)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000011),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Constellation Stories',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.white),
            onPressed: _showHint,
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 2.0,
            colors: [
              Color(0xFF000033),
              Color(0xFF000011),
              Color(0xFF000000),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Background stars twinkling
            ...stars.asMap().entries.map((entry) {
              final index = entry.key;
              final star = entry.value;
              
              return AnimatedBuilder(
                animation: _starTwinkleController,
                builder: (context, child) {
                  final twinkle = star.isBackground
                      ? 0.3 + (_starTwinkleController.value * 0.7)
                      : 1.0;
                  
                  return Positioned(
                    left: star.offset.dx,
                    top: star.offset.dy,
                    child: GestureDetector(
                      onTap: star.isBackground ? null : () => _onStarTap(index),
                      child: Container(
                        width: star.isBackground ? 4 : 12,
                        height: star.isBackground ? 4 : 12,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: connectedStars.contains(index)
                              ? Colors.yellow
                              : Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: connectedStars.contains(index)
                                  ? Colors.yellow.withValues(alpha: 0.8)
                                  : Colors.white.withValues(alpha: star.brightness * twinkle),
                              blurRadius: star.isBackground ? 2 : 8,
                              spreadRadius: star.isBackground ? 0 : 2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
            
            // Constellation lines
            if (connectedStars.length > 1)
              CustomPaint(
                size: Size.infinite,
                painter: ConstellationPainter(
                  stars: stars,
                  connectedStars: connectedStars,
                  animation: _connectionController,
                ),
              ),
            
            // UI Overlay
            Positioned(
              top: 20,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white30),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '⭐ Connect the Stars',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isCompleted
                          ? 'Constellation Found: $currentConstellation'
                          : 'Tap stars to form constellation patterns',
                      style: TextStyle(
                        color: isCompleted ? Colors.green : Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    if (connectedStars.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Connected: ${connectedStars.length} stars',
                        style: const TextStyle(
                          color: Colors.cyan,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            
            // Reset button
            if (connectedStars.isNotEmpty)
              Positioned(
                bottom: 40,
                right: 20,
                child: FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      connectedStars.clear();
                      isCompleted = false;
                      currentConstellation = '';
                    });
                    _connectionController.reset();
                  },
                  backgroundColor: Colors.red,
                  child: const Icon(Icons.clear, color: Colors.white),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class StarPoint {
  final Offset offset;
  final double brightness;
  final bool isBackground;

  StarPoint({
    required this.offset,
    required this.brightness,
    this.isBackground = false,
  });
}

class ConstellationData {
  final String name;
  final List<int> pattern;
  final String story;
  final String fact;
  final Map<String, dynamic> quiz;
  final String icon;
  final Color color;

  ConstellationData({
    required this.name,
    required this.pattern,
    required this.story,
    required this.fact,
    required this.quiz,
    required this.icon,
    required this.color,
  });
}

class ConstellationPainter extends CustomPainter {
  final List<StarPoint> stars;
  final List<int> connectedStars;
  final Animation<double> animation;

  ConstellationPainter({
    required this.stars,
    required this.connectedStars,
    required this.animation,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (connectedStars.length < 2) return;

    final paint = Paint()
      ..color = Colors.yellow.withValues(alpha: 0.8)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < connectedStars.length - 1; i++) {
      final startStar = stars[connectedStars[i]];
      final endStar = stars[connectedStars[i + 1]];
      
      canvas.drawLine(
        Offset(startStar.offset.dx + 6, startStar.offset.dy + 6),
        Offset(endStar.offset.dx + 6, endStar.offset.dy + 6),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class ConstellationDialog extends StatefulWidget {
  final ConstellationData constellation;
  final VoidCallback onClose;

  const ConstellationDialog({
    super.key,
    required this.constellation,
    required this.onClose,
  });

  @override
  State<ConstellationDialog> createState() => _ConstellationDialogState();
}

class _ConstellationDialogState extends State<ConstellationDialog> {
  int currentPage = 0;
  int? selectedAnswer;
  bool showResult = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1A1A2E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        constraints: const BoxConstraints(maxHeight: 600),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              children: [
                Text(
                  widget.constellation.icon,
                  style: const TextStyle(fontSize: 40),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    widget.constellation.name,
                    style: TextStyle(
                      color: widget.constellation.color,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Content based on current page
            Expanded(
              child: SingleChildScrollView(
                child: currentPage == 0 ? _buildStoryPage() : _buildQuizPage(),
              ),
            ),
            
            // Navigation
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (currentPage > 0)
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        currentPage = 0;
                        selectedAnswer = null;
                        showResult = false;
                      });
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                    child: const Text('Story'),
                  ),
                if (currentPage == 0)
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        currentPage = 1;
                      });
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    child: const Text('Take Quiz'),
                  ),
                ElevatedButton(
                  onPressed: widget.onClose,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text('Continue'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoryPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '📖 Story',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        Text(
          widget.constellation.story,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          '🔬 Scientific Fact',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        Text(
          widget.constellation.fact,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildQuizPage() {
    final quiz = widget.constellation.quiz;
    
    if (!showResult) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '🧠 Knowledge Check',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            quiz['question'],
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          ...List.generate(
            (quiz['answers'] as List<String>).length,
            (index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        selectedAnswer = index;
                        showResult = true;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade700,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(quiz['answers'][index]),
                  ),
                ),
              );
            },
          ),
        ],
      );
    } else {
      final isCorrect = selectedAnswer == quiz['correct'];
      return Column(
        children: [
          Icon(
            isCorrect ? Icons.check_circle : Icons.cancel,
            size: 60,
            color: isCorrect ? Colors.green : Colors.red,
          ),
          const SizedBox(height: 15),
          Text(
            isCorrect ? 'Excellent! ⭐' : 'Good try! 🌟',
            style: TextStyle(
              color: isCorrect ? Colors.green : Colors.orange,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            'Correct answer: ${quiz['answers'][quiz['correct']]}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      );
    }
  }
}