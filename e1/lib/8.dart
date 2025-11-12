import 'package:flutter/material.dart';

void main() {
  runApp(const ResumeApp());
}

class ResumeApp extends StatelessWidget {
  const ResumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Resume Builder App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const ResumeHome(),
    );
  }
}

class ResumeHome extends StatefulWidget {
  const ResumeHome({super.key});

  @override
  State<ResumeHome> createState() => _ResumeHomeState();
}

class _ResumeHomeState extends State<ResumeHome> {
  final TextEditingController sectionController = TextEditingController();
  final TextEditingController itemController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // LOCAL STORAGE
  List<Map<String, dynamic>> sections = [];

  // SEARCHED LIST
  List<Map<String, dynamic>> filteredSections = [];

  @override
  void initState() {
    super.initState();
    filteredSections = sections;
  }

  // ADD SECTION
  void addSection() {
    if (sectionController.text.trim().isEmpty) return;

    setState(() {
      sections.add({
        "title": sectionController.text.trim(),
        "items": <String>[],
      });
      filteredSections = sections;
    });

    sectionController.clear();
  }

  // ADD ITEM
  void addItem(int index) {
    if (itemController.text.trim().isEmpty) return;

    setState(() {
      sections[index]["items"].add(itemController.text.trim());
      filteredSections = sections;
    });

    itemController.clear();
  }

  // DELETE SECTION
  void deleteSection(int index) {
    setState(() {
      sections.removeAt(index);
      filteredSections = sections;
    });
  }

  // DELETE ITEM
  void deleteItem(int secIndex, int itemIndex) {
    setState(() {
      sections[secIndex]["items"].removeAt(itemIndex);
      filteredSections = sections;
    });
  }

  // UPDATE SECTION NAME
  void editSectionTitle(int index) {
    TextEditingController updateController =
        TextEditingController(text: sections[index]["title"]);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Update Section Title"),
        content: TextField(controller: updateController),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text("Update"),
            onPressed: () {
              setState(() {
                sections[index]["title"] = updateController.text.trim();
                filteredSections = sections;
              });
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  // UPDATE ITEM
  void editItem(int secIndex, int itemIndex) {
    TextEditingController updateController =
        TextEditingController(text: sections[secIndex]["items"][itemIndex]);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Update Item"),
        content: TextField(controller: updateController),
        actions: [
          TextButton(
              child: const Text("Cancel"),
              onPressed: () => Navigator.pop(context)),
          TextButton(
            child: const Text("Update"),
            onPressed: () {
              setState(() {
                sections[secIndex]["items"][itemIndex] =
                    updateController.text.trim();
                filteredSections = sections;
              });
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  // SEARCH FUNCTION
  void searchItems(String query) {
    if (query.trim().isEmpty) {
      setState(() => filteredSections = sections);
      return;
    }

    query = query.toLowerCase();

    setState(() {
      filteredSections = sections.where((section) {
        final titleMatch = section["title"].toLowerCase().contains(query);

        final itemMatch = section["items"]
            .any((item) => item.toLowerCase().contains(query));

        return titleMatch || itemMatch;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Professional Resume Builder"),
        centerTitle: true,
      ),

      // BODY
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // SEARCH BAR
            TextField(
              controller: searchController,
              onChanged: searchItems,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                labelText: "Search Sections or Items",
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),

            const SizedBox(height: 12),

            // ADD SECTION FIELD
            TextField(
              controller: sectionController,
              decoration: InputDecoration(
                labelText: "Section Title",
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: addSection,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12))),
              child: const Text("Add Section"),
            ),

            const SizedBox(height: 15),

            // MAIN LIST
            Expanded(
              child: ListView.builder(
                itemCount: filteredSections.length,
                itemBuilder: (context, index) {
                  final section = filteredSections[index];

                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.only(bottom: 20),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ------------------ SECTION TITLE + EDIT + DELETE -----------------
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                section["title"],
                                style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                      onPressed: () => editSectionTitle(index),
                                      icon: const Icon(Icons.edit,
                                          color: Colors.blue)),
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () => deleteSection(index),
                                  ),
                                ],
                              )
                            ],
                          ),

                          const SizedBox(height: 10),

                          // ------------------ ITEM INPUT -----------------
                          TextField(
                            controller: itemController,
                            decoration: InputDecoration(
                              labelText: "Add Item",
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                          ),

                          const SizedBox(height: 8),

                          ElevatedButton(
                            onPressed: () => addItem(index),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12))),
                            child: const Text("Add Item"),
                          ),

                          const SizedBox(height: 12),

                          // ------------------ ITEM LIST -----------------
                          Column(
                            children: List.generate(section["items"].length,
                                (itemIndex) {
                              return Row(
                                children: [
                                  const Icon(Icons.circle, size: 9),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      section["items"][itemIndex],
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ),

                                  // EDIT
                                  IconButton(
                                    icon: const Icon(Icons.edit,
                                        color: Colors.blue),
                                    onPressed: () =>
                                        editItem(index, itemIndex),
                                  ),

                                  // DELETE
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () =>
                                        deleteItem(index, itemIndex),
                                  )
                                ],
                              );
                            }),
                          )
                        ],
                      ),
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
}
