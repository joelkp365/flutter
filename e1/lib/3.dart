import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Resume Section Model
class ResumeSection {
  String title;
  List<String> items;

  ResumeSection({required this.title, required this.items});
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<ResumeSection> sections = [
    ResumeSection(title: "Personal Details", items: []),
    ResumeSection(title: "Education", items: []),
    ResumeSection(title: "Experience", items: []),
  ];

  void _addSection() {
    setState(() {
      sections.add(
        ResumeSection(title: "Section ${sections.length + 1}", items: []),
      );
    });
  }

  void _deleteSection(int index) {
    setState(() {
      sections.removeAt(index);
    });
  }

  void _renameSections() {
    for (int i = 0; i < sections.length; i++) {
      if (sections[i].title.startsWith("Section")) {
        sections[i].title = "Section ${i + 1}";
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Professional Resume Builder",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Resume Builder",
            style: TextStyle(letterSpacing: 1.5),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              tooltip: "Add New Section",
              onPressed: _addSection,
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
        floatingActionButton: FloatingActionButton(
          onPressed: _addSection,
          child: const Icon(Icons.add),
          tooltip: "Add Section",
        ),
      ),
    );
  }
}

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
  final TextEditingController _itemController = TextEditingController();
  final TextEditingController _sectionTitleController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _sectionTitleController.text = widget.section.title;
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
            // Title + Delete section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: TextField(
                    controller: _sectionTitleController,
                    decoration: const InputDecoration(
                      labelText: "Section Title",
                    ),
                    onChanged: (value) {
                      widget.section.title = value;
                    },
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: widget.onDelete,
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Add new entry
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _itemController,
                    decoration: const InputDecoration(
                      hintText: "Enter details (e.g., B.Tech in CSE)",
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle, color: Colors.blue),
                  onPressed: _addItem,
                ),
              ],
            ),

            const SizedBox(height: 10),

            // List of entries
            Column(
              children: List.generate(widget.section.items.length, (index) {
                return ListTile(
                  title: Text(widget.section.items[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteItem(index),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _itemController.dispose();
    _sectionTitleController.dispose();
    super.dispose();
  }
}
