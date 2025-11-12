import 'package:flutter/material.dart';

void main() {
  runApp(const ResumeApp());
}

class ResumeApp extends StatelessWidget {
  const ResumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Login + Resume Builder",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const LoginScreen(),
    );
  }
}

// =======================================================
// ✅ LOGIN SCREEN
// =======================================================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  String errorMsg = "";

  void login() {
    String user = userController.text.trim();
    String pass = passController.text.trim();

    if (user == "joel" && pass == "1234") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ResumeHome()),
      );
    } else {
      setState(() {
        errorMsg = "Invalid username or password!";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffeae4ff),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          width: 350,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Login",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),

              TextField(
                controller: userController,
                decoration: InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: passController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),

              const SizedBox(height: 15),

              if (errorMsg.isNotEmpty)
                Text(
                  errorMsg,
                  style: const TextStyle(color: Colors.red),
                ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Login"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// =======================================================
// ✅ RESUME BUILDER APP (SEARCH + ADD + UPDATE + DELETE)
// =======================================================
class ResumeHome extends StatefulWidget {
  const ResumeHome({super.key});

  @override
  State<ResumeHome> createState() => _ResumeHomeState();
}

class _ResumeHomeState extends State<ResumeHome> {
  final TextEditingController sectionController = TextEditingController();
  final TextEditingController itemController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  List<Map<String, dynamic>> sections = [];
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

  // UPDATE SECTION TITLE
  void editSection(int index) {
    TextEditingController update = TextEditingController(
      text: sections[index]["title"],
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Update Section"),
        content: TextField(controller: update),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text("Update"),
            onPressed: () {
              setState(() {
                sections[index]["title"] = update.text.trim();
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
    TextEditingController update = TextEditingController(
      text: sections[secIndex]["items"][itemIndex],
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Update Item"),
        content: TextField(controller: update),
        actions: [
          TextButton(
              child: const Text("Cancel"),
              onPressed: () => Navigator.pop(context)),
          TextButton(
            child: const Text("Update"),
            onPressed: () {
              setState(() {
                sections[secIndex]["items"][itemIndex] = update.text.trim();
                filteredSections = sections;
              });
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  // SEARCH
  void search(String query) {
    query = query.toLowerCase();

    if (query.isEmpty) {
      setState(() => filteredSections = sections);
      return;
    }

    setState(() {
      filteredSections = sections.where((section) {
        bool titleMatch =
            section["title"].toLowerCase().contains(query);

        bool itemMatch = section["items"]
            .any((item) => item.toLowerCase().contains(query));

        return titleMatch || itemMatch;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume Builder"),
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
              onChanged: search,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                labelText: "Search",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),

            const SizedBox(height: 12),

            // ADD SECTION FIELD
            TextField(
              controller: sectionController,
              decoration: InputDecoration(
                labelText: "Section Title",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),

            const SizedBox(height: 8),

            ElevatedButton(
              onPressed: addSection,
              child: const Text("Add Section"),
            ),

            const SizedBox(height: 15),

            // LIST VIEW
            Expanded(
              child: ListView.builder(
                itemCount: filteredSections.length,
                itemBuilder: (context, index) {
                  final section = filteredSections[index];

                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          // TITLE + EDIT + DELETE
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                section["title"],
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit,
                                        color: Colors.blue),
                                    onPressed: () => editSection(index),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () =>
                                        deleteSection(index),
                                  ),
                                ],
                              )
                            ],
                          ),

                          const SizedBox(height: 10),

                          // ITEM FIELD
                          TextField(
                            controller: itemController,
                            decoration: InputDecoration(
                              labelText: "Add Item",
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(12),
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          ElevatedButton(
                            onPressed: () => addItem(index),
                            child: const Text("Add Item"),
                          ),

                          const SizedBox(height: 10),

                          // ITEM LIST
                          Column(
                            children: List.generate(
                                section["items"].length,
                                (itemIndex) {
                              return Row(
                                children: [
                                  const Icon(Icons.circle, size: 9),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      section["items"][itemIndex],
                                      style:
                                          const TextStyle(fontSize: 16),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.edit,
                                        color: Colors.blue),
                                    onPressed: () => editItem(
                                        index, itemIndex),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () => deleteItem(
                                        index, itemIndex),
                                  ),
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
