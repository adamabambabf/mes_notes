import 'package:flutter/material.dart';
import '../db/notes_database.dart';
import '../models/note.dart';

class EditNoteScreen extends StatefulWidget {
  const EditNoteScreen({super.key});

  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  late Note note;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    note = ModalRoute.of(context)!.settings.arguments as Note;

    _titleController.text = note.titre;
    _contentController.text = note.contenu;
  }

  void _updateNote() async {
    final titre = _titleController.text.trim();
    final contenu = _contentController.text.trim();

    if (titre.isEmpty || contenu.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir tous les champs")),
      );
      return;
    }

    final updatedNote = Note(
      id: note.id,
      titre: titre,
      contenu: contenu,
      date: DateTime.now().toString().substring(0, 16),
    );

    await NotesDatabase.instance.updateNote(updatedNote);

    if (!mounted) return;

    Navigator.pop(context); // Retour aux détails ou à la liste
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[700],
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        elevation: 0,
        title: const Text(
          "Modifier la note",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Champ titre
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: "Titre",
                labelStyle: const TextStyle(color: Colors.indigo),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
              style: const TextStyle(color: Colors.black),
            ),

            const SizedBox(height: 20),

            // Champ contenu
            Expanded(
              child: TextField(
                controller: _contentController,
                maxLines: null,
                expands: true,
                decoration: InputDecoration(
                  labelText: "Contenu",
                  labelStyle: const TextStyle(color: Colors.indigo),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(color: Colors.black),
              ),
            ),

            const SizedBox(height: 20),

            // Bouton enregistrer
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _updateNote,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  "Mettre à jour",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
