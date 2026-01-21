import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/notes_list_screen.dart';
import 'screens/edit_note_screen.dart';
import 'screens/add_note_screen.dart';
import 'screens/note_detail_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mes Notes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.white,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(),
        '/notes': (context) => NotesListScreen(),
        '/edit': (context) => EditNoteScreen(),
        '/add_note': (context) => AddNoteScreen(),
        '/note_detail': (context) => NoteDetailScreen(),
      },
    );
  }
}
