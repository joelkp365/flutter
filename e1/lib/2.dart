import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class SectionData {
  String title;
  String description;

  SectionData({required this.title, this.description = ""});
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<SectionData> sections = [
    SectionData(title: "Education"),
    SectionData(title: "Skills"),
    SectionData(title: "Projects"),
  ];

  int sectionCount = 3;

  void _addSection() {
    setState(() {
      sectionCount++;
      sections.add(SectionData(title: "Section $sectionCount"));
    });
  }

  void _generateCV() {
    String finalCV = "";

    for (var sec in sections) {
      finalCV += "### ${sec.title}\n${sec.description}\n\n";
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Generated CV"),
        content: SingleChildScrollView(
          child: Text(finalCV),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Resume Builder",
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Resume Builder',
            style: TextStyle(letterSpacing: 2),
          ),
          actions: [
            IconButton(
              onPressed: _addSection,
              icon: const Icon(Icons.add),
              tooltip: "Add Section",
              color: Colors.white,
            ),
          ],
        ),

        floatingActionButton: FloatingActionButton.extended(
          onPressed: _generateCV,
          label: const Text("Generate CV"),
          icon: const Icon(Icons.picture_as_pdf),
        ),

        body: ListView.builder(
          itemCount: sections.length,
          itemBuilder: (context, index) {
            return ResumeSection(
              title: sections[index].title,
              onChanged: (value) {
                sections[index].description = value;
              },
            );
          },
        ),
      ),
    );
  }
}

class ResumeSection extends StatefulWidget {
  final String title;
  final Function(String) onChanged;

  const ResumeSection({
    super.key,
    required this.title,
    required this.onChanged,
  });

  @override
  State<ResumeSection> createState() => _ResumeSectionState();
}

class _ResumeSectionState extends State<ResumeSection> {
  final TextEditingController _descController = TextEditingController();

  @override
  void dispose() {
    _descController.dispose();
    super.dispose();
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
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Multi-line CV Details Input
            TextField(
              controller: _descController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: "Enter details for this section...",
                border: OutlineInputBorder(),
              ),
              onChanged: widget.onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
