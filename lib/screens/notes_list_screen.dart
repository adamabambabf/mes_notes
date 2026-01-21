import 'package:flutter/material.dart';
import '../db/notes_database.dart';
import '../models/note.dart';

class NotesListScreen extends StatefulWidget {
  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    final data = await NotesDatabase.instance.getNotes();
    setState(() {
      notes = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[700],
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        elevation: 0,
        title: const Text(
          "Mes Notes",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        child: const Icon(Icons.add, color: Colors.indigo),
        onPressed: () {
          Navigator.pushNamed(context, '/add_note').then((_) => _loadNotes());
        },
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: notes.isEmpty
            ? const Center(
                child: Text(
                  "Aucune note pour le moment",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              )
            : ListView.builder(
                itemCount: notes.length,
                itemBuilder: (context, index) {
                  final note = notes[index];

                  return Card(
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 16),
                    child: ListTile(
                      title: Text(
                        note.titre,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),
                      subtitle: Text(
                        note.date,
                        style: const TextStyle(color: Colors.black54),
                      ),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/note_detail',
                          arguments: note,
                        ).then((_) => _loadNotes());
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}
