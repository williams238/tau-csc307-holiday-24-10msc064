class Note {
  final String id;
  final String title;
  final String body;
  final DateTime updatedAt;
  final bool isPinned;
  final bool isDone;

  const Note({
    required this.id,
    required this.title,
    required this.body,
    required this.updatedAt,
    this.isPinned = false,
    this.isDone = false,
  });

  Note copyWith({bool? isPinned, bool? isDone}) => Note(
        id: id,
        title: title,
        body: body,
        updatedAt: updatedAt,
        isPinned: isPinned ?? this.isPinned,
        isDone: isDone ?? this.isDone,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
        'updatedAt': updatedAt.toIso8601String(),
        'isPinned': isPinned,
        'isDone': isDone,
      };

  factory Note.fromJson(Map<String, dynamic> json) => Note(
        id: json['id'] as String,
        title: json['title'] as String,
        body: json['body'] as String,
        updatedAt: DateTime.parse(json['updatedAt'] as String),
        isPinned: json['isPinned'] as bool,
        isDone: json['isDone'] as bool,
      );
}