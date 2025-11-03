import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class QuickFacebookTest extends StatelessWidget {
  const QuickFacebookTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Facebook Test')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final messenger = ScaffoldMessenger.of(context);
            try {
              final result = await AuthService().signInWithFacebook();
              if (result != null) {
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                      'Success! Welcome ${result.user?.displayName}',
                    ),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            } catch (e) {
              messenger.showSnackBar(
                SnackBar(
                  content: Text('Error: $e'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          child: const Text('Test Facebook Login'),
        ),
      ),
    );
  }
}
