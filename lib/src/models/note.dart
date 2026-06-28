import 'dart:convert';

class Note {
  const Note({
    required this.id,
    required this.title,
    required this.body,
    required this.shelf,
    required this.mood,
    required this.isPinned,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String title;
  final String body;
  final String shelf;
  final String mood;
  final bool isPinned;
  final DateTime createdAt;
  final DateTime updatedAt;

  String get displayTitle {
    if (title.trim().isNotEmpty) {
      return title.trim();
    }
    final firstLine = body.trim().split('\n').first.trim();
    return firstLine.isEmpty ? 'Untitled note' : firstLine;
  }

  String get previewBody {
    final compact = body.trim().replaceAll('\n', ' ');
    if (compact.length <= 96) {
      return compact;
    }
    return '${compact.substring(0, 93)}...';
  }

  Note copyWith({
    String? id,
    String? title,
    String? body,
    String? shelf,
    String? mood,
    bool? isPinned,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      shelf: shelf ?? this.shelf,
      mood: mood ?? this.mood,
      isPinned: isPinned ?? this.isPinned,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'body': body,
      'shelf': shelf,
      'mood': mood,
      'isPinned': isPinned,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as String,
      title: map['title'] as String? ?? '',
      body: map['body'] as String? ?? '',
      shelf: map['shelf'] as String? ?? 'Quick Notes',
      mood: map['mood'] as String? ?? 'coral',
      isPinned: map['isPinned'] as bool? ?? false,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory Note.fromJson(String source) =>
      Note.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
