import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class WisdomChambersPage extends StatelessWidget {
  const WisdomChambersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: const Text('Wisdom Chambers'),
        backgroundColor: Colors.orange,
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
                  colors: [Colors.orange.shade600, Colors.orange.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                children: [
                  Icon(Icons.auto_stories, size: 60, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'Welcome to Wisdom Chambers',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Your secret study room for deep learning 📖',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Study Progress Section
            Consumer<SettingsProvider>(
              builder: (context, settings, child) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Study Progress',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        LinearProgressIndicator(
                          value: (settings.appUsageMinutes / 60.0).clamp(
                            0.0,
                            1.0,
                          ),
                          backgroundColor: Colors.grey.shade300,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.orange,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Study Time: ${settings.appUsageMinutes}/60 minutes',
                          style: const TextStyle(fontSize: 14),
                        ),
                        if (settings.appUsageMinutes >= 60)
                          const Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: Text(
                              '🎉 Secret Study Room Unlocked!',
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Study Resources Section
            const Text(
              'Exclusive Study Resources',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            _buildResourceCard(
              'Advanced Learning Techniques',
              'Master the art of effective studying',
              Icons.psychology,
              Colors.purple,
              () => _showLearningTechniques(context),
            ),

            _buildResourceCard(
              'Memory Palace Method',
              'Build your own memory palace',
              Icons.account_balance,
              Colors.blue,
              () => _showMemoryPalace(context),
            ),

            _buildResourceCard(
              'Focus & Concentration',
              'Improve your attention span',
              Icons.center_focus_strong,
              Colors.green,
              () => _showFocusTechniques(context),
            ),

            _buildResourceCard(
              'Note-Taking Mastery',
              'Advanced note-taking strategies',
              Icons.edit_note,
              Colors.red,
              () => _showNoteTaking(context),
            ),

            const SizedBox(height: 20),

            // Study Challenges
            const Text(
              'Study Challenges',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            _buildChallengeCard(
              '📚 Deep Dive Challenge',
              'Study one topic for 30 minutes straight',
              'Focus on a single subject without distractions',
              () => _startDeepDive(context),
            ),

            _buildChallengeCard(
              '🧠 Memory Challenge',
              'Memorize 10 facts using mnemonics',
              'Use memory techniques to remember information',
              () => _startMemoryChallenge(context),
            ),

            _buildChallengeCard(
              '⏰ Time Management',
              'Plan your study schedule for the week',
              'Create an effective study timetable',
              () => _startTimeManagement(context),
            ),

            const SizedBox(height: 20),

            // Wisdom Quotes
            Card(
              color: Colors.amber.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '💭 Wisdom of the Day',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildQuoteItem(
                      '"The beautiful thing about learning is that no one can take it away from you."',
                      '- B.B. King',
                    ),
                    const Divider(),
                    _buildQuoteItem(
                      '"Education is the most powerful weapon which you can use to change the world."',
                      '- Nelson Mandela',
                    ),
                    const Divider(),
                    _buildQuoteItem(
                      '"Tell me and I forget, teach me and I may remember, involve me and I learn."',
                      '- Benjamin Franklin',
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

  Widget _buildResourceCard(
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

  Widget _buildChallengeCard(
    String title,
    String subtitle,
    String description,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.orange,
          child: Icon(Icons.emoji_events, color: Colors.white),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(subtitle, style: const TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 4),
            Text(
              description,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        trailing: const Icon(Icons.play_arrow),
        onTap: onTap,
      ),
    );
  }

  Widget _buildQuoteItem(String quote, String author) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          quote,
          style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(
          author,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  void _showLearningTechniques(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🧠 Advanced Learning Techniques'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '1. Active Recall',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Test yourself frequently instead of passive review.'),
              SizedBox(height: 10),
              Text(
                '2. Spaced Repetition',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Review material at increasing intervals.'),
              SizedBox(height: 10),
              Text(
                '3. Feynman Technique',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Explain concepts in simple terms to test understanding.'),
              SizedBox(height: 10),
              Text(
                '4. Interleaving',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Mix different topics in study sessions.'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  void _showMemoryPalace(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🏛️ Memory Palace Method'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Steps to build your Memory Palace:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text('1. Choose a familiar location (your home, school route)'),
              SizedBox(height: 5),
              Text('2. Define a specific path through this location'),
              SizedBox(height: 5),
              Text('3. Identify specific spots along the path'),
              SizedBox(height: 5),
              Text('4. Associate information with each spot'),
              SizedBox(height: 5),
              Text('5. Walk through your palace mentally to recall'),
              SizedBox(height: 10),
              Text(
                'Tip: Make associations vivid and unusual!',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Start Building'),
          ),
        ],
      ),
    );
  }

  void _showFocusTechniques(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🎯 Focus & Concentration'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pomodoro Technique:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('• Work for 25 minutes'),
              Text('• Take 5-minute break'),
              Text('• Repeat 4 cycles'),
              Text('• Take longer 15-30 minute break'),
              SizedBox(height: 10),
              Text(
                'Environment Tips:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('• Remove distractions'),
              Text('• Use noise-canceling headphones'),
              Text('• Keep water nearby'),
              Text('• Maintain good posture'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Practice Now'),
          ),
        ],
      ),
    );
  }

  void _showNoteTaking(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('📝 Note-Taking Mastery'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Cornell Note-Taking System:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('• Divide page into 3 sections'),
              Text('• Notes area (right)'),
              Text('• Cue column (left)'),
              Text('• Summary section (bottom)'),
              SizedBox(height: 10),
              Text(
                'Mind Mapping:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('• Central topic in center'),
              Text('• Branch out main ideas'),
              Text('• Use colors and symbols'),
              Text('• Connect related concepts'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Try It'),
          ),
        ],
      ),
    );
  }

  void _startDeepDive(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context, listen: false);
    settings.addAppUsageMinutes(30);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('📚 Deep Dive Challenge Started!'),
        content: const Text(
          'Choose a topic and study it intensively for 30 minutes. Remove all distractions and focus completely on understanding the subject.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Begin Study Session'),
          ),
        ],
      ),
    );
  }

  void _startMemoryChallenge(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🧠 Memory Challenge'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Memorize these 5 facts using mnemonics:'),
            SizedBox(height: 10),
            Text('1. The speed of light: 299,792,458 m/s'),
            Text('2. Philippines has 7,641 islands'),
            Text('3. Human heart beats ~100,000 times/day'),
            Text('4. Mount Everest: 8,848.86 meters tall'),
            Text('5. One year = 525,600 minutes'),
            SizedBox(height: 10),
            Text(
              'Create memorable associations for each!',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Accept Challenge'),
          ),
        ],
      ),
    );
  }

  void _startTimeManagement(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('⏰ Time Management Challenge'),
        content: const Text(
          'Create a detailed study schedule for the upcoming week. Include:\n\n• Study blocks for each subject\n• Break times\n• Review sessions\n• Goal setting\n• Progress tracking\n\nA well-planned schedule is the foundation of effective learning!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Plan My Week'),
          ),
        ],
      ),
    );
  }
}
