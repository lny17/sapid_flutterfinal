import 'package:flutter/material.dart';

class SubjectDetailPage extends StatelessWidget {
  final String subjectCode;
  final String subjectTitle;
  const SubjectDetailPage({
    super.key,
    required this.subjectCode,
    required this.subjectTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(subjectTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(subjectTitle, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text('Code: $subjectCode', style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: const [
                    Text('Description', style: TextStyle(fontWeight: FontWeight.w600)),
                    SizedBox(height: 6),
                    Text('This page can contain subject details, syllabus, schedule, and resources.'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
