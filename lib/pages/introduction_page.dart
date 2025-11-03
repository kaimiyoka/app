import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import 'home_page.dart';

class IntroductionPage extends StatefulWidget {
  const IntroductionPage({super.key});

  @override
  State<IntroductionPage> createState() => _IntroductionPageState();
}

class _IntroductionPageState extends State<IntroductionPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  int _currentStep = 0;
  final PageController _pageController = PageController();

  final List<IntroStep> _steps = [
    IntroStep(
      icon: '👋',
      title: 'Welcome to Knowledge Quest!',
      description: 'Your journey of discovery starts here. This app combines learning, wellness, and adventure in ways you\'ve never experienced before.',
      color: Colors.blue,
    ),
    IntroStep(
      icon: '📱',
      title: 'Navigate with Ease',
      description: 'Use the bottom navigation to explore different features:\n• Home - Your dashboard\n• Weather - Local conditions\n• Diary - Personal reflections\n• To-Do - Task management\n• Settings - Customize your experience',
      color: Colors.green,
    ),
    IntroStep(
      icon: '🔓',
      title: 'Unlock Hidden Features',
      description: 'As you use the app, you\'ll discover secret features:\n• Write in your diary to unlock the Time Capsule\n• Explore the hidden drawer for amazing adventures\n• Complete activities to reveal new content',
      color: Colors.purple,
    ),
    IntroStep(
      icon: '🌟',
      title: 'Interactive Adventures',
      description: 'Discover incredible learning experiences:\n• Navigate with the Curiosity Compass\n• Connect stars in Constellation Stories\n• Explore the Secret Portal\'s universe\n• Unlock wisdom through the Time Capsule',
      color: Colors.amber,
    ),
    IntroStep(
      icon: '🎯',
      title: 'Your Learning Journey',
      description: 'Every feature is designed to blend:\n• Mental wellness and mindfulness\n• Filipino heritage and culture\n• Space science and cosmic wonder\n• Personal growth and reflection',
      color: Colors.red,
    ),
    IntroStep(
      icon: '🚀',
      title: 'Ready to Begin?',
      description: 'Your adventure awaits! Start by exploring the home page, writing your first diary entry, or checking out the weather.\n\nRemember: The more you explore, the more wonders you\'ll unlock!',
      color: Colors.indigo,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
    );

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < _steps.length - 1) {
      setState(() {
        _currentStep++;
      });
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeIntroduction();
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skipIntroduction() {
    _completeIntroduction();
  }

  void _completeIntroduction() {
    // Mark introduction as completed
    final settings = Provider.of<SettingsProvider>(context, listen: false);
    settings.setIntroductionCompleted(true);

    // Navigate to home page
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentStep = _steps[_currentStep];

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              currentStep.color.withValues(alpha: 0.3),
              const Color(0xFF0A0E27),
              const Color(0xFF000000),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header with skip button
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Step ${_currentStep + 1} of ${_steps.length}',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    TextButton(
                      onPressed: _skipIntroduction,
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Progress indicator
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Row(
                  children: List.generate(_steps.length, (index) {
                    return Expanded(
                      child: Container(
                        height: 4,
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          color: index <= _currentStep
                              ? currentStep.color
                              : Colors.white30,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // Content
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentStep = index;
                    });
                  },
                  itemCount: _steps.length,
                  itemBuilder: (context, index) {
                    final step = _steps[index];
                    return AnimatedBuilder(
                      animation: _fadeAnimation,
                      builder: (context, child) {
                        return FadeTransition(
                          opacity: _fadeAnimation,
                          child: SlideTransition(
                            position: _slideAnimation,
                            child: Padding(
                              padding: const EdgeInsets.all(40),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Icon
                                  Container(
                                    width: 120,
                                    height: 120,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: step.color.withValues(alpha: 0.2),
                                      border: Border.all(
                                        color: step.color,
                                        width: 3,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        step.icon,
                                        style: const TextStyle(fontSize: 50),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 40),

                                  // Title
                                  Text(
                                    step.title,
                                    style: TextStyle(
                                      color: step.color,
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),

                                  const SizedBox(height: 20),

                                  // Description
                                  Text(
                                    step.description,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      height: 1.6,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              // Navigation buttons
              Padding(
                padding: const EdgeInsets.all(30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Previous button
                    _currentStep > 0
                        ? ElevatedButton.icon(
                            onPressed: _previousStep,
                            icon: const Icon(Icons.arrow_back),
                            label: const Text('Previous'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey.shade700,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                            ),
                          )
                        : const SizedBox(width: 120),

                    // Next/Finish button
                    ElevatedButton.icon(
                      onPressed: _nextStep,
                      icon: Icon(_currentStep == _steps.length - 1
                          ? Icons.check
                          : Icons.arrow_forward),
                      label: Text(_currentStep == _steps.length - 1
                          ? 'Start Journey'
                          : 'Next'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: currentStep.color,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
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

class IntroStep {
  final String icon;
  final String title;
  final String description;
  final Color color;

  IntroStep({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });
}