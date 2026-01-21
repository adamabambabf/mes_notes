class Note {
  int? id;
  String titre;
  String contenu;
  String date;

  Note({
    this.id,
    required this.titre,
    required this.contenu,
    required this.date,
  });

  // Convertir une Note en Map (pour SQLite)
  Map<String, dynamic> toMap() {
    return {'id': id, 'titre': titre, 'contenu': contenu, 'date': date};
  }

  // Convertir une Map en Note (depuis SQLite)
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      titre: map['titre'],
      contenu: map['contenu'],
      date: map['date'],
    );
  }
}
