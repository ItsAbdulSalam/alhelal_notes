import 'package:flutter/material.dart';
import 'package:notes_app/features/notes/domain/entities/note.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final int index;
  final VoidCallback? onTap;

  const NoteCard({
    super.key,
    required this.note,
    required this.index,
    this.onTap,
  });

  static const List<List<Color>> _gradients = [
    [Color(0xFF66BB6A), Color(0xFF2E7D32)],
    [Color(0xFFEF5350), Color(0xFFB71C1C)],
    [Color(0xFFFFCA28), Color(0xFFF57F17)],
    [Color(0xFF5C6BC0), Color(0xFF1A237E)],
    [Color(0xFFEC407A), Color(0xFF880E4F)],
    [Color(0xFF26C6DA), Color(0xFF006064)],
  ];

  static Color getColor(int index) =>
      _gradients[index % _gradients.length][0];

  static List<Color> getGradient(int index) =>
      _gradients[index % _gradients.length];

  Color _textColor(int index) {
    if (index % _gradients.length == 2) return const Color(0xFF1A1A1A);
    return Colors.white;
  }

  Color _subTextColor(int index) {
    if (index % _gradients.length == 2) {
      return const Color(0xFF1A1A1A).withValues(alpha: 0.6);
    }
    return Colors.white.withValues(alpha: 0.75);
  }

  /// يعرض وقت التعديل إن وُجد، وإلا وقت الإنشاء
  String _displayDate() {
    final date = note.wasEdited ? note.updatedAt : note.createdAt;
    final now = DateTime.now();
    final diff = now.difference(date);

    String timeStr;
    if (diff.inDays == 0) {
      final h = date.hour.toString().padLeft(2, '0');
      final m = date.minute.toString().padLeft(2, '0');
      timeStr = '$h:$m';
    } else if (diff.inDays == 1) {
      timeStr = 'Yesterday';
    } else if (diff.inDays < 7) {
      timeStr = '${diff.inDays}d ago';
    } else {
      timeStr = '${date.day}/${date.month}/${date.year}';
    }

    // أضف بادئة "Edited" إن كانت معدّلة
    return note.wasEdited ? 'Edited $timeStr' : 'Today, $timeStr';
  }

  @override
  Widget build(BuildContext context) {
    final gradient = getGradient(index);
    final textColor = _textColor(index);
    final subColor = _subTextColor(index);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: gradient[0].withValues(alpha: 0.45),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            // دوائر زخرفية
            Positioned(
              top: -18,
              right: -18,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.07),
                ),
              ),
            ),
            Positioned(
              bottom: -24,
              left: -10,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.05),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        note.title,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Container(
                        height: 0.8,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(1),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        note.content,
                        style: TextStyle(
                          color: subColor,
                          fontSize: 12.5,
                          height: 1.5,
                        ),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),

                  // Footer
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              note.wasEdited
                                  ? Icons.edit_outlined
                                  : Icons.access_time_rounded,
                              size: 11,
                              color: subColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _displayDate(),
                              style: TextStyle(
                                color: subColor,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            size: 13,
                            color: textColor,
                          ),
                        ),
                        
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}