import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class ScholarsPathPage extends StatelessWidget {
  const ScholarsPathPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text('Scholar\'s Path'),
        backgroundColor: Colors.blue,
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
                  colors: [Colors.blue.shade600, Colors.blue.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                children: [
                  Icon(Icons.school, size: 60, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'Welcome to Scholar\'s Path',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Your journey of knowledge begins here 📚',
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
                          'Your Progress',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _buildProgressItem(
                          'Articles Read',
                          '${settings.articlesRead}',
                          Icons.article,
                          Colors.green,
                        ),
                        _buildProgressItem(
                          'Quizzes Completed',
                          '${settings.quizzesCompleted}',
                          Icons.quiz,
                          Colors.orange,
                        ),
                        _buildProgressItem(
                          'App Usage',
                          '${settings.appUsageMinutes} min',
                          Icons.schedule,
                          Colors.blue,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Knowledge Quests Section
            const Text(
              'Knowledge Quests',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            _buildQuestCard(
              'Daily Reading Challenge',
              'Read an educational article every day',
              Icons.today,
              Colors.blue,
              () => _startReadingChallenge(context),
            ),

            _buildQuestCard(
              'Quiz Master',
              'Complete 5 quizzes in different subjects',
              Icons.psychology,
              Colors.purple,
              () => _startQuizChallenge(context),
            ),

            _buildQuestCard(
              'Fact Collector',
              'Learn and save 10 interesting facts',
              Icons.lightbulb,
              Colors.amber,
              () => _startFactCollection(context),
            ),

            _buildQuestCard(
              'Study Streak',
              'Maintain a 7-day learning streak',
              Icons.timeline,
              Colors.green,
              () => _startStudyStreak(context),
            ),

            const SizedBox(height: 20),

            // Achievements Section
            const Text(
              'Achievements',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Consumer<SettingsProvider>(
              builder: (context, settings, child) {
                return Column(
                  children: [
                    _buildAchievementCard(
                      'First Steps',
                      'Complete your first quiz',
                      Icons.celebration,
                      settings.quizzesCompleted >= 1,
                    ),
                    _buildAchievementCard(
                      'Bookworm',
                      'Read 10 articles',
                      Icons.menu_book,
                      settings.articlesRead >= 10,
                    ),
                    _buildAchievementCard(
                      'Quiz Champion',
                      'Complete 20 quizzes',
                      Icons.emoji_events,
                      settings.quizzesCompleted >= 20,
                    ),
                    _buildAchievementCard(
                      'Scholar',
                      'Unlock Scholar\'s Path',
                      Icons.school,
                      settings.knowledgeQuestsUnlocked,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressItem(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontSize: 14)),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestCard(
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

  Widget _buildAchievementCard(
    String title,
    String description,
    IconData icon,
    bool isUnlocked,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: isUnlocked ? Colors.green.shade50 : Colors.grey.shade100,
      child: ListTile(
        leading: Icon(
          icon,
          color: isUnlocked ? Colors.green : Colors.grey,
          size: 30,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isUnlocked ? Colors.green.shade700 : Colors.grey,
          ),
        ),
        subtitle: Text(
          description,
          style: TextStyle(
            color: isUnlocked ? Colors.green.shade600 : Colors.grey,
          ),
        ),
        trailing: isUnlocked
            ? const Icon(Icons.check_circle, color: Colors.green)
            : const Icon(Icons.lock, color: Colors.grey),
      ),
    );
  }

  void _startReadingChallenge(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context, listen: false);
    settings.incrementArticlesRead();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('📖 Reading Challenge Started!'),
        content: const Text(
          'Great! Start reading educational articles daily. Each article you read will count towards your progress.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  void _startQuizChallenge(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🧠 Quiz Challenge'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Test your knowledge! Answer this question:'),
            const SizedBox(height: 15),
            const Text(
              'What is the largest planet in our solar system?',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildQuizOption(context, 'A) Earth', false),
            _buildQuizOption(context, 'B) Jupiter', true),
            _buildQuizOption(context, 'C) Saturn', false),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizOption(BuildContext context, String option, bool isCorrect) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 5),
      child: ElevatedButton(
        onPressed: () => _handleQuizAnswer(context, isCorrect),
        child: Text(option),
      ),
    );
  }

  void _handleQuizAnswer(BuildContext context, bool isCorrect) {
    Navigator.pop(context);
    final settings = Provider.of<SettingsProvider>(context, listen: false);

    if (isCorrect) {
      settings.incrementQuizzesCompleted();
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('🎉 Correct!'),
          content: const Text(
            'Well done! Jupiter is indeed the largest planet in our solar system.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Next Question'),
            ),
          ],
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('🤔 Try Again'),
          content: const Text(
            'Not quite right. Jupiter is the largest planet in our solar system!',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Learn More'),
            ),
          ],
        ),
      );
    }
  }

  void _startFactCollection(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('💡 Fact Collection'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Here\'s an interesting fact to start your collection:'),
            SizedBox(height: 10),
            Text(
              '🌟 The human brain contains approximately 86 billion neurons!',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Save facts like this as you discover them during your learning journey.',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Save Fact'),
          ),
        ],
      ),
    );
  }

  void _startStudyStreak(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🔥 Study Streak Challenge'),
        content: const Text(
          'Commit to learning something new every day for 7 days straight. Your consistency will unlock new achievements!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Start Streak'),
          ),
        ],
      ),
    );
  }
}
