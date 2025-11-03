import 'package:flutter/material.dart';
import '../services/notification_service.dart';

class NotificationDemoPage extends StatefulWidget {
  const NotificationDemoPage({super.key});

  @override
  State<NotificationDemoPage> createState() => _NotificationDemoPageState();
}

class _NotificationDemoPageState extends State<NotificationDemoPage> {
  int _notificationId = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Demo'),
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Flutter Local Notifications Demo',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Immediate notifications
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Immediate Notifications',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    ElevatedButton(
                      onPressed: () async {
                        await NotificationService().showNotification(
                          id: _notificationId++,
                          title: '👋 Hello!',
                          body: 'This is a simple notification',
                          payload: 'simple_notification',
                        );
                      },
                      child: const Text('Show Simple Notification'),
                    ),

                    const SizedBox(height: 8),

                    ElevatedButton(
                      onPressed: () async {
                        await NotificationService().showAchievementNotification(
                          'You completed your first notification test!',
                        );
                      },
                      child: const Text('🏆 Achievement Notification'),
                    ),

                    const SizedBox(height: 8),

                    ElevatedButton(
                      onPressed: () async {
                        await NotificationService().showWeatherNotification(
                          'It\'s 25°C and sunny in Manila, Philippines',
                        );
                      },
                      child: const Text('🌤️ Weather Notification'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Scheduled notifications
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Scheduled Notifications',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    ElevatedButton(
                      onPressed: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        
                        final scheduledTime = DateTime.now().add(
                          const Duration(seconds: 10),
                        );
                        await NotificationService().scheduleNotification(
                          id: _notificationId++,
                          title: '⏰ Scheduled Notification',
                          body:
                              'This notification was scheduled 10 seconds ago',
                          scheduledDate: scheduledTime,
                          payload: 'scheduled_notification',
                        );

                        if (mounted) {
                          messenger.showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Notification scheduled for 10 seconds from now',
                              ),
                              duration: Duration(seconds: 3),
                            ),
                          );
                        }
                      },
                      child: const Text('Schedule Notification (10s)'),
                    ),

                    const SizedBox(height: 8),

                    ElevatedButton(
                      onPressed: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        
                        final scheduledTime = DateTime.now().add(
                          const Duration(minutes: 1),
                        );
                        await NotificationService().scheduleNotification(
                          id: _notificationId++,
                          title: '📝 Diary Reminder',
                          body: 'Don\'t forget to write in your diary!',
                          scheduledDate: scheduledTime,
                          payload: 'diary_reminder',
                        );

                        if (mounted) {
                          messenger.showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Diary reminder scheduled for 1 minute from now',
                              ),
                              duration: Duration(seconds: 3),
                            ),
                          );
                        }
                      },
                      child: const Text('Schedule Diary Reminder (1m)'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Repeating notifications
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Repeating Notifications',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    ElevatedButton(
                      onPressed: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        
                        await NotificationService()
                            .scheduleDailyDiaryReminder();

                        if (mounted) {
                          messenger.showSnackBar(
                            const SnackBar(
                              content: Text('Daily diary reminder activated'),
                              duration: Duration(seconds: 3),
                            ),
                          );
                        }
                      },
                      child: const Text('📅 Daily Diary Reminder'),
                    ),

                    const SizedBox(height: 8),

                    ElevatedButton(
                      onPressed: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        
                        await NotificationService()
                            .scheduleMentalHealthCheckIn();

                        if (mounted) {
                          messenger.showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Weekly mental health check-in activated',
                              ),
                              duration: Duration(seconds: 3),
                            ),
                          );
                        }
                      },
                      child: const Text('💚 Weekly Mental Health Check-in'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Notification management
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Notification Management',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _showPendingNotifications(),
                            child: const Text('📋 View Pending'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () async {
                              final messenger = ScaffoldMessenger.of(context);
                              
                              await NotificationService()
                                  .cancelAllNotifications();

                              if (mounted) {
                                messenger.showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'All notifications cancelled',
                                    ),
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('🗑️ Cancel All'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ℹ️ Information',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• Notifications require permission on Android 13+\\n'
                    '• Some features may not work in debug mode\\n'
                    '• Scheduled notifications persist across app restarts\\n'
                    '• Cancel all notifications before testing to avoid conflicts',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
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

  Future<void> _showPendingNotifications() async {
    final pending = await NotificationService().getPendingNotifications();

    if (!mounted) return;

    await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Pending Notifications'),
        content: Text(
          pending.isEmpty
              ? 'No pending notifications'
              : 'Pending: ${pending.length} notifications\\n\\n${pending.map((n) => '• ${n.title}').join('\\n')}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
