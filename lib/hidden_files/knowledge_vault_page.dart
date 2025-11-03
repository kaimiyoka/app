import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class KnowledgeVaultPage extends StatefulWidget {
  const KnowledgeVaultPage({super.key});

  @override
  State<KnowledgeVaultPage> createState() => _KnowledgeVaultPageState();
}

class _KnowledgeVaultPageState extends State<KnowledgeVaultPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _starAnimationController;
  late AnimationController _fadeAnimationController;
  late Animation<double> _starAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Star twinkling animation
    _starAnimationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _starAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(
        parent: _starAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    // Fade in/out animation for historical elements
    _fadeAnimationController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);

    _fadeAnimation = Tween<double>(begin: 0.2, end: 0.8).animate(
      CurvedAnimation(
        parent: _fadeAnimationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _starAnimationController.dispose();
    _fadeAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1a0033), // Deep purple
              Color(0xFF330066), // Purple
              Color(0xFF4a148c), // Violet
              Color(0xFF8d6e63), // Brown (historical)
              Color(0xFF6d4c41), // Dark brown
            ],
          ),
        ),
        child: Stack(
          children: [
            // Animated starfield background
            _buildStarfield(),

            // Historical texture overlay
            _buildHistoricalOverlay(),

            // Main content
            SafeArea(
              child: Column(
                children: [
                  // Custom header
                  _buildMysticalHeader(),

                  // Tab content
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _buildGalacticSection(),
                        _buildHistoricalSection(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStarfield() {
    return AnimatedBuilder(
      animation: _starAnimation,
      builder: (context, child) {
        return SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: CustomPaint(painter: StarfieldPainter(_starAnimation.value)),
        );
      },
    );
  }

  Widget _buildHistoricalOverlay() {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Positioned(
          bottom: 0,
          right: 0,
          child: Opacity(
            opacity: _fadeAnimation.value * 0.3,
            child: Container(
              width: 200,
              height: 200,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/philippine_map.png'),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMysticalHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'The Knowledge ',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.purple.withValues(alpha: 0.8),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
              Text(
                'Vault',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber,
                  shadows: [
                    Shadow(
                      color: Colors.amber.withValues(alpha: 0.8),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
              const Text(' ✨', style: TextStyle(fontSize: 28)),
            ],
          ),
          const SizedBox(height: 20),

          // Custom Tab Bar
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                  colors: [Colors.purple, Colors.blue],
                ),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white.withValues(alpha: 0.7),
              tabs: const [
                Tab(icon: Icon(Icons.auto_awesome), text: 'Galaxy'),
                Tab(icon: Icon(Icons.account_balance), text: 'Heritage'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGalacticSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '🌌 Cosmic Knowledge',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),

          // Interactive Star Map
          _buildStarMapCard(),
          const SizedBox(height: 20),

          // Space Facts
          _buildSpaceFactsCard(),
          const SizedBox(height: 20),

          // Mini Quiz
          _buildGalacticQuizCard(),
        ],
      ),
    );
  }

  Widget _buildHistoricalSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '🏛️ Philippine Heritage',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.amber,
            ),
          ),
          const SizedBox(height: 20),

          // Timeline
          _buildTimelineCard(),
          const SizedBox(height: 20),

          // Hero Biographies
          _buildHeroesCard(),
          const SizedBox(height: 20),

          // Hidden Stories
          _buildHiddenStoriesCard(),
          const SizedBox(height: 20),

          // Historical Quiz
          _buildHistoricalQuizCard(),
        ],
      ),
    );
  }

  Widget _buildStarMapCard() {
    return Card(
      color: Colors.black.withValues(alpha: 0.7),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.star_border, color: Colors.yellow),
                SizedBox(width: 8),
                Text(
                  'Interactive Star Map',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue.withValues(alpha: 0.5)),
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('✨ ⭐ 🌟 ✨', style: TextStyle(fontSize: 24)),
                    SizedBox(height: 8),
                    Text(
                      'Tap stars to discover constellations!',
                      style: TextStyle(color: Colors.white70),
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

  Widget _buildSpaceFactsCard() {
    return Card(
      color: Colors.purple.withValues(alpha: 0.3),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.lightbulb_outline, color: Colors.amber),
                SizedBox(width: 8),
                Text(
                  'Cosmic Facts',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildFactItem(
              '🌟',
              'A single teaspoon of neutron star material would weigh about 6 billion tons!',
            ),
            const SizedBox(height: 8),
            _buildFactItem(
              '🌌',
              'The Milky Way galaxy is moving through space at 600 km per second.',
            ),
            const SizedBox(height: 8),
            _buildFactItem(
              '⭐',
              'Stars are born in stellar nurseries called nebulae.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGalacticQuizCard() {
    return Card(
      color: Colors.blue.withValues(alpha: 0.3),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.quiz, color: Colors.cyan),
                SizedBox(width: 8),
                Text(
                  'Galactic Quiz',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'What is the closest star to Earth?',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 12),
            _buildQuizOption('A) Alpha Centauri', false),
            _buildQuizOption('B) The Sun', true),
            _buildQuizOption('C) Proxima Centauri', false),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineCard() {
    return Card(
      color: Colors.brown.withValues(alpha: 0.7),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.timeline, color: Colors.amber),
                SizedBox(width: 8),
                Text(
                  'Philippine Timeline',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildTimelineItem(
              '1521',
              'Ferdinand Magellan arrives in the Philippines',
            ),
            _buildTimelineItem(
              '1565',
              'Spanish colonization begins under Miguel López de Legazpi',
            ),
            _buildTimelineItem('1896', 'Philippine Revolution starts'),
            _buildTimelineItem(
              '1898',
              'Independence declared by Emilio Aguinaldo',
            ),
            _buildTimelineItem('1946', 'Philippines gains full independence'),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroesCard() {
    return Card(
      color: Colors.orange.withValues(alpha: 0.7),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.person, color: Colors.amber),
                SizedBox(width: 8),
                Text(
                  'Philippine Heroes',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildHeroItem(
              'José Rizal',
              'National hero, writer, and revolutionary',
            ),
            _buildHeroItem(
              'Andrés Bonifacio',
              'Father of the Philippine Revolution',
            ),
            _buildHeroItem(
              'Emilio Aguinaldo',
              'First President of the Philippines',
            ),
            _buildHeroItem('Apolinario Mabini', 'The Brain of the Revolution'),
          ],
        ),
      ),
    );
  }

  Widget _buildHiddenStoriesCard() {
    return Card(
      color: Colors.deepOrange.withValues(alpha: 0.7),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.auto_stories, color: Colors.amber),
                SizedBox(width: 8),
                Text(
                  'Hidden Stories',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildStoryItem(
              '📜',
              'The ancient Baybayin script was used long before Spanish colonization',
            ),
            _buildStoryItem(
              '⚔️',
              'Lapu-Lapu was the first Filipino to resist foreign colonization',
            ),
            _buildStoryItem(
              '👑',
              'Rajah Sulayman ruled the kingdom of Maynila before Spanish arrival',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoricalQuizCard() {
    return Card(
      color: Colors.brown.withValues(alpha: 0.5),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.quiz, color: Colors.amber),
                SizedBox(width: 8),
                Text(
                  'Heritage Quiz',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Who is considered the national hero of the Philippines?',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 12),
            _buildQuizOption('A) Andrés Bonifacio', false),
            _buildQuizOption('B) José Rizal', true),
            _buildQuizOption('C) Emilio Aguinaldo', false),
          ],
        ),
      ),
    );
  }

  Widget _buildFactItem(String emoji, String fact) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(emoji, style: const TextStyle(fontSize: 16)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            fact,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildQuizOption(String option, bool isCorrect) {
    return GestureDetector(
      onTap: () => _handleQuizAnswer(isCorrect),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
        ),
        child: Text(option, style: const TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildTimelineItem(String year, String event) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Text(
              year,
              style: const TextStyle(
                color: Colors.amber,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Text(event, style: const TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroItem(String name, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: const TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            description,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryItem(String emoji, String story) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              story,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  void _handleQuizAnswer(bool isCorrect) {
    final settings = Provider.of<SettingsProvider>(context, listen: false);
    if (isCorrect) {
      settings.incrementQuizzesCompleted();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('🎉 Correct! Knowledge gained.'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('🤔 Try again! Learning is a journey.'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }
}

// Custom painter for starfield background
class StarfieldPainter extends CustomPainter {
  final double animationValue;

  StarfieldPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // Generate consistent star positions
    final stars = [
      Offset(size.width * 0.1, size.height * 0.1),
      Offset(size.width * 0.3, size.height * 0.2),
      Offset(size.width * 0.7, size.height * 0.15),
      Offset(size.width * 0.9, size.height * 0.3),
      Offset(size.width * 0.2, size.height * 0.5),
      Offset(size.width * 0.6, size.height * 0.4),
      Offset(size.width * 0.8, size.height * 0.6),
      Offset(size.width * 0.1, size.height * 0.8),
      Offset(size.width * 0.4, size.height * 0.7),
      Offset(size.width * 0.9, size.height * 0.9),
    ];

    for (int i = 0; i < stars.length; i++) {
      final star = stars[i];
      final opacity = (animationValue + (i * 0.1)) % 1.0;
      paint.color = Colors.white.withValues(alpha: opacity);
      canvas.drawCircle(star, 2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
