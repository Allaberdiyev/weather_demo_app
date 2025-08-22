import 'package:flutter/material.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final controller = TextEditingController();
  final notes = <String>[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notes")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: "Write a note"),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isEmpty) return;
                setState(() {
                  notes.add(controller.text);
                  controller.clear();
                });
              },
              child: const Text("Add Note"),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: notes.length,
                itemBuilder: (_, i) => ListTile(title: Text(notes[i])),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
