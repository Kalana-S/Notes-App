class Note {
  final int? id;
  final String title;
  final String? content;
  final String createdTime;
  final String? category;

  Note({
    this.id,
    required this.title,
    this.content,
    required this.createdTime,
    this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'createdTime': createdTime,
      'category': category,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      createdTime: map['createdTime'],
      category: map['category'],
    );
  }
}
