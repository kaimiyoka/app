import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class LearningNexusPage extends StatelessWidget {
  const LearningNexusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber.shade50,
      appBar: AppBar(
        title: const Text('Learning Nexus'),
        backgroundColor: Colors.amber,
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
                  colors: [Colors.amber.shade600, Colors.amber.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                children: [
                  Icon(Icons.lightbulb, size: 60, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'Welcome to Learning Nexus',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Your secret classroom for advanced learning 💡',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Unlock Status
            Consumer<SettingsProvider>(
              builder: (context, settings, child) {
                return Card(
                  color: settings.secretClassroomUnlocked
                      ? Colors.green.shade50
                      : Colors.orange.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Icon(
                          settings.secretClassroomUnlocked
                              ? Icons.lock_open
                              : Icons.lock,
                          size: 40,
                          color: settings.secretClassroomUnlocked
                              ? Colors.green
                              : Colors.orange,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          settings.secretClassroomUnlocked
                              ? '🎉 Secret Classroom Unlocked!'
                              : '🔐 Unlock with Hidden Gesture',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: settings.secretClassroomUnlocked
                                ? Colors.green
                                : Colors.orange,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          settings.secretClassroomUnlocked
                              ? 'You have access to all advanced learning tools!'
                              : 'Try drawing a spiral on the main screen to unlock',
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

            // Advanced Learning Tools
            const Text(
              'Advanced Learning Tools',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            _buildToolCard(
              'Smart Study Planner',
              'AI-powered study schedule optimization',
              Icons.calendar_today,
              Colors.blue,
              () => _showStudyPlanner(context),
            ),

            _buildToolCard(
              'Concept Mapper',
              'Visual knowledge relationship builder',
              Icons.hub,
              Colors.purple,
              () => _showConceptMapper(context),
            ),

            _buildToolCard(
              'Progress Analytics',
              'Detailed learning progress insights',
              Icons.analytics,
              Colors.green,
              () => _showAnalytics(context),
            ),

            _buildToolCard(
              'Peer Study Groups',
              'Connect with other learners',
              Icons.group,
              Colors.orange,
              () => _showStudyGroups(context),
            ),

            const SizedBox(height: 20),

            // Learning Methodologies
            const Text(
              'Learning Methodologies',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            _buildMethodologyCard(
              'Socratic Method',
              'Learn through questioning and dialogue',
              '🤔',
              () => _showSocraticMethod(context),
            ),

            _buildMethodologyCard(
              'Case-Based Learning',
              'Apply knowledge to real-world scenarios',
              '📋',
              () => _showCaseBased(context),
            ),

            _buildMethodologyCard(
              'Collaborative Learning',
              'Group-based knowledge construction',
              '🤝',
              () => _showCollaborative(context),
            ),

            _buildMethodologyCard(
              'Problem-Based Learning',
              'Solve complex, real-world problems',
              '🧩',
              () => _showProblemBased(context),
            ),

            const SizedBox(height: 20),

            // Advanced Challenges
            const Text(
              'Advanced Challenges',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Consumer<SettingsProvider>(
              builder: (context, settings, child) {
                return Column(
                  children: [
                    _buildChallengeCard(
                      'Master Teacher',
                      'Teach a concept to someone else',
                      'The best way to learn is to teach',
                      settings.secretClassroomUnlocked,
                      () => _startTeachingChallenge(context),
                    ),

                    _buildChallengeCard(
                      'Research Scholar',
                      'Conduct independent research on a topic',
                      'Deep dive into academic resources',
                      settings.secretClassroomUnlocked,
                      () => _startResearchChallenge(context),
                    ),

                    _buildChallengeCard(
                      'Innovation Lab',
                      'Create something new with your knowledge',
                      'Apply learning to solve real problems',
                      settings.secretClassroomUnlocked,
                      () => _startInnovationLab(context),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),

            // Learning Tips
            Card(
              color: Colors.yellow.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '🎯 Advanced Learning Tips',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildTipItem(
                      'Connect new information to existing knowledge',
                    ),
                    _buildTipItem('Use multiple senses when learning'),
                    _buildTipItem('Teach concepts in your own words'),
                    _buildTipItem('Create mental models and analogies'),
                    _buildTipItem(
                      'Practice retrieval without looking at notes',
                    ),
                    _buildTipItem('Seek diverse perspectives on topics'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolCard(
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

  Widget _buildMethodologyCard(
    String title,
    String description,
    String emoji,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Text(emoji, style: const TextStyle(fontSize: 24)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.info_outline),
        onTap: onTap,
      ),
    );
  }

  Widget _buildChallengeCard(
    String title,
    String subtitle,
    String description,
    bool isUnlocked,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: isUnlocked ? Colors.white : Colors.grey.shade100,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isUnlocked ? Colors.amber : Colors.grey,
          child: Icon(
            isUnlocked ? Icons.emoji_events : Icons.lock,
            color: Colors.white,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isUnlocked ? Colors.black : Colors.grey,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              subtitle,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: isUnlocked ? Colors.black87 : Colors.grey,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(
                fontSize: 12,
                color: isUnlocked ? Colors.grey.shade600 : Colors.grey,
              ),
            ),
          ],
        ),
        trailing: Icon(
          isUnlocked ? Icons.play_arrow : Icons.lock,
          color: isUnlocked ? Colors.amber : Colors.grey,
        ),
        onTap: isUnlocked ? onTap : null,
      ),
    );
  }

  Widget _buildTipItem(String tip) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('💡 ', style: TextStyle(fontSize: 16)),
          Expanded(child: Text(tip, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  void _showStudyPlanner(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('📅 Smart Study Planner'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your AI-powered study schedule:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text('Monday: Mathematics (2 hrs) + Review'),
              Text('Tuesday: Science (1.5 hrs) + Lab work'),
              Text('Wednesday: Language Arts (2 hrs)'),
              Text('Thursday: History (1 hr) + Research'),
              Text('Friday: Review & Practice tests'),
              Text('Weekend: Project work & rest'),
              SizedBox(height: 10),
              Text(
                'Based on your learning patterns and goals!',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Customize'),
          ),
        ],
      ),
    );
  }

  void _showConceptMapper(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🕸️ Concept Mapper'),
        content: const Text(
          'Create visual maps showing relationships between concepts. Connect ideas with lines, use colors for categories, and build comprehensive knowledge networks.\n\nExample: Cell Biology\n├─ Organelles\n│  ├─ Nucleus\n│  ├─ Mitochondria\n│  └─ Ribosomes\n├─ Cell Division\n└─ Metabolism',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Start Mapping'),
          ),
        ],
      ),
    );
  }

  void _showAnalytics(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('📊 Progress Analytics'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your Learning Statistics:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text('📖 Articles Read: ${settings.articlesRead}'),
              Text('🧩 Quizzes Completed: ${settings.quizzesCompleted}'),
              Text('⏱️ Study Time: ${settings.appUsageMinutes} minutes'),
              Text('📝 Journal Entries: ${settings.journalEntriesCount}'),
              const SizedBox(height: 10),
              const Text(
                'Insights:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('• Most active learning time: ${_getBestStudyTime()}'),
              Text('• Strongest subject: ${_getStrongestSubject()}'),
              Text('• Next milestone: ${_getNextMilestone(settings)}'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('View Detailed Report'),
          ),
        ],
      ),
    );
  }

  void _showStudyGroups(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('👥 Peer Study Groups'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Available Study Groups:'),
              SizedBox(height: 10),
              Text('🔬 Science Explorers (12 members)'),
              Text('📐 Math Masters (8 members)'),
              Text('📚 Literature Circle (15 members)'),
              Text('🌍 History Buffs (6 members)'),
              SizedBox(height: 10),
              Text(
                'Join a group to collaborate, share resources, and learn together!',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Join Group'),
          ),
        ],
      ),
    );
  }

  void _showSocraticMethod(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🤔 Socratic Method'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Learn through systematic questioning:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text('1. What do you think about...?'),
              Text('2. Why do you think that?'),
              Text('3. What evidence supports this?'),
              Text('4. What might someone who disagrees say?'),
              Text('5. How does this relate to...?'),
              Text('6. What are the implications?'),
              SizedBox(height: 10),
              Text(
                'This method helps develop critical thinking and deeper understanding.',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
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

  void _showCaseBased(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('📋 Case-Based Learning'),
        content: const Text(
          'Learn by analyzing real-world scenarios and cases. Apply theoretical knowledge to practical situations.\n\nExample Case: Climate Change Impact\n- Analyze data from different regions\n- Consider economic, social, environmental factors\n- Propose evidence-based solutions\n- Present findings and defend recommendations',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Explore Cases'),
          ),
        ],
      ),
    );
  }

  void _showCollaborative(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🤝 Collaborative Learning'),
        content: const Text(
          'Work together to construct knowledge through:\n\n• Group discussions and debates\n• Peer teaching and explanation\n• Collaborative projects\n• Shared problem-solving\n• Knowledge sharing and building\n\nDifferent perspectives enhance understanding and create richer learning experiences.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Find Collaborators'),
          ),
        ],
      ),
    );
  }

  void _showProblemBased(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🧩 Problem-Based Learning'),
        content: const Text(
          'Tackle complex, real-world problems that require:\n\n• Research and investigation\n• Critical thinking\n• Creative solution development\n• Interdisciplinary knowledge\n• Practical application\n\nExample: Design a sustainable city for 2050\n- Consider technology, environment, society\n- Research current trends and innovations\n- Create comprehensive solution',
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

  void _startTeachingChallenge(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('👨‍🏫 Master Teacher Challenge'),
        content: const Text(
          'Choose a concept you\'ve learned recently and teach it to someone else (friend, family member, or even record yourself).\n\nRequirements:\n• Explain the concept clearly\n• Use examples and analogies\n• Answer questions\n• Check for understanding\n\nTeaching reveals gaps in your own knowledge and deepens understanding!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Start Teaching'),
          ),
        ],
      ),
    );
  }

  void _startResearchChallenge(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🔬 Research Scholar Challenge'),
        content: const Text(
          'Conduct independent research on a topic that interests you.\n\nSteps:\n1. Choose a research question\n2. Find credible sources\n3. Analyze and synthesize information\n4. Draw conclusions\n5. Present findings\n\nSuggested topics:\n• Future of renewable energy\n• Impact of social media on teenagers\n• History of artificial intelligence',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Begin Research'),
          ),
        ],
      ),
    );
  }

  void _startInnovationLab(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🚀 Innovation Lab Challenge'),
        content: const Text(
          'Apply your knowledge to create something new that solves a real problem.\n\nProject Ideas:\n• Design an app for better study habits\n• Create an educational game\n• Write a research proposal\n• Develop a community solution\n• Invent a helpful device\n\nCombine creativity with knowledge to make a positive impact!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Start Innovating'),
          ),
        ],
      ),
    );
  }

  String _getBestStudyTime() {
    // This would normally analyze user data
    return 'Evenings (7-9 PM)';
  }

  String _getStrongestSubject() {
    // This would analyze quiz performance
    return 'Science & Technology';
  }

  String _getNextMilestone(SettingsProvider settings) {
    if (settings.articlesRead < 20) {
      return 'Read ${20 - settings.articlesRead} more articles';
    } else if (settings.quizzesCompleted < 15) {
      return 'Complete ${15 - settings.quizzesCompleted} more quizzes';
    } else {
      return 'All current milestones achieved!';
    }
  }
}
