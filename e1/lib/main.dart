import 'package:flutter/material.dart';

void main() {
  runApp(const ResumeBuilderApp());
}

class ResumeBuilderApp extends StatelessWidget {
  const ResumeBuilderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resume Builder',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const ResumeBuilderHome(),
    );
  }
}

class PersonalInfo {
  String name = '';
  String email = '';
  String phone = '';
}

class Education {
  String school = '';
  String degree = '';
  String year = '';
}

class Experience {
  String jobTitle = '';
  String company = '';
  String duration = '';
}

class ResumeBuilderHome extends StatefulWidget {
  const ResumeBuilderHome({super.key});

  @override
  State<ResumeBuilderHome> createState() => _ResumeBuilderHomeState();
}

class _ResumeBuilderHomeState extends State<ResumeBuilderHome> {
  final PersonalInfo _personalInfo = PersonalInfo();
  final List<Education> _education = [];
  final List<Experience> _experience = [];
  final List<String> _skills = [];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _skillController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _skillController.dispose();
    super.dispose();
  }

  void _addEducation() {
    setState(() {
      _education.add(Education());
    });
  }

  void _addExperience() {
    setState(() {
      _experience.add(Experience());
    });
  }

  void _addSkill() {
    if (_skillController.text.isNotEmpty) {
      setState(() {
        _skills.add(_skillController.text);
        _skillController.clear();
      });
    }
  }

  void _updatePersonalInfo() {
    setState(() {
      _personalInfo.name = _nameController.text;
      _personalInfo.email = _emailController.text;
      _personalInfo.phone = _phoneController.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Builder'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Personal Info
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Personal Information', style: textTheme.titleMedium),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _nameController,
                        decoration: const InputDecoration(labelText: 'Name'),
                        onChanged: (_) => _updatePersonalInfo(),
                      ),
                      TextField(
                        controller: _emailController,
                        decoration: const InputDecoration(labelText: 'Email'),
                        keyboardType: TextInputType.emailAddress,
                        onChanged: (_) => _updatePersonalInfo(),
                      ),
                      TextField(
                        controller: _phoneController,
                        decoration: const InputDecoration(labelText: 'Phone'),
                        keyboardType: TextInputType.phone,
                        onChanged: (_) => _updatePersonalInfo(),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Education
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Education', style: textTheme.titleMedium),
                          ElevatedButton.icon(
                            onPressed: _addEducation,
                            icon: const Icon(Icons.add),
                            label: const Text('Add'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _education.length,
                        itemBuilder: (context, index) {
                          final edu = _education[index];
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  TextField(
                                    decoration: const InputDecoration(labelText: 'School'),
                                    onChanged: (value) => edu.school = value,
                                  ),
                                  TextField(
                                    decoration: const InputDecoration(labelText: 'Degree'),
                                    onChanged: (value) => edu.degree = value,
                                  ),
                                  TextField(
                                    decoration: const InputDecoration(labelText: 'Year'),
                                    onChanged: (value) => edu.year = value,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Experience
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Experience', style: textTheme.titleMedium),
                          ElevatedButton.icon(
                            onPressed: _addExperience,
                            icon: const Icon(Icons.add),
                            label: const Text('Add'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _experience.length,
                        itemBuilder: (context, index) {
                          final exp = _experience[index];
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  TextField(
                                    decoration: const InputDecoration(labelText: 'Job Title'),
                                    onChanged: (value) => exp.jobTitle = value,
                                  ),
                                  TextField(
                                    decoration: const InputDecoration(labelText: 'Company'),
                                    onChanged: (value) => exp.company = value,
                                  ),
                                  TextField(
                                    decoration: const InputDecoration(labelText: 'Duration'),
                                    onChanged: (value) => exp.duration = value,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Skills
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Skills', style: textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _skillController,
                              decoration: const InputDecoration(labelText: 'Add Skill'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: _addSkill,
                            child: const Text('Add'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: _skills.map((skill) => Chip(label: Text(skill))).toList(),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Preview
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Resume Preview', style: textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text('Name: ${_personalInfo.name}', style: textTheme.bodyLarge),
                      Text('Email: ${_personalInfo.email}'),
                      Text('Phone: ${_personalInfo.phone}'),
                      const SizedBox(height: 8),
                      Text('Education:', style: textTheme.titleSmall),
                      ..._education.map((edu) => Text('${edu.degree} from ${edu.school} (${edu.year})')),
                      const SizedBox(height: 8),
                      Text('Experience:', style: textTheme.titleSmall),
                      ..._experience.map((exp) => Text('${exp.jobTitle} at ${exp.company} (${exp.duration})')),
                      const SizedBox(height: 8),
                      Text('Skills: ${_skills.join(', ')}'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Footer
              Text(
                'Tip: Fill in the sections above to build your resume.',
                style: textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
