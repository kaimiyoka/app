import 'package:flutter/material.dart';

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  final List<String> morningItems = [
    "Wake up and drink water 💧",
    "Pray or take a moment of silence 🙏",
    "Enjoy a shower and freshen up 🚿",
    "Eat a healthy breakfast 🥣",
    "Review your plan or tasks for the day 📝",
  ];
  final List<String> afternoonItems = [
    "Eat a light, healthy lunch 🥗",
    "Get some fresh air or short walk 🌳",
    "Work/study or finish work/assignments 📚",
    "Stay hydrated & stretch from time to time 💦",
    "Enjoy a laugh or time with friends 😊",
  ];
  final List<String> eveningItems = [
    "Eat a light dinner 🍽️",
    "Reflect or journal about your day📝",
    "Prepare things for tomorrow (clothes, bag, tasks) ❤️👜",
    "Do a relaxing activity (read, pray, meditate)🧘‍♂️",
    "Sleep on time / no screens before bed😴📵",
  ];

  final List<bool> morningChecks = List.filled(5, false);
  final List<bool> afternoonChecks = List.filled(5, false);
  final List<bool> eveningChecks = List.filled(5, false);

  int? selectedMorning;
  int? selectedAfternoon;
  int? selectedEvening;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(''),
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Center(
                child: Text(
                  "",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),
              // Morning List
              _editableCard(
                title: "Morning list",
                colors: [Colors.lightBlueAccent, Colors.yellowAccent],
                items: morningItems,
                checks: morningChecks,
                selectedIndex: selectedMorning,
                onTap: (i) => setState(
                  () => selectedMorning = selectedMorning == i ? null : i,
                ),
                onChanged: (i, val) => setState(() => morningChecks[i] = val),
                onEdit: (i) =>
                    _editItem(context, morningItems, i, () => setState(() {})),
                onRemove: (i) => setState(() {
                  morningItems.removeAt(i);
                  morningChecks.removeAt(i);
                  selectedMorning = null;
                }),
                onAdd: () => _addItem(
                  context,
                  morningItems,
                  morningChecks,
                  () => setState(() {}),
                ),
              ),
              const SizedBox(height: 16),
              // Afternoon List
              _editableCard(
                title: "Afternoon List",
                colors: [Colors.orangeAccent, Colors.deepOrangeAccent],
                items: afternoonItems,
                checks: afternoonChecks,
                selectedIndex: selectedAfternoon,
                onTap: (i) => setState(
                  () => selectedAfternoon = selectedAfternoon == i ? null : i,
                ),
                onChanged: (i, val) => setState(() => afternoonChecks[i] = val),
                onEdit: (i) => _editItem(
                  context,
                  afternoonItems,
                  i,
                  () => setState(() {}),
                ),
                onRemove: (i) => setState(() {
                  afternoonItems.removeAt(i);
                  afternoonChecks.removeAt(i);
                  selectedAfternoon = null;
                }),
                onAdd: () => _addItem(
                  context,
                  afternoonItems,
                  afternoonChecks,
                  () => setState(() {}),
                ),
              ),
              const SizedBox(height: 16),
              // Evening List
              _editableCard(
                title: "Evening List",
                colors: [Colors.yellowAccent, Colors.purpleAccent],
                items: eveningItems,
                checks: eveningChecks,
                selectedIndex: selectedEvening,
                onTap: (i) => setState(
                  () => selectedEvening = selectedEvening == i ? null : i,
                ),
                onChanged: (i, val) => setState(() => eveningChecks[i] = val),
                onEdit: (i) =>
                    _editItem(context, eveningItems, i, () => setState(() {})),
                onRemove: (i) => setState(() {
                  eveningItems.removeAt(i);
                  eveningChecks.removeAt(i);
                  selectedEvening = null;
                }),
                onAdd: () => _addItem(
                  context,
                  eveningItems,
                  eveningChecks,
                  () => setState(() {}),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _editableCard({
    required String title,
    required List<Color> colors,
    required List<String> items,
    required List<bool> checks,
    required int? selectedIndex,
    required Function(int) onTap,
    required Function(int, bool) onChanged,
    required Function(int) onEdit,
    required Function(int) onRemove,
    required VoidCallback onAdd,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Center(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              SizedBox(
                width: 40,
                child: IconButton(
                  icon: const Icon(
                    Icons.add_circle,
                    color: Colors.blue,
                    size: 28,
                  ),
                  onPressed: onAdd,
                  tooltip: "Add item",
                  padding: const EdgeInsets.all(4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...List.generate(items.length, (i) {
            return GestureDetector(
              onTap: () => onTap(i),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2.0),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: checks.length > i ? checks[i] : false,
                        onChanged: (val) => onChanged(i, val ?? false),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12.0, right: 8.0),
                          child: Text(
                            items[i],
                            style: const TextStyle(fontSize: 14),
                            maxLines: selectedIndex == i ? 3 : 2,
                            overflow: TextOverflow.ellipsis,
                            softWrap: true,
                          ),
                        ),
                      ),
                      if (selectedIndex == i)
                        SizedBox(
                          width: 80,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                height: 36,
                                child: IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.orange,
                                    size: 18,
                                  ),
                                  onPressed: () => onEdit(i),
                                  tooltip: "Edit",
                                  padding: const EdgeInsets.all(4),
                                ),
                              ),
                              SizedBox(
                                height: 36,
                                child: IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                    size: 18,
                                  ),
                                  onPressed: () => onRemove(i),
                                  tooltip: "Remove",
                                  padding: const EdgeInsets.all(4),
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
          }),
        ],
      ),
    );
  }

  Future<void> _editItem(
    BuildContext context,
    List<String> items,
    int index,
    VoidCallback onUpdate,
  ) async {
    final controller = TextEditingController(text: items[index]);
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Item'),
        content: SizedBox(
          width: double.maxFinite,
          child: TextField(
            controller: controller,
            autofocus: true,
            maxLines: 3,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Enter todo item...',
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, null),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) {
      items[index] = result;
      onUpdate();
    }
  }

  Future<void> _addItem(
    BuildContext context,
    List<String> items,
    List<bool> checks,
    VoidCallback onUpdate,
  ) async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Item'),
        content: SizedBox(
          width: double.maxFinite,
          child: TextField(
            controller: controller,
            autofocus: true,
            maxLines: 3,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Enter new todo item...',
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, null),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) {
      items.add(result);
      checks.add(false);
      onUpdate();
    }
  }
}
