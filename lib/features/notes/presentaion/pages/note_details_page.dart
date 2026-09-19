import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:notes_app/features/notes/domain/entities/note.dart';
import 'package:notes_app/features/notes/presentaion/cubit/notes_cubit.dart';
import 'package:notes_app/features/notes/presentaion/pages/edit_note_page.dart';
import 'package:notes_app/features/notes/presentaion/widgets/note_card.dart';
import 'package:notes_app/l10n/app_localizations.dart';

class NoteDetailsPage extends StatelessWidget {
  final Note note;
  final Color cardColor;

  const NoteDetailsPage({
    super.key,
    required this.note,
    required this.cardColor,
  });

  String _formatDate(DateTime date, AppLocalizations l10n, String locale) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    final d = DateTime(date.year, date.month, date.day);

    if (d == today) return "${l10n.today}, ${DateFormat('HH:mm').format(date)}";
    if (d == yesterday) {
      return "${l10n.yesterday}, ${DateFormat('HH:mm').format(date)}";
    }
    return DateFormat('MMM dd, yyyy  •  HH:mm', locale).format(date);
  }

  int _colorIndex() {
    for (int i = 0; i < 6; i++) {
      if (NoteCard.getColor(i) == cardColor) return i;
    }
    return 0;
  }

  void _confirmDelete(BuildContext context, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          l10n.deleteNoteTitle,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Text(l10n.deleteNoteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel, style: TextStyle(color: Colors.grey[600])),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await context.read<NotesCubit>().deleteNote(note.id);
              if (context.mounted) Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red[400],
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final idx = _colorIndex();
    final gradient = NoteCard.getGradient(idx);
    final isYellow = idx == 2;
    final headerTextColor = isYellow ? const Color(0xFF1A1A1A) : Colors.white;
    final headerSubColor = isYellow
        ? const Color(0xFF1A1A1A).withValues(alpha: 0.6)
        : Colors.white.withValues(alpha: 0.75);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Column(
        children: [
          // ── Gradient Header ───────────────────────────
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
              boxShadow: [
                BoxShadow(
                  color: gradient[0].withValues(alpha: 0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  top: -30,
                  right: -30,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.06),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: -20,
                  child: Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.05),
                    ),
                  ),
                ),

                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 4, 8, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // AppBar row
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.arrow_back_ios_new,
                                color: headerTextColor,
                                size: 20,
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                            const Spacer(),
                            IconButton(
                              icon: Icon(
                                Icons.edit_outlined,
                                color: headerTextColor,
                                size: 22,
                              ),
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => EditNotePage(
                                    note: note,
                                    cardColor: cardColor,
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.delete_outline,
                                color: headerTextColor,
                                size: 22,
                              ),
                              onPressed: () => _confirmDelete(context, l10n),
                            ),
                          ],
                        ),

                        // Title + timestamps
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                note.title,
                                style: TextStyle(
                                  color: headerTextColor,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: -0.3,
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(height: 10),

                              // Created
                              Row(
                                children: [
                                  Icon(
                                    Icons.add_circle_outline,
                                    color: headerSubColor,
                                    size: 13,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    '${l10n.createdOn}  ${_formatDate(note.createdAt, l10n, locale)}',
                                    style: TextStyle(
                                      color: headerSubColor,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),

                              // Edited
                              if (note.wasEdited) ...[
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.edit_outlined,
                                      color: headerTextColor.withValues(
                                        alpha: 0.9,
                                      ),
                                      size: 13,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      '${l10n.edited}  ${_formatDate(note.updatedAt, l10n, locale)}',
                                      style: TextStyle(
                                        color: headerTextColor.withValues(
                                          alpha: 0.9,
                                        ),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Content ───────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
              child: Text(
                note.content,
                style: TextStyle(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.85),
                  fontSize: 16,
                  height: 1.75,
                  letterSpacing: 0.1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
