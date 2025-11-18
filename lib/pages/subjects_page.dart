import 'package:flutter/material.dart';
import 'subject_detail_page.dart';

class SubjectsPage extends StatefulWidget {
  const SubjectsPage({super.key});

  @override
  State<SubjectsPage> createState() => _SubjectsPageState();
}

class _SubjectsPageState extends State<SubjectsPage> {
  List<Map<String, String>> subjects = [
    {"code": "CS201", "title": "Human Computer Interaction 2"},
    {"code": "CS201", "title": "Data Structures"},
    {"code": "MS201", "title": "Discrete Mathematics 2"},
    {"code": "PE201", "title": "PE"},
    {"code": "PT 201", "title": "Platform Technologies"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.indigo[50],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.menu_book, size: 34),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Subjects', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                          SizedBox(height: 4),
                          Text('Tap a subject to view details.'),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _addSampleSubject,
                      child: const Text('Add'),
                    )
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: subjects.length,
                  itemBuilder: (context, idx) {
                    final item = subjects[idx];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        leading: CircleAvatar(child: Text(item['code']!.substring(0, 2))),
                        title: Text(item['title'] ?? ''),
                        subtitle: Text(item['code'] ?? ''),
                        trailing: IconButton(
                          icon: const Icon(Icons.arrow_forward_ios, size: 18),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SubjectDetailPage(
                                  subjectCode: item['code']!,
                                  subjectTitle: item['title']!,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addSampleSubject() {
    setState(() {
      final newIndex = subjects.length + 1;
      subjects.add({"code": "NEW$newIndex", "title": "New Subject $newIndex"});
    });
  }
}
