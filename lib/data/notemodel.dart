class NoteModel {
  final String title;
  final String description;
  final DateTime createAt;

  NoteModel({
    required this.createAt,
    required this.description,
    required this.title,
  });

  // Convert NoteModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'createAt': createAt.toIso8601String(),
    };
  }

  // Create NoteModel from JSON
  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      createAt: DateTime.parse(json['createAt']),
      description: json['description'],
      title: json['title'],
    );
  }
}