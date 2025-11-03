import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class MasterMindPage extends StatelessWidget {
  const MasterMindPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text('Master Mind'),
        backgroundColor: Colors.teal,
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
                  colors: [Colors.teal.shade600, Colors.teal.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                children: [
                  Icon(Icons.emoji_objects, size: 60, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'Master Mind Achievement',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'The ultimate learning achievement unlocked! 🧠🏆',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Achievement Status
            Consumer<SettingsProvider>(
              builder: (context, settings, child) {
                return Card(
                  color: settings.combinationUnlockCompleted
                      ? Colors.green.shade50
                      : Colors.orange.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Icon(
                          settings.combinationUnlockCompleted
                              ? Icons.military_tech
                              : Icons.lock,
                          size: 50,
                          color: settings.combinationUnlockCompleted
                              ? Colors.green
                              : Colors.orange,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          settings.combinationUnlockCompleted
                              ? '🏆 Master Mind Status Achieved!'
                              : '🔐 Complete Special Combination',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: settings.combinationUnlockCompleted
                                ? Colors.green
                                : Colors.orange,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          settings.combinationUnlockCompleted
                              ? 'You have mastered all learning challenges and unlocked the highest level!'
                              : 'Find hidden words and complete journal entries to unlock Master Mind status',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Master Level Content
            Consumer<SettingsProvider>(
              builder: (context, settings, child) {
                if (!settings.combinationUnlockCompleted) {
                  return _buildLockedContent();
                }
                return _buildMasterContent(context, settings);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLockedContent() {
    return Column(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Icon(Icons.lock, size: 60, color: Colors.grey),
                const SizedBox(height: 10),
                const Text(
                  'Master Mind Level Locked',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Complete the special combination to unlock the ultimate learning experience.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 20),
                _buildUnlockHints(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUnlockHints() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Unlock Requirements:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        _buildHintItem('🔍', 'Find hidden words in the app'),
        _buildHintItem('📝', 'Complete journal entries'),
        _buildHintItem('🧩', 'Solve all puzzles'),
        _buildHintItem('📚', 'Read educational articles'),
        _buildHintItem('💪', 'Show dedication to learning'),
      ],
    );
  }

  Widget _buildHintItem(String emoji, String hint) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 8),
          Expanded(child: Text(hint, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  Widget _buildMasterContent(BuildContext context, SettingsProvider settings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Achievement Statistics
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '📊 Your Learning Journey',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                _buildStatItem(
                  'Articles Read',
                  '${settings.articlesRead}',
                  Icons.article,
                ),
                _buildStatItem(
                  'Quizzes Completed',
                  '${settings.quizzesCompleted}',
                  Icons.quiz,
                ),
                _buildStatItem(
                  'Study Time',
                  '${settings.appUsageMinutes} min',
                  Icons.schedule,
                ),
                _buildStatItem(
                  'Journal Entries',
                  '${settings.journalEntriesCount}',
                  Icons.book,
                ),
                _buildStatItem(
                  'Puzzles Solved',
                  '${settings.completedPuzzles.length}',
                  Icons.psychology,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Master Level Features
        const Text(
          'Master Mind Features',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        _buildFeatureCard(
          'Meta-Learning Mastery',
          'Learn how to learn more effectively',
          Icons.psychology,
          Colors.purple,
          () => _showMetaLearning(context),
        ),

        _buildFeatureCard(
          'Advanced Cognitive Techniques',
          'Master advanced thinking strategies',
          Icons.lightbulb,
          Colors.amber,
          () => _showCognitiveTechniques(context),
        ),

        _buildFeatureCard(
          'Knowledge Synthesis Lab',
          'Combine knowledge from different domains',
          Icons.hub,
          Colors.blue,
          () => _showSynthesisLab(context),
        ),

        _buildFeatureCard(
          'Wisdom Council',
          'Access to advanced learning resources',
          Icons.account_balance,
          Colors.green,
          () => _showWisdomCouncil(context),
        ),

        _buildFeatureCard(
          'Mentor Network',
          'Connect with expert mentors',
          Icons.people,
          Colors.orange,
          () => _showMentorNetwork(context),
        ),

        const SizedBox(height: 20),

        // Master Challenges
        const Text(
          'Master Mind Challenges',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        _buildChallengeCard(
          'Grand Synthesis Project',
          'Create a comprehensive knowledge project',
          'Combine learning from all domains into one masterpiece',
          () => _startGrandProject(context),
        ),

        _buildChallengeCard(
          'Teaching Mastery',
          'Become a master teacher',
          'Develop and deliver a complete learning curriculum',
          () => _startTeachingMastery(context),
        ),

        _buildChallengeCard(
          'Innovation Challenge',
          'Solve a real-world problem',
          'Use your knowledge to make a meaningful impact',
          () => _startInnovationChallenge(context),
        ),

        const SizedBox(height: 20),

        // Master Mind Certificate
        _buildCertificate(settings),
      ],
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.teal, size: 20),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(fontSize: 14)),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(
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
          backgroundColor: Colors.teal,
          child: Icon(Icons.star, color: Colors.white),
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

  Widget _buildCertificate(SettingsProvider settings) {
    return Card(
      color: Colors.amber.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.military_tech, size: 60, color: Colors.amber),
            const SizedBox(height: 10),
            const Text(
              'Master Mind Certificate',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'This certifies that you have achieved',
              style: TextStyle(fontSize: 14),
            ),
            const Text(
              'MASTER MIND STATUS',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Date Achieved: ${DateTime.now().toString().substring(0, 10)}',
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () => _shareCertificate(),
              icon: const Icon(Icons.share),
              label: const Text('Share Achievement'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMetaLearning(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🧠 Meta-Learning Mastery'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Learn how to learn more effectively:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text('• Understand your learning style'),
              Text('• Optimize your study environment'),
              Text('• Use scientifically-proven techniques'),
              Text('• Track and analyze your progress'),
              Text('• Adapt strategies based on feedback'),
              Text('• Develop metacognitive awareness'),
              SizedBox(height: 10),
              Text(
                'Master learners understand not just what to learn, but how to learn efficiently.',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Master It'),
          ),
        ],
      ),
    );
  }

  void _showCognitiveTechniques(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('💡 Advanced Cognitive Techniques'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Advanced thinking strategies:'),
              SizedBox(height: 10),
              Text('🔍 Systems Thinking - See the big picture'),
              Text('🌟 Lateral Thinking - Find creative solutions'),
              Text('⚖️ Critical Analysis - Evaluate evidence'),
              Text('🔮 Predictive Reasoning - Anticipate outcomes'),
              Text('🎭 Perspective Taking - Consider multiple viewpoints'),
              Text('📊 Pattern Recognition - Identify trends'),
              SizedBox(height: 10),
              Text(
                'These techniques enhance problem-solving and decision-making abilities.',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Practice'),
          ),
        ],
      ),
    );
  }

  void _showSynthesisLab(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🔬 Knowledge Synthesis Lab'),
        content: const Text(
          'Combine knowledge from different domains to create new insights:\n\n• Connect concepts across subjects\n• Find interdisciplinary relationships\n• Create comprehensive understanding\n• Generate innovative solutions\n• Build knowledge networks\n\nExample: Combine biology + technology + ethics to address genetic engineering challenges.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Start Synthesis'),
          ),
        ],
      ),
    );
  }

  void _showWisdomCouncil(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🏛️ Wisdom Council'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Access to premium learning resources:'),
              SizedBox(height: 10),
              Text('📚 Advanced academic papers'),
              Text('🎓 University-level courses'),
              Text('🔬 Research methodologies'),
              Text('💡 Expert insights and analysis'),
              Text('🌐 Global learning communities'),
              Text('📊 Cutting-edge research tools'),
              SizedBox(height: 10),
              Text(
                'Connect with the world\'s leading educational resources.',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Access Council'),
          ),
        ],
      ),
    );
  }

  void _showMentorNetwork(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('👥 Mentor Network'),
        content: const Text(
          'Connect with expert mentors in various fields:\n\n• Subject matter experts\n• Industry professionals\n• Academic researchers\n• Successful entrepreneurs\n• Creative innovators\n\nGet personalized guidance, career advice, and learning support from experienced mentors who can accelerate your growth.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Find Mentors'),
          ),
        ],
      ),
    );
  }

  void _startGrandProject(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🏆 Grand Synthesis Project'),
        content: const Text(
          'Create a comprehensive project that demonstrates mastery across multiple learning domains.\n\nProject ideas:\n• Multi-disciplinary research paper\n• Educational curriculum design\n• Technology solution with social impact\n• Creative work combining arts and sciences\n• Community initiative addressing real problems\n\nThis project should showcase your learning journey and ability to synthesize knowledge.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Begin Project'),
          ),
        ],
      ),
    );
  }

  void _startTeachingMastery(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🎓 Teaching Mastery Challenge'),
        content: const Text(
          'Develop and deliver a complete learning curriculum:\n\n• Choose a subject you\'re passionate about\n• Design comprehensive lesson plans\n• Create engaging learning materials\n• Develop assessment methods\n• Teach real students or peers\n• Gather feedback and improve\n\nTeaching is the ultimate test of mastery. Can you help others learn effectively?',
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

  void _startInnovationChallenge(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🚀 Innovation Challenge'),
        content: const Text(
          'Use your knowledge to solve a meaningful real-world problem:\n\n• Identify a problem that matters to you\n• Research existing solutions\n• Apply interdisciplinary knowledge\n• Develop innovative approach\n• Create prototype or proposal\n• Test and refine solution\n\nMake a positive impact using everything you\'ve learned!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Start Innovation'),
          ),
        ],
      ),
    );
  }

  void _shareCertificate() {
    // This would normally integrate with sharing platforms
    // Certificate sharing functionality would go here
  }
}
