import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ---------------------- DATA MODEL ----------------------
class ResumeSection {
  String title;
  List<String> items;

  ResumeSection({required this.title, required this.items});
}

// ---------------------- MAIN APP -----------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Resume Builder App",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

// ---------------------- HOME SCREEN -----------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Resume Builder App")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Go to Resume Builder"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ResumeBuilderScreen()),
            );
          },
        ),
      ),
    );
  }
}

// ---------------------- RESUME BUILDER SCREEN -----------------------
class ResumeBuilderScreen extends StatefulWidget {
  const ResumeBuilderScreen({super.key});

  @override
  State<ResumeBuilderScreen> createState() => _ResumeBuilderScreenState();
}

class _ResumeBuilderScreenState extends State<ResumeBuilderScreen> {
  List<ResumeSection> sections = [
    ResumeSection(title: "Personal Details", items: []),
    ResumeSection(title: "Education", items: []),
    ResumeSection(title: "Experience", items: []),
  ];

  void _addSection() {
    setState(() {
      sections.add(
        ResumeSection(
          title: "Section ${sections.length + 1}",
          items: [],
        ),
      );
    });
  }

  void _deleteSection(int index) {
    setState(() {
      sections.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume Builder"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addSection,
            tooltip: "Add Section",
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: sections.length,
        itemBuilder: (context, index) {
          return ResumeSectionWidget(
            section: sections[index],
            onDelete: () => _deleteSection(index),
          );
        },
      ),
    );
  }
}

// ---------------------- SECTION WIDGET -----------------------
class ResumeSectionWidget extends StatefulWidget {
  final ResumeSection section;
  final VoidCallback onDelete;

  const ResumeSectionWidget({
    super.key,
    required this.section,
    required this.onDelete,
  });

  @override
  State<ResumeSectionWidget> createState() => _ResumeSectionWidgetState();
}

class _ResumeSectionWidgetState extends State<ResumeSectionWidget> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _itemController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _titleController.text = widget.section.title;
  }

  void _addItem() {
    if (_itemController.text.trim().isEmpty) return;

    setState(() {
      widget.section.items.add(_itemController.text.trim());
      _itemController.clear();
    });
  }

  void _deleteItem(int index) {
    setState(() {
      widget.section.items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Title + Delete Button
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _titleController,
                    decoration: const InputDecoration(labelText: "Section Title"),
                    onChanged: (value) {
                      widget.section.title = value;
                    },
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: widget.onDelete,
                )
              ],
            ),

            const SizedBox(height: 10),

            // Add Item Row
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _itemController,
                    decoration: const InputDecoration(
                        hintText: "Enter item (ex: B.Tech CSE)"),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle, color: Colors.blue),
                  onPressed: _addItem,
                ),
              ],
            ),

            const SizedBox(height: 10),

            // List of Items
            Column(
              children: List.generate(
                widget.section.items.length,
                (index) {
                  return ListTile(
                    title: Text(widget.section.items[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteItem(index),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _itemController.dispose();
    super.dispose();
  }
}
