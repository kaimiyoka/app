import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class DiaryPage extends StatefulWidget {
  const DiaryPage({super.key});

  @override
  State<DiaryPage> createState() => _DiaryPageState();
}

class _DiaryPageState extends State<DiaryPage> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _entries = [];
  int? _selectedIndex;

  String mood = "😊 Calm and Beautiful";
  String weather = "☀️ Sunny";

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final date =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    final time =
        "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";

    return Scaffold(
      appBar: AppBar(
        title: const Text(''),
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Diary",
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: TextStyle(
                      fontSize: 24,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        "Mood: ",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      Flexible(
                        child: Text(mood, style: TextStyle(fontSize: 22)),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        "Time: ",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      Flexible(
                        child: Text(time, style: TextStyle(fontSize: 22)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: _entries.isEmpty
                    ? Center(
                        child: Text(
                          "Dear Diary,\n\nHow was your day?",
                          style: TextStyle(
                            fontSize: 26,
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      )
                    : ListView.builder(
                        itemCount: _entries.length,
                        itemBuilder: (context, index) => GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedIndex = index == _selectedIndex
                                  ? null
                                  : index;
                            });
                          },
                          child: Card(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            color: _selectedIndex == index
                                ? Colors.blue[50]
                                : null,
                            child: ListTile(
                              title: Text(
                                _entries[index],
                                style: const TextStyle(fontSize: 26),
                              ),
                              trailing: _selectedIndex == index
                                  ? Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: const Icon(
                                            Icons.edit,
                                            color: Colors.orange,
                                          ),
                                          onPressed: () async {
                                            // Store context references before async operations
                                            final messenger =
                                                ScaffoldMessenger.of(context);
                                            final settings =
                                                Provider.of<SettingsProvider>(
                                              context,
                                              listen: false,
                                            );

                                            _controller.text = _entries[index];
                                            final edited = await showDialog<String>(
                                              context: context,
                                              builder: (context) => AlertDialog(
                                                title: const Text('Edit Entry'),
                                                content: SizedBox(
                                                  width: double.maxFinite,
                                                  child: TextField(
                                                    controller: _controller,
                                                    maxLines: 5,
                                                    style: const TextStyle(
                                                      fontSize: 22,
                                                    ),
                                                    decoration:
                                                        const InputDecoration(
                                                          border:
                                                              OutlineInputBorder(),
                                                        ),
                                                    textInputAction:
                                                        TextInputAction.newline,
                                                    keyboardType:
                                                        TextInputType.multiline,
                                                  ),
                                                ),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () =>
                                                        Navigator.pop(
                                                          context,
                                                          null,
                                                        ),
                                                    child: const Text('Cancel'),
                                                  ),
                                                  ElevatedButton(
                                                    onPressed: () =>
                                                        Navigator.pop(
                                                          context,
                                                          _controller.text
                                                              .trim(),
                                                        ),
                                                    child: const Text('Save'),
                                                  ),
                                                ],
                                              ),
                                            );
                                            if (edited != null &&
                                                edited.isNotEmpty) {
                                              // Check for universal unlock command in edited entry
                                              if (edited.toLowerCase() ==
                                                  "hi user unlock") {
                                                settings.unlockAllFeatures();

                                                // Show success message
                                                if (mounted) {
                                                  messenger.showSnackBar(
                                                    const SnackBar(
                                                      content: Text(
                                                        '🎉 All Knowledge Quest features unlocked!',
                                                      ),
                                                      backgroundColor:
                                                          Colors.green,
                                                      duration: Duration(
                                                        seconds: 3,
                                                      ),
                                                    ),
                                                  );
                                                }
                                              }

                                              // Check for universal lock command in edited entry
                                              if (edited.toLowerCase() ==
                                                  "poen") {
                                                settings.lockAllFeatures();

                                                // Show success message
                                                if (mounted) {
                                                  messenger.showSnackBar(
                                                    const SnackBar(
                                                      content: Text(
                                                        '🔒 All Knowledge Quest features locked!',
                                                      ),
                                                      backgroundColor:
                                                          Colors.orange,
                                                      duration: Duration(
                                                        seconds: 3,
                                                      ),
                                                    ),
                                                  );
                                                }
                                              }

                                              setState(() {
                                                _entries[index] = edited;
                                                _controller.clear();
                                                _selectedIndex = null;
                                              });
                                            }
                                          },
                                        ),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.delete,
                                            color: Colors.red,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              _entries.removeAt(index);
                                              _selectedIndex = null;
                                            });
                                          },
                                        ),
                                      ],
                                    )
                                  : null,
                            ),
                          ),
                        ),
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: "Write your diary...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 18,
                        ),
                      ),
                      minLines: 2,
                      maxLines: 6, // Limited to 6 lines to prevent overflow
                      style: const TextStyle(fontSize: 24),
                      textInputAction: TextInputAction.newline,
                      keyboardType: TextInputType.multiline,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send, color: Colors.blue, size: 36),
                    onPressed: () {
                      if (_controller.text.trim().isNotEmpty) {
                        final entryText = _controller.text.trim();
                        final messenger = ScaffoldMessenger.of(context);

                        // Check for universal unlock command
                        if (entryText.toLowerCase() == "hi user unlock") {
                          final settings = Provider.of<SettingsProvider>(
                            context,
                            listen: false,
                          );
                          settings.unlockAllFeatures();

                          // Show success message
                          messenger.showSnackBar(
                            const SnackBar(
                              content: Text(
                                '🎉 All Knowledge Quest features unlocked!',
                              ),
                              backgroundColor: Colors.green,
                              duration: Duration(seconds: 3),
                            ),
                          );
                        }

                        // Check for universal lock command
                        if (entryText.toLowerCase() == "poen") {
                          final settings = Provider.of<SettingsProvider>(
                            context,
                            listen: false,
                          );
                          settings.lockAllFeatures();

                          // Show success message
                          messenger.showSnackBar(
                            const SnackBar(
                              content: Text(
                                '🔒 All Knowledge Quest features locked!',
                              ),
                              backgroundColor: Colors.orange,
                              duration: Duration(seconds: 3),
                            ),
                          );
                        }

                        setState(() {
                          _entries.insert(0, entryText);
                          _controller.clear();
                          _selectedIndex = null;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
