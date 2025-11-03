import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import '../providers/settings_provider.dart';
import '../nav_bar_feature/weather_page.dart';
import '../nav_bar_feature/diary_page.dart';
import '../nav_bar_feature/home_content.dart';
import 'settings_page.dart';
import 'notification_demo_page.dart';
import '../nav_bar_feature/todo_list_page.dart';
import '../nav_bar_feature/profile_page.dart';
import '../hidden_files/hidden_mental_health_page.dart';
import '../hidden_files/knowledge_vault_page.dart';
import '../hidden_files/learning_nexus_page.dart';
import '../hidden_files/master_mind_page.dart';
import '../hidden_files/scholars_path_page.dart';
import '../hidden_files/mind_palace_page.dart';
import '../hidden_files/wisdom_chambers_page.dart';
import '../hidden_files/time_capsule_page.dart';
import '../hidden_files/curiosity_compass_page.dart';
import '../hidden_files/constellation_stories_page.dart';
import '../hidden_files/secret_portal_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  int _titleTapCount = 0;
  DateTime? _lastTapTime;

  final user = FirebaseAuth.instance.currentUser!;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final settings = Provider.of<SettingsProvider>(context, listen: false);
      settings.initializeAppUsage();
      settings.addAppUsageMinutes(1);
    });
  }

  void signUserOut() {
    FirebaseAuth.instance.signOut();
  }

  void _onTitleTap() {
    final now = DateTime.now();
    if (_lastTapTime == null || now.difference(_lastTapTime!).inSeconds > 2) {
      _titleTapCount = 1;
    } else {
      _titleTapCount++;
    }
    _lastTapTime = now;

    if (_titleTapCount == 5) {
      // final settings = Provider.of<SettingsProvider>(context, listen: false);
      // settings.setKnowledgeQuestsUnlocked(true); // TODO: Add this method to SettingsProvider
      _titleTapCount = 0;
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🎓 Scholar\'s Path unlocked! Check the hidden drawer.'),
            backgroundColor: Colors.blue,
            duration: Duration(seconds: 3),
          ),
        );
      }
    }
  }

  void _onTitleLongPress() {
    // final settings = Provider.of<SettingsProvider>(context, listen: false);
    // settings.setPuzzleUnlockCompleted(true); // TODO: Add this method to SettingsProvider
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('🧩 Mind Palace unlocked! Access through the hidden drawer.'),
          backgroundColor: Colors.purple,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  void _openHiddenMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '🔓 Hidden Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.favorite, color: Colors.red),
                title: const Text('Mental Health Toolkit', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HiddenMentalHealthPage()),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _onHiddenWordTap() {
    final settings = Provider.of<SettingsProvider>(context, listen: false);
    bool isUnlocked = settings.journalEntriesCount >= 1 && settings.appUsageMinutes >= 10;
    
    if (isUnlocked) {
      _showKnowledgeVault(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('🔒 Complete more activities to unlock this feature!'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  void _showKnowledgeVault(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const KnowledgeVaultPage()),
    );
  }

  final List<Widget> _pages = [
    const HomeContent(),
    const WeatherPage(),
    const DiaryPage(),
    const TodoListPage(),
    const SettingsPage(),
    const ProfilePage(),
  ];

  final List<String> _titles = [
    'Home',
    'Weather',
    'Diary',
    'To-Do List',
    'Settings',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      drawer: Drawer(
        backgroundColor: Colors.black,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Consumer<SettingsProvider>(
              builder: (context, settings, child) {
                return DrawerHeader(
                  decoration: const BoxDecoration(color: Colors.black),
                  margin: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: Colors.grey.shade700,
                            backgroundImage: settings.profileImagePath.isNotEmpty
                                ? FileImage(File(settings.profileImagePath))
                                : null,
                            child: settings.profileImagePath.isEmpty
                                ? const Icon(Icons.person, color: Colors.white, size: 30)
                                : null,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  settings.profileName.isNotEmpty 
                                      ? settings.profileName 
                                      : 'User Name',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  user.email ?? '',
                                  style: TextStyle(
                                    color: Colors.grey.shade300,
                                    fontSize: 12,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                if (settings.profileBio.isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    settings.profileBio,
                                    style: TextStyle(
                                      color: Colors.grey.shade400,
                                      fontSize: 11,
                                      fontStyle: FontStyle.italic,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            ListTile(
              dense: true,
              leading: const Icon(Icons.info, color: Colors.white),
              title: const Text('About', style: TextStyle(color: Colors.white)),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'Knowledge Quests',
                  applicationVersion: '1.0.0',
                  applicationIcon: const Icon(Icons.info),
                  children: [
                    const Text('This is a an app designed to make learning fun and engaging through quests and challenges.'),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: RichText(
                        overflow: TextOverflow.visible,
                        softWrap: true,
                        text: TextSpan(
                          style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Theme.of(context).colorScheme.onSurface),
                          children: [
                            WidgetSpan(
                              child: GestureDetector(
                                onTap: () => _onHiddenWordTap(),
                                child: const Text(
                                  'Knowledge',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic,
                                    color: Colors.blue,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ),
                            const TextSpan(text: ' is power! 🧠'),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            ListTile(
              dense: true,
              leading: const Icon(Icons.notifications, color: Colors.white),
              title: const Text('Notification Demo', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NotificationDemoPage()),
                );
              },
            ),
            Consumer<SettingsProvider>(
              builder: (context, settings, child) {
                bool anyFeatureUnlocked = settings.knowledgeQuestsUnlocked || 
                                        settings.puzzleUnlockCompleted || 
                                        settings.secretStudyRoomUnlocked ||
                                        settings.secretClassroomUnlocked || 
                                        settings.combinationUnlockCompleted;
                
                if (!anyFeatureUnlocked) {
                  return const SizedBox.shrink();
                }
                
                return Column(
                  children: [
                    // Hidden Features Header
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
                      child: Row(
                        children: [
                          Icon(Icons.auto_awesome, color: Colors.amber, size: 16),
                          SizedBox(width: 8),
                          Text(
                            'Hidden Features',
                            style: TextStyle(
                              color: Colors.amber,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Mental Health Toolkit
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.favorite, color: Colors.red),
                      title: const Text('Mental Health Toolkit', style: TextStyle(color: Colors.white)),
                      subtitle: const Text(
                        'Wellness & mindfulness tools',
                        style: TextStyle(color: Colors.green, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const HiddenMentalHealthPage()),
                        );
                      },
                    ),
                    // Learning Nexus (Secret Classroom)
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.lightbulb, color: Colors.orange),
                      title: const Text('Learning Nexus', style: TextStyle(color: Colors.white)),
                      subtitle: const Text(
                        'Secret classroom & advanced tools',
                        style: TextStyle(color: Colors.green, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const LearningNexusPage()),
                        );
                      },
                    ),
                    // Master Mind Achievement
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.emoji_objects, color: Colors.yellow),
                      title: const Text('Master Mind', style: TextStyle(color: Colors.white)),
                      subtitle: const Text(
                        'Ultimate learning achievement',
                        style: TextStyle(color: Colors.green, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MasterMindPage()),
                        );
                      },
                    ),
                    // Scholar's Path
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.school, color: Colors.blue),
                      title: const Text('Scholar\'s Path', style: TextStyle(color: Colors.white)),
                      subtitle: const Text(
                        'Knowledge journey & progress',
                        style: TextStyle(color: Colors.green, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ScholarsPathPage()),
                        );
                      },
                    ),
                    // Mind Palace
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.psychology, color: Colors.purple),
                      title: const Text('Mind Palace', style: TextStyle(color: Colors.white)),
                      subtitle: const Text(
                        'Puzzles & mental challenges',
                        style: TextStyle(color: Colors.green, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MindPalacePage()),
                        );
                      },
                    ),
                    // Wisdom Chambers
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.auto_stories, color: Colors.teal),
                      title: const Text('Wisdom Chambers', style: TextStyle(color: Colors.white)),
                      subtitle: const Text(
                        'Deep learning & study room',
                        style: TextStyle(color: Colors.green, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const WisdomChambersPage()),
                        );
                      },
                    ),
                    // Knowledge Vault (via hidden word tap)
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.book, color: Colors.indigo),
                      title: const Text('Knowledge Vault', style: TextStyle(color: Colors.white)),
                      subtitle: const Text(
                        'Historical facts & mysteries',
                        style: TextStyle(color: Colors.green, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const KnowledgeVaultPage()),
                        );
                      },
                    ),
                    
                    // Divider for new interactive features
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
                      child: Row(
                        children: [
                          Icon(Icons.explore, color: Colors.cyan, size: 16),
                          SizedBox(width: 8),
                          Text(
                            'Interactive Adventures',
                            style: TextStyle(
                              color: Colors.cyan,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Time Capsule
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.access_time, color: Colors.amber),
                      title: const Text('Time Capsule', style: TextStyle(color: Colors.white)),
                      subtitle: const Text(
                        'History, space & personal growth',
                        style: TextStyle(color: Colors.green, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const TimeCapsulePage()),
                        );
                      },
                    ),
                    
                    // Curiosity Compass
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.explore, color: Colors.cyan),
                      title: const Text('Curiosity Compass', style: TextStyle(color: Colors.white)),
                      subtitle: const Text(
                        'Adventure-based knowledge discovery',
                        style: TextStyle(color: Colors.green, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const CuriosityCompassPage()),
                        );
                      },
                    ),
                    
                    // Constellation Stories
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.star, color: Colors.yellow),
                      title: const Text('Constellation Stories', style: TextStyle(color: Colors.white)),
                      subtitle: const Text(
                        'Connect stars, unlock cosmic tales',
                        style: TextStyle(color: Colors.green, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ConstellationStoriesPage()),
                        );
                      },
                    ),
                    
                    // Secret Portal
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.api, color: Colors.purple),
                      title: const Text('Secret Portal', style: TextStyle(color: Colors.white)),
                      subtitle: const Text(
                        'Immersive learning universe',
                        style: TextStyle(color: Colors.green, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SecretPortalPage()),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
            ListTile(
              dense: true,
              leading: const Icon(Icons.logout, color: Colors.white),
              title: const Text('Logout', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                signUserOut();
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onSurface),
        elevation: 0,
      ),
      body: GestureDetector(
        onDoubleTap: () {
          _openHiddenMenu();
        },
        child: Column(
          children: [
            const SizedBox(height: 32),
            if (_selectedIndex != 2)
              Center(
                child: GestureDetector(
                  onTap: _onTitleTap,
                  onLongPress: _onTitleLongPress,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Text(
                      _titles[_selectedIndex],
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            if (_selectedIndex != 2) const SizedBox(height: 11),
            Expanded(child: _pages[_selectedIndex]),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          color: Colors.black,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 11.0),
            child: GNav(
              backgroundColor: Colors.black,
              color: Colors.white,
              activeColor: Colors.white,
              tabBackgroundColor: Colors.grey.shade800,
              gap: 4,
              padding: const EdgeInsets.all(8),
              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              tabs: const [
                GButton(icon: Icons.home, text: 'Home'),
                GButton(icon: Icons.wb_sunny, text: 'Weather'),
                GButton(icon: Icons.book, text: 'Diary'),
                GButton(icon: Icons.check_box, text: 'To-Do List'),
                GButton(icon: Icons.settings, text: 'Settings'),
                GButton(icon: Icons.person, text: 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}