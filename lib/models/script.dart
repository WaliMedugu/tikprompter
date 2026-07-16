class Script {
  final int? id;
  final String title;
  final String body;
  final int? folderId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Script({
    this.id,
    required this.title,
    required this.body,
    this.folderId,
    required this.createdAt,
    required this.updatedAt,
  });

  Script copyWith({
    int? id,
    String? title,
    String? body,
    int? folderId,
    bool clearFolder = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Script(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      folderId: clearFolder ? null : (folderId ?? this.folderId),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'folder_id': folderId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory Script.fromMap(Map<String, dynamic> map) {
    return Script(
      id: map['id'] as int?,
      title: map['title'] as String,
      body: map['body'] as String,
      folderId: map['folder_id'] as int?,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  @override
  String toString() =>
      'Script(id: $id, title: $title, folderId: $folderId, updatedAt: $updatedAt)';
}
