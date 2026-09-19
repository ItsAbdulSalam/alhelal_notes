import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:notes_app/features/notes/presentaion/cubit/auth_cubit.dart';
import 'package:notes_app/features/notes/presentaion/cubit/locale_cubit.dart';
import 'package:notes_app/features/notes/presentaion/cubit/notes_cubit.dart';
import 'package:notes_app/features/notes/presentaion/cubit/profile_cubit.dart';
import 'package:notes_app/features/notes/presentaion/cubit/themecubit.dart';
import 'package:notes_app/features/notes/presentaion/pages/login_page.dart';
import 'package:notes_app/l10n/app_localizations.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  String _getCurrentLanguageName(String code) {
    switch (code) {
      case 'ar':
        return 'العربية';
      case 'tr':
        return 'Türkçe';
      case 'en':
      default:
        return 'English';
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = context.watch<ThemeCubit>().isDark;
    final currentLocale = context.watch<LocaleCubit>().state;
    final colorScheme = Theme.of(context).colorScheme;
    final email = Supabase.instance.client.auth.currentUser?.email ?? '';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.settingsTab,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Column(
            children: [
              // ── Profile Card ──────────────────────────
              _ProfileCard(email: email),

              const SizedBox(height: 12),

              // ── كل Section تأخذ حصة متساوية من المساحة ──
              Expanded(
                child: Column(
                  children: [
                    // PREFERENCES
                    Expanded(
                      flex: 2,
                      child: _SettingsCard(
                        children: [
                          Expanded(
                            child: _SettingsTile(
                              icon: Icons.dark_mode_outlined,
                              iconColor: const Color(0xFF5C6BC0),
                              title: l10n.darkMode,
                              trailing: Switch.adaptive(
                                value: isDark,
                                onChanged: (_) =>
                                    context.read<ThemeCubit>().toggleTheme(),
                                activeColor: colorScheme.primary,
                              ),
                            ),
                          ),
                          _HorizontalDivider(),
                          Expanded(
                            child: _SettingsTile(
                              icon: Icons.language_outlined,
                              iconColor: const Color(0xFF26C6DA),
                              title: l10n.language,
                              subtitle: _getCurrentLanguageName(
                                currentLocale.languageCode,
                              ),
                              trailing: Icon(
                                Icons.chevron_right,
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.4,
                                ),
                                size: 20,
                              ),
                              onTap: () => _showLanguageSheet(context),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // DATA
                    Expanded(
                      flex: 1,
                      child: _SettingsCard(
                        children: [
                          Expanded(
                            child: _SettingsTile(
                              icon: Icons.delete_sweep_outlined,
                              iconColor: const Color(0xFFEF5350),
                              title: l10n.clearAllNotes,
                              subtitle: l10n.clearNotesSubtitle,
                              trailing: Icon(
                                Icons.chevron_right,
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.4,
                                ),
                                size: 20,
                              ),
                              onTap: () => _showClearDialog(context),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ABOUT
                    Expanded(
                      flex: 2,
                      child: _SettingsCard(
                        children: [
                          Expanded(
                            child: _SettingsTile(
                              icon: Icons.info_outline_rounded,
                              iconColor: const Color(0xFF5C6BC0),
                              title: l10n.about,
                              subtitle: 'Alhelal Notes v1.0.0',
                              trailing: Icon(
                                Icons.chevron_right,
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.4,
                                ),
                                size: 20,
                              ),
                              onTap: () => _showAboutDialog(context),
                            ),
                          ),
                          _HorizontalDivider(),
                          Expanded(
                            child: _SettingsTile(
                              icon: Icons.star_outline_rounded,
                              iconColor: const Color(0xFFFFCA28),
                              title: l10n.rateApp,
                              trailing: Icon(
                                Icons.chevron_right,
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.4,
                                ),
                                size: 20,
                              ),
                              onTap: () => _showRateDialog(context),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // SIGN OUT
                    Expanded(
                      flex: 1,
                      child: _SettingsCard(
                        children: [
                          Expanded(
                            child: _SettingsTile(
                              icon: Icons.logout_rounded,
                              iconColor: const Color(0xFFEF5350),
                              title: l10n.signOut,
                              titleColor: const Color(0xFFEF5350),
                              trailing: Icon(
                                Icons.chevron_right,
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.4,
                                ),
                                size: 20,
                              ),
                              onTap: () => _showSignOutDialog(context),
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
      ),
    );
  }

  void _showSignOutDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authCubit = context.read<AuthCubit>();
    showDialog(
      context: context,
      builder: (_) => _ConfirmDialog(
        title: l10n.signOut,
        content: l10n.signOutConfirmMessage,
        cancelLabel: l10n.cancel,
        confirmLabel: l10n.signOut,
        confirmColor: const Color(0xFFEF5350),
        onConfirm: () async {
          await authCubit.logout();
          if (context.mounted) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const LoginPage()),
              (_) => false,
            );
          }
        },
      ),
    );
  }

  void _showClearDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final notesCubit = context.read<NotesCubit>();
    showDialog(
      context: context,
      builder: (_) => _ConfirmDialog(
        title: l10n.clearAllNotes,
        content: l10n.clearAllNotesConfirmMessage,
        cancelLabel: l10n.cancel,
        confirmLabel: l10n.deleteAll,
        confirmColor: const Color(0xFFEF5350),
        onConfirm: () async {
          await notesCubit.clearAllNotes();
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.allNotesDeleted),
                backgroundColor: Colors.red[400],
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }
        },
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showAboutDialog(
      context: context,
      applicationName: l10n.appName,
      applicationVersion: '1.0.0',
      applicationIcon: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF66BB6A), Color(0xFF388E3C)],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.sticky_note_2_rounded,
          color: Colors.white,
          size: 26,
        ),
      ),
      children: [Text(l10n.aboutAppDescription)],
    );
  }

  void _showRateDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    int selected = 0;
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: Text(
            l10n.rateApp,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.rateExperience),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) {
                  final star = i + 1;
                  return GestureDetector(
                    onTap: () => setDialogState(() => selected = star),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Icon(
                        star <= selected ? Icons.star : Icons.star_outline,
                        color: const Color(0xFFFFCA28),
                        size: 32,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                l10n.cancel,
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
            ElevatedButton(
              onPressed: selected == 0
                  ? null
                  : () {
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.rateThanks),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF66BB6A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(l10n.rateSubmit),
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageSheet(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeCubit = context.read<LocaleCubit>();

    const languages = [
      ('English', '🇺🇸', 'en'),
      ('العربية', '🇸🇦', 'ar'),
      ('Türkçe', '🇹🇷', 'tr'),
    ];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                l10n.selectLanguage,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
            ...languages.map(
              (lang) => ListTile(
                leading: Text(lang.$2, style: const TextStyle(fontSize: 22)),
                title: Text(lang.$1),
                onTap: () {
                  localeCubit.changeLocale(lang.$3);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════
// Private Widgets
// ══════════════════════════════════════════════════════

class _ProfileCard extends StatelessWidget {
  final String email;
  const _ProfileCard({required this.email});

  String _getInitials(String email) {
    if (email.isEmpty) return '?';
    final name = email.split('@').first;
    final parts = name.split(RegExp(r'[._-]'));
    if (parts.length >= 2 && parts[0].isNotEmpty && parts[1].isNotEmpty) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF66BB6A), Color(0xFF388E3C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF66BB6A).withValues(alpha: 0.4),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.read<ProfileCubit>().pickAndUploadAvatar(),
            child: BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
                final url = state is ProfileLoaded ? state.avatarUrl : null;
                final isLoading = state is ProfileLoading;

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.25),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.5),
                          width: 2,
                        ),
                      ),
                      child: ClipOval(
                        child: isLoading
                            ? const Center(
                                child: SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.5,
                                  ),
                                ),
                              )
                            : url != null
                            ? Image.network(
                                url,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => _InitialsWidget(
                                  initials: _getInitials(email),
                                ),
                              )
                            : _InitialsWidget(initials: _getInitials(email)),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          size: 11,
                          color: Color(0xFF388E3C),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.appName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  email,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InitialsWidget extends StatelessWidget {
  final String initials;
  const _InitialsWidget({required this.initials});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        initials,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          width: 0.5,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final Color? titleColor;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    this.titleColor,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 19),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: titleColor ?? colorScheme.onSurface,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 11,
                        color: colorScheme.onSurface.withValues(alpha: 0.45),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

class _HorizontalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 0.5,
      thickness: 0.5,
      indent: 66,
      endIndent: 16,
      color: Theme.of(
        context,
      ).colorScheme.outlineVariant.withValues(alpha: 0.4),
    );
  }
}

class _ConfirmDialog extends StatelessWidget {
  final String title;
  final String content;
  final String cancelLabel;
  final String confirmLabel;
  final Color confirmColor;
  final VoidCallback onConfirm;

  const _ConfirmDialog({
    required this.title,
    required this.content,
    required this.cancelLabel,
    required this.confirmLabel,
    required this.confirmColor,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      content: Text(content),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(cancelLabel, style: TextStyle(color: Colors.grey[600])),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            onConfirm();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: confirmColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(confirmLabel),
        ),
      ],
    );
  }
}
