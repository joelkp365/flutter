import 'package:flutter/material.dart';

void main() {
  runApp(const ResumeApp());
}

class ResumeApp extends StatelessWidget {
  const ResumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Professional Resume Builder",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xfff3edff),
      ),
      home: const ResumeHomeScreen(),
    );
  }
}

class ResumeHomeScreen extends StatefulWidget {
  const ResumeHomeScreen({super.key});

  @override
  State<ResumeHomeScreen> createState() => _ResumeHomeScreenState();
}

class _ResumeHomeScreenState extends State<ResumeHomeScreen> {
  final TextEditingController sectionController = TextEditingController();
  final TextEditingController itemController = TextEditingController();

  // Local memory-based storage (NO Firebase)
  List<Map<String, dynamic>> sections = [];

  // Add a section
  void addSection() {
    if (sectionController.text.trim().isEmpty) return;

    setState(() {
      sections.add({
        "title": sectionController.text.trim(),
        "items": <String>[],
      });
    });

    sectionController.clear();
  }

  // Add item to a section
  void addItemToSection(int index) {
    if (itemController.text.trim().isEmpty) return;

    setState(() {
      sections[index]["items"].add(itemController.text.trim());
    });

    itemController.clear();
  }

  // Delete Section
  void deleteSection(int index) {
    setState(() {
      sections.removeAt(index);
    });
  }

  // Delete Item
  void deleteItem(int secIndex, int itemIndex) {
    setState(() {
      sections[secIndex]["items"].removeAt(itemIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Professional Resume Builder"),
        centerTitle: true,
      ),

      // ---------------- BODY ----------------
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Section Title Field
            TextField(
              controller: sectionController,
              decoration: InputDecoration(
                labelText: "Section Title",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Add Section Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: addSection,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Add Section",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // List of sections
            Expanded(
              child: ListView.builder(
                itemCount: sections.length,
                itemBuilder: (context, index) {
                  final section = sections[index];

                  return Card(
                    elevation: 3,
                    shadowColor: Colors.indigo.withOpacity(0.3),
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    margin: const EdgeInsets.only(bottom: 20),

                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Section Title Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                section["title"],
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => deleteSection(index),
                              )
                            ],
                          ),

                          const SizedBox(height: 10),

                          // Item Field
                          TextField(
                            controller: itemController,
                            decoration: InputDecoration(
                              labelText: "Add Item (e.g., Skills, Projects, Degree)",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => addItemToSection(index),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                "Add Item",
                                style: TextStyle(fontSize: 15),
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Display Items
                          Column(
                            children: List.generate(section["items"].length, (itemIndex) {
                              return Row(
                                children: [
                                  const Icon(Icons.circle, size: 10),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      section["items"][itemIndex],
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    onPressed: () => deleteItem(index, itemIndex),
                                  )
                                ],
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
