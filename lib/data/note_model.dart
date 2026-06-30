class Note {
    final int? id;
    final String title;
    final String description;
    // Add date
    final DateTime datetime;

    Note({this.id, required this.title, required this.description, required this.datetime});

    Map<String, dynamic> toMap() {
        return {
            'id': id,
            'title': title,
            'description': description,
            // Add date and convert to be stored
            'datetime': datetime.toIso8601String(),
        };
    }

    factory Note.fromMap(Map<String, dynamic> map) {
        return Note(
            id: map['id'],
            title: map['title'],
            description: map['description'],
            // Add date
            datetime: DateTime.parse(map['datetime']),
        );
    }
}