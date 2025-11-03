import 'package:flutter/material.dart';
import 'dart:math';

class SecretPortalPage extends StatefulWidget {
  const SecretPortalPage({super.key});

  @override
  State<SecretPortalPage> createState() => _SecretPortalPageState();
}

class _SecretPortalPageState extends State<SecretPortalPage>
    with TickerProviderStateMixin {
  late AnimationController _portalController;
  late AnimationController _environmentController;
  late AnimationController _floatingController;
  
  late Animation<double> _environmentAnimation;
  late Animation<double> _floatingAnimation;
  
  bool _hasEntered = false;
  List<InteractiveObject> _objects = [];
  
  @override
  void initState() {
    super.initState();
    
    _portalController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );
    _environmentController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _floatingController = AnimationController(
      duration: const Duration(milliseconds: 4000),
      vsync: this,
    )..repeat(reverse: true);
    
    _environmentAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _environmentController, curve: Curves.easeOut),
    );
    _floatingAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _floatingController, curve: Curves.easeInOut),
    );
    
    _initializeObjects();
  }

  @override
  void dispose() {
    _portalController.dispose();
    _environmentController.dispose();
    _floatingController.dispose();
    super.dispose();
  }

  void _initializeObjects() {
    _objects = [
      // Spaceships - Science facts
      InteractiveObject(
        position: const Offset(80, 200),
        icon: '🚀',
        title: 'Voyager 1 Spacecraft',
        category: 'Space Science',
        description: 'Launched in 1977, Voyager 1 is now in interstellar space, over 14 billion miles from Earth. It carries a golden record with sounds and images from Earth.',
        treasure: 'Golden Record of Humanity',
        color: Colors.blue,
      ),
      InteractiveObject(
        position: const Offset(300, 150),
        icon: '🛸',
        title: 'Kepler Space Telescope',
        category: 'Exoplanet Discovery',
        description: 'Discovered over 2,600 confirmed exoplanets, including some in the "habitable zone" where liquid water might exist.',
        treasure: 'Map of Distant Worlds',
        color: Colors.cyan,
      ),
      InteractiveObject(
        position: const Offset(150, 350),
        icon: '🛰️',
        title: 'James Webb Telescope',
        category: 'Deep Space Vision',
        description: 'Can see galaxies formed just 400 million years after the Big Bang, essentially looking back in time 13.4 billion years.',
        treasure: 'Vision of the Ancient Universe',
        color: Colors.purple,
      ),
      
      // Historical objects - Filipino history
      InteractiveObject(
        position: const Offset(250, 280),
        icon: '📜',
        title: 'Baybayin Script',
        category: 'Ancient Writing',
        description: 'The pre-colonial writing system of the Philippines. Each character represents a syllable, and it was widely used before Spanish colonization.',
        treasure: 'Ancient Wisdom of Words',
        color: Colors.amber,
      ),
      InteractiveObject(
        position: const Offset(120, 480),
        icon: '⚔️',
        title: 'Kampilan Sword',
        category: 'Warrior Heritage',
        description: 'The traditional sword of Filipino warriors, featuring a distinctive split tip. It symbolized honor, courage, and the protection of family and community.',
        treasure: 'Spirit of the Ancient Warriors',
        color: Colors.red,
      ),
      InteractiveObject(
        position: const Offset(320, 400),
        icon: '🏛️',
        title: 'Dambana Shrine',
        category: 'Spiritual Heritage',
        description: 'Ancient Filipino shrines where ancestors were honored. These sacred spaces connected communities to their spiritual roots and natural environment.',
        treasure: 'Connection to Ancestral Wisdom',
        color: Colors.green,
      ),
      InteractiveObject(
        position: const Offset(200, 120),
        icon: '🗺️',
        title: 'Ancient Trade Routes',
        category: 'Maritime Heritage',
        description: 'Filipino traders sailed throughout Southeast Asia centuries before European explorers, establishing trade networks that connected distant cultures.',
        treasure: 'Network of Ancient Commerce',
        color: Colors.orange,
      ),
      
      // Mini-challenge objects
      InteractiveObject(
        position: const Offset(50, 320),
        icon: '💎',
        title: 'Crystal of Knowledge',
        category: 'Challenge',
        description: 'A mysterious crystal that tests your learning. Answer correctly to unlock hidden treasures of wisdom.',
        treasure: 'Ultimate Knowledge Gem',
        color: Colors.pink,
        isChallenge: true,
        challengeQuestion: 'What connects the stars above and the stories of our ancestors?',
        challengeAnswer: 'Both guide us through darkness and teach us who we are',
      ),
      InteractiveObject(
        position: const Offset(280, 500),
        icon: '🌟',
        title: 'Constellation Portal',
        category: 'Challenge',
        description: 'A portal that connects space and time. Use your knowledge of both cosmos and culture to unlock its secrets.',
        treasure: 'Bridge Between Worlds',
        color: Colors.indigo,
        isChallenge: true,
        challengeQuestion: 'How are Filipino navigators and astronomers similar?',
        challengeAnswer: 'Both use celestial patterns to find their way',
      ),
    ];
  }

  void _enterPortal() {
    setState(() {
      _hasEntered = true;
    });
    _portalController.forward().then((_) {
      _environmentController.forward();
    });
  }

  void _onObjectTap(InteractiveObject object) {
    if (object.isChallenge) {
      _showChallenge(object);
    } else {
      _showObjectDetails(object);
    }
  }

  void _showObjectDetails(InteractiveObject object) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: const Color(0xFF1A1A2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          constraints: const BoxConstraints(maxHeight: 500),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    object.icon,
                    style: const TextStyle(fontSize: 40),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          object.category,
                          style: TextStyle(
                            color: object.color,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          object.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        object.description,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: object.color.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: object.color, width: 2),
                        ),
                        child: Row(
                          children: [
                            const Text('💎', style: TextStyle(fontSize: 24)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Treasure Unlocked:',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    object.treasure,
                                    style: TextStyle(
                                      color: object.color,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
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
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: object.color,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Continue Exploring'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showChallenge(InteractiveObject object) {
    showDialog(
      context: context,
      builder: (context) => ChallengeDialog(
        object: object,
        onSuccess: () {
          Navigator.pop(context);
          _showObjectDetails(object);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000011),
      appBar: _hasEntered ? null : AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Secret Portal',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: _hasEntered
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF1A1A3A),
                    Color(0xFF0D1B2A),
                    Color(0xFF000011),
                  ],
                )
              : const RadialGradient(
                  center: Alignment.center,
                  radius: 1.5,
                  colors: [
                    Color(0xFF2A1A4A),
                    Color(0xFF1A1A3A),
                    Color(0xFF000011),
                  ],
                ),
        ),
        child: _hasEntered ? _buildEnvironment() : _buildPortalEntrance(),
      ),
    );
  }

  Widget _buildPortalEntrance() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            '🌌 Discover the Secret Portal',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          const Text(
            'Enter a hidden universe where space and history merge\nDiscover treasures of knowledge waiting to be found',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 60),
          
          // Portal Visual
          AnimatedBuilder(
            animation: _floatingAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: 0.9 + (_floatingAnimation.value * 0.1),
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.purple.withValues(alpha: 0.8),
                        Colors.blue.withValues(alpha: 0.6),
                        Colors.indigo.withValues(alpha: 0.4),
                        Colors.transparent,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.purple.withValues(alpha: 0.5),
                        blurRadius: 30 + (_floatingAnimation.value * 20),
                        spreadRadius: 10 + (_floatingAnimation.value * 10),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Colors.white.withValues(alpha: 0.9),
                            Colors.cyan.withValues(alpha: 0.7),
                            Colors.purple.withValues(alpha: 0.5),
                          ],
                        ),
                      ),
                      child: const Icon(
                        Icons.auto_awesome,
                        color: Colors.white,
                        size: 50,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          
          const SizedBox(height: 60),
          
          ElevatedButton(
            onPressed: _enterPortal,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: const Text(
              'Enter the Portal',
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnvironment() {
    return AnimatedBuilder(
      animation: _environmentAnimation,
      builder: (context, child) {
        return Stack(
          children: [
            // Background elements
            ...List.generate(20, (index) {
              final random = Random(index);
              return Positioned(
                left: random.nextDouble() * 400,
                top: random.nextDouble() * 600,
                child: Opacity(
                  opacity: 0.3 * _environmentAnimation.value,
                  child: Icon(
                    Icons.star,
                    color: Colors.white,
                    size: 4 + random.nextDouble() * 8,
                  ),
                ),
              );
            }),
            
            // Interactive objects
            ...(_objects.map((object) {
              return AnimatedBuilder(
                animation: _floatingAnimation,
                builder: (context, child) {
                  final floatOffset = sin(_floatingAnimation.value * 2 * pi + object.position.dx) * 5;
                  return Positioned(
                    left: object.position.dx,
                    top: object.position.dy + floatOffset,
                    child: Opacity(
                      opacity: _environmentAnimation.value,
                      child: GestureDetector(
                        onTap: () => _onObjectTap(object),
                        child: Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: object.color.withValues(alpha: 0.2),
                            border: Border.all(color: object.color, width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: object.color.withValues(alpha: 0.5),
                                blurRadius: 15,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              object.icon,
                              style: const TextStyle(fontSize: 24),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            })),
            
            // UI Overlay
            Positioned(
              top: 40,
              left: 20,
              right: 20,
              child: Opacity(
                opacity: _environmentAnimation.value,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white30),
                  ),
                  child: const Column(
                    children: [
                      Text(
                        '🌌 Hidden Learning Universe',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Tap glowing objects to discover treasures of knowledge',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            // Exit button
            Positioned(
              top: 40,
              right: 20,
              child: Opacity(
                opacity: _environmentAnimation.value,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.white, size: 30),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class InteractiveObject {
  final Offset position;
  final String icon;
  final String title;
  final String category;
  final String description;
  final String treasure;
  final Color color;
  final bool isChallenge;
  final String challengeQuestion;
  final String challengeAnswer;

  InteractiveObject({
    required this.position,
    required this.icon,
    required this.title,
    required this.category,
    required this.description,
    required this.treasure,
    required this.color,
    this.isChallenge = false,
    this.challengeQuestion = '',
    this.challengeAnswer = '',
  });
}

class ChallengeDialog extends StatefulWidget {
  final InteractiveObject object;
  final VoidCallback onSuccess;

  const ChallengeDialog({
    super.key,
    required this.object,
    required this.onSuccess,
  });

  @override
  State<ChallengeDialog> createState() => _ChallengeDialogState();
}

class _ChallengeDialogState extends State<ChallengeDialog> {
  final TextEditingController _answerController = TextEditingController();
  bool _showHint = false;

  @override
  void dispose() {
    _answerController.dispose();
    super.dispose();
  }

  void _checkAnswer() {
    final userAnswer = _answerController.text.toLowerCase().trim();
    final correctAnswer = widget.object.challengeAnswer.toLowerCase();
    
    // Simple matching - check if key concepts are present
    final keyWords = correctAnswer.split(' ');
    final userWords = userAnswer.split(' ');
    
    int matches = 0;
    for (String key in keyWords) {
      if (key.length > 3) { // Only check meaningful words
        for (String userWord in userWords) {
          if (userWord.contains(key) || key.contains(userWord)) {
            matches++;
            break;
          }
        }
      }
    }
    
    if (matches >= 2 || userAnswer.contains('guide') || userAnswer.contains('star') || userAnswer.contains('navigate')) {
      widget.onSuccess();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Think about how both use the stars... Try again!'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1A1A2E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(
                  widget.object.icon,
                  style: const TextStyle(fontSize: 40),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Knowledge Challenge',
                        style: TextStyle(
                          color: widget.object.color,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        widget.object.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              widget.object.challengeQuestion,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _answerController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Type your answer here...',
                hintStyle: const TextStyle(color: Colors.white54),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: widget.object.color),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: widget.object.color),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: widget.object.color, width: 2),
                ),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () {
                    setState(() {
                      _showHint = !_showHint;
                    });
                  },
                  child: Text(
                    _showHint ? 'Hide Hint' : 'Show Hint',
                    style: const TextStyle(color: Colors.yellow),
                  ),
                ),
                ElevatedButton(
                  onPressed: _checkAnswer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.object.color,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Submit Answer'),
                ),
              ],
            ),
            if (_showHint) ...[
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.yellow.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.yellow),
                ),
                child: Text(
                  'Hint: Think about how ancient Filipino sailors and modern astronomers both use celestial objects to find their way...',
                  style: const TextStyle(
                    color: Colors.yellow,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}