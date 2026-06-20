class Note {
  final String id;
  final String title;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt; // ← الوقت الحقيقي للتعديل

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? createdAt;

  /// هل اتعدّلت الملاحظة بعد إنشائها؟
  bool get wasEdited =>
      updatedAt.difference(createdAt).inSeconds.abs() > 5;
}