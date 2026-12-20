import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'models/note.dart';
import 'router/app_router.gr.dart';

@RoutePage()
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final List<Note> _notes = [];

  Future<void> _openNewNote() async {
    final note = await context.router.push<Note>(const DetailRoute());
    if (note != null) {
      setState(() => _notes.add(note));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Заметки')),
      body: _notes.isEmpty
          ? const Center(child: Text('Заметок пока нет'))
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                final note = _notes[index];
                return Card(
                  child: ListTile(
                    title: Text(note.title),
                    subtitle: Text(note.body),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openNewNote,
        child: const Icon(Icons.add),
      ),
    );
  }
}
