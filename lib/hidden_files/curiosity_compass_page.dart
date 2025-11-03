import 'package:flutter/material.dart';
import 'dart:math';

class CuriosityCompassPage extends StatefulWidget {
  const CuriosityCompassPage({super.key});

  @override
  State<CuriosityCompassPage> createState() => _CuriosityCompassPageState();
}

class _CuriosityCompassPageState extends State<CuriosityCompassPage>
    with TickerProviderStateMixin {
  late AnimationController _compassController;
  late AnimationController _needleController;
  late Animation<double> _compassRotation;
  late Animation<double> _needleRotation;
  
  String _currentDestination = '';
  String _destinationType = '';
  bool _isSpinning = false;
  double _needleAngle = 0;
  
  final List<Map<String, dynamic>> _galaxyDestinations = [
    {
      'name': 'The Andromeda Galaxy',
      'description': 'Our nearest major galactic neighbor, containing over one trillion stars. In 4.5 billion years, it will collide with the Milky Way in a cosmic dance of creation.',
      'quiz': 'How far away is the Andromeda Galaxy?',
      'answers': ['2.5 million light-years', '10 million light-years', '100,000 light-years', '1 billion light-years'],
      'correct': 0,
      'icon': '🌌',
      'color': Colors.purple,
    },
    {
      'name': 'The Orion Nebula',
      'description': 'A stellar nursery where new stars are born. This cosmic cloud is visible to the naked eye and contains enough material to create thousands of new stars.',
      'quiz': 'What is the Orion Nebula primarily known for?',
      'answers': ['Star destruction', 'Star formation', 'Black holes', 'Planet creation'],
      'correct': 1,
      'icon': '⭐',
      'color': Colors.blue,
    },
    {
      'name': 'Saturn\'s Rings',
      'description': 'Made of countless ice and rock particles, some as small as grains of sand, others as large as mountains. The rings are surprisingly thin - only about 30 feet thick!',
      'quiz': 'What are Saturn\'s rings primarily made of?',
      'answers': ['Gas and dust', 'Ice and rock', 'Metal particles', 'Pure energy'],
      'correct': 1,
      'icon': '🪐',
      'color': Colors.amber,
    },
    {
      'name': 'The International Space Station',
      'description': 'A laboratory in space where astronauts from different countries work together. It travels at 17,500 mph and orbits Earth every 90 minutes.',
      'quiz': 'How fast does the ISS travel?',
      'answers': ['5,000 mph', '17,500 mph', '25,000 mph', '50,000 mph'],
      'correct': 1,
      'icon': '🛰️',
      'color': Colors.green,
    },
  ];
  
  final List<Map<String, dynamic>> _filipinoDestinations = [
    {
      'name': 'The Legend of Maria Makiling',
      'description': 'A mountain goddess who protected the people of Laguna. She taught them about herbal medicine and sustainable living, showing that nature and humanity can live in harmony.',
      'quiz': 'What did Maria Makiling teach the people?',
      'answers': ['Warfare tactics', 'Herbal medicine', 'Mining techniques', 'Ship building'],
      'correct': 1,
      'icon': '🏔️',
      'color': Colors.green,
    },
    {
      'name': 'The Galleon Trade Route',
      'description': 'For 250 years, galleons sailed between Manila and Acapulco, creating the first global trade route. Filipino sailors navigated vast oceans using only the stars.',
      'quiz': 'How long did the Galleon Trade last?',
      'answers': ['100 years', '250 years', '400 years', '50 years'],
      'correct': 1,
      'icon': '⛵',
      'color': Colors.blue,
    },
    {
      'name': 'The Code of Kalantiaw',
      'description': 'Ancient Filipino laws that emphasized justice, community harmony, and respect for elders. Though its authenticity is debated, it reflects Filipino values of fairness and social responsibility.',
      'quiz': 'What did the Code of Kalantiaw emphasize?',
      'answers': ['Individual wealth', 'Military power', 'Community harmony', 'Territorial expansion'],
      'correct': 2,
      'icon': '⚖️',
      'color': Colors.purple,
    },
    {
      'name': 'The Chocolate Hills of Bohol',
      'description': 'Over 1,700 cone-shaped hills that turn brown during dry season, resembling chocolate drops. Legend says they were formed from the tears of a giant who lost his beloved.',
      'quiz': 'How many Chocolate Hills are there approximately?',
      'answers': ['500', '1,000', '1,700', '3,000'],
      'correct': 2,
      'icon': '🏝️',
      'color': Colors.brown,
    },
  ];

  @override
  void initState() {
    super.initState();
    _compassController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );
    _needleController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _compassRotation = Tween<double>(begin: 0.0, end: 2 * pi).animate(
      CurvedAnimation(parent: _compassController, curve: Curves.easeInOut),
    );
    _needleRotation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _needleController, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _compassController.dispose();
    _needleController.dispose();
    super.dispose();
  }

  void _spinCompass() {
    if (_isSpinning) return;
    
    setState(() {
      _isSpinning = true;
      _currentDestination = '';
      _destinationType = '';
    });
    
    _compassController.repeat();
    
    // After spinning, determine destination
    Future.delayed(const Duration(milliseconds: 3000), () {
      _compassController.stop();
      _selectDestination();
    });
  }

  void _selectDestination() {
    final random = Random();
    final isGalaxy = random.nextBool();
    final destinations = isGalaxy ? _galaxyDestinations : _filipinoDestinations;
    final selectedDestination = destinations[random.nextInt(destinations.length)];
    
    // Calculate needle angle based on destination
    final angle = random.nextDouble() * 2 * pi;
    
    setState(() {
      _currentDestination = selectedDestination['name'];
      _destinationType = isGalaxy ? 'Galaxy Discovery' : 'Filipino Heritage';
      _needleAngle = angle;
      _isSpinning = false;
    });
    
    _needleController.forward().then((_) {
      _showDestinationDetails(selectedDestination, isGalaxy);
    });
  }

  void _showDestinationDetails(Map<String, dynamic> destination, bool isGalaxy) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => DestinationDialog(
        destination: destination,
        isGalaxy: isGalaxy,
        onClose: () {
          Navigator.pop(context);
          _reset();
        },
      ),
    );
  }

  void _reset() {
    setState(() {
      _currentDestination = '';
      _destinationType = '';
      _needleAngle = 0;
    });
    _compassController.reset();
    _needleController.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Curiosity Compass',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.0,
            colors: [
              Color(0xFF1B1B3A),
              Color(0xFF0A0E27),
              Color(0xFF000000),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '🧭 Follow Your Curiosity',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Let the compass guide you to\nhidden knowledge and wonder',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 60),
                
                // Compass
                SizedBox(
                  width: 300,
                  height: 300,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Compass Base
                      AnimatedBuilder(
                        animation: _compassRotation,
                        builder: (context, child) {
                          return Transform.rotate(
                            angle: _isSpinning ? _compassRotation.value : 0,
                            child: Container(
                              width: 280,
                              height: 280,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const RadialGradient(
                                  colors: [
                                    Color(0xFF2C3E50),
                                    Color(0xFF34495E),
                                    Color(0xFF1A252F),
                                  ],
                                ),
                                border: Border.all(color: Colors.white, width: 3),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.cyan.withValues(alpha: 0.3),
                                    blurRadius: 20,
                                    spreadRadius: 5,
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  // Compass Points
                                  Positioned(
                                    top: 10,
                                    left: 0,
                                    right: 0,
                                    child: const Text(
                                      'N',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    right: 10,
                                    top: 0,
                                    bottom: 0,
                                    child: const Center(
                                      child: Text(
                                        'E',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 10,
                                    left: 0,
                                    right: 0,
                                    child: const Text(
                                      'S',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 10,
                                    top: 0,
                                    bottom: 0,
                                    child: const Center(
                                      child: Text(
                                        'W',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Compass markings
                                  ...List.generate(12, (index) {
                                    final angle = (index * 30) * pi / 180;
                                    return Positioned.fill(
                                      child: Transform.rotate(
                                        angle: angle,
                                        child: Align(
                                          alignment: Alignment.topCenter,
                                          child: Container(
                                            margin: const EdgeInsets.only(top: 30),
                                            width: 2,
                                            height: 20,
                                            color: Colors.white54,
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      
                      // Compass Needle
                      AnimatedBuilder(
                        animation: _needleRotation,
                        builder: (context, child) {
                          return Transform.rotate(
                            angle: _needleAngle * _needleRotation.value,
                            child: Container(
                              width: 4,
                              height: 120,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Colors.red, Colors.white, Colors.blue],
                                  stops: [0.0, 0.5, 1.0],
                                ),
                                borderRadius: BorderRadius.circular(2),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white.withValues(alpha: 0.5),
                                    blurRadius: 10,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      
                      // Center dot
                      Container(
                        width: 20,
                        height: 20,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.cyan,
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 60),
                
                if (_currentDestination.isEmpty) ...[
                  ElevatedButton(
                    onPressed: _isSpinning ? null : _spinCompass,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isSpinning ? Colors.grey : Colors.cyan,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: Text(
                      _isSpinning ? 'Searching...' : 'Spin the Compass',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ] else ...[
                  Container(
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.cyan, width: 2),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Compass Points to:',
                          style: TextStyle(
                            color: Colors.cyan.shade300,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _destinationType,
                          style: const TextStyle(
                            color: Colors.cyan,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          _currentDestination,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
                
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DestinationDialog extends StatefulWidget {
  final Map<String, dynamic> destination;
  final bool isGalaxy;
  final VoidCallback onClose;

  const DestinationDialog({
    super.key,
    required this.destination,
    required this.isGalaxy,
    required this.onClose,
  });

  @override
  State<DestinationDialog> createState() => _DestinationDialogState();
}

class _DestinationDialogState extends State<DestinationDialog> {
  bool _showQuiz = false;
  int? _selectedAnswer;
  bool _showResult = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1A1A2E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        constraints: const BoxConstraints(maxHeight: 600),
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    widget.destination['icon'],
                    style: const TextStyle(fontSize: 40),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.isGalaxy ? '🌌 Galaxy Discovery' : '🏛️ Filipino Heritage',
                          style: TextStyle(
                            color: widget.destination['color'],
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.destination['name'],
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
              
              if (!_showQuiz) ...[
                Text(
                  widget.destination['description'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _showQuiz = true;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Take Quiz'),
                    ),
                    ElevatedButton(
                      onPressed: widget.onClose,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Explore More'),
                    ),
                  ],
                ),
              ] else ...[
                // Quiz Section
                if (!_showResult) ...[
                  Text(
                    widget.destination['quiz'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ...List.generate(
                    (widget.destination['answers'] as List<String>).length,
                    (index) {
                      final answer = widget.destination['answers'][index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _selectedAnswer = index;
                                _showResult = true;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey.shade700,
                              foregroundColor: Colors.white,
                            ),
                            child: Text(answer),
                          ),
                        ),
                      );
                    },
                  ),
                ] else ...[
                  // Quiz Result
                  Icon(
                    _selectedAnswer == widget.destination['correct']
                        ? Icons.check_circle
                        : Icons.cancel,
                    size: 60,
                    color: _selectedAnswer == widget.destination['correct']
                        ? Colors.green
                        : Colors.red,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    _selectedAnswer == widget.destination['correct']
                        ? 'Correct! 🎉'
                        : 'Not quite right! 🤔',
                    style: TextStyle(
                      color: _selectedAnswer == widget.destination['correct']
                          ? Colors.green
                          : Colors.red,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'Correct answer: ${widget.destination['answers'][widget.destination['correct']]}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 25),
                  ElevatedButton(
                    onPressed: widget.onClose,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Continue Exploring'),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}