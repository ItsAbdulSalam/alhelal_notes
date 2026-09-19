import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:notes_app/features/notes/presentaion/pages/notes_page.dart';
import 'package:notes_app/features/notes/presentaion/pages/search_page.dart';
import 'package:notes_app/features/notes/presentaion/pages/settings_page.dart';
import 'package:notes_app/l10n/app_localizations.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> with TickerProviderStateMixin {
  int _currentIndex = 0;

  // controller لكل tab
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _scaleAnims;
  late final List<Animation<double>> _opacityAnims;

  // Page transition controller
  late final AnimationController _pageController;
  late final Animation<double> _pageFade;
  late final Animation<Offset> _pageSlide;

  final List<Widget> _pages = const [NotesPage(), SearchPage(), SettingsPage()];

  // ignore: unused_field
  int _previousIndex = 0;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(
      3,
      (i) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300),
      ),
    );

    _scaleAnims = _controllers.map((c) {
      return TweenSequence<double>([
        TweenSequenceItem(
          tween: Tween(
            begin: 1.0,
            end: 0.75,
          ).chain(CurveTween(curve: Curves.easeIn)),
          weight: 40,
        ),
        TweenSequenceItem(
          tween: Tween(
            begin: 0.75,
            end: 1.1,
          ).chain(CurveTween(curve: Curves.easeOut)),
          weight: 40,
        ),
        TweenSequenceItem(
          tween: Tween(
            begin: 1.1,
            end: 1.0,
          ).chain(CurveTween(curve: Curves.easeInOut)),
          weight: 20,
        ),
      ]).animate(c);
    }).toList();

    _opacityAnims = _controllers.map((c) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(parent: c, curve: Curves.easeOut));
    }).toList();

    // Page transition
    _pageController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );

    _pageFade = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _pageController, curve: Curves.easeOut));

    _pageSlide = Tween<Offset>(begin: const Offset(0.04, 0), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _pageController, curve: Curves.easeOutCubic),
        );

    // شغّل الـ animation للـ tab الأول
    _controllers[0].forward();
    _pageController.forward();
  }

  void _onTabTapped(int index) {
    if (index == _currentIndex) return;

    HapticFeedback.lightImpact();

    // reset الـ tab القديم
    _controllers[_currentIndex].reverse();

    setState(() {
      _previousIndex = _currentIndex;
      _currentIndex = index;
    });

    // شغّل الـ tab الجديد
    _controllers[index].forward(from: 0);

    // page transition
    _pageController.forward(from: 0);
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final items = [
      _NavItem(
        icon: Icons.sticky_note_2_outlined,
        activeIcon: Icons.sticky_note_2_rounded,
        label: l10n.notesTab,
      ),
      _NavItem(
        icon: Icons.search_outlined,
        activeIcon: Icons.search_rounded,
        label: l10n.searchTab,
      ),
      _NavItem(
        icon: Icons.settings_outlined,
        activeIcon: Icons.settings_rounded,
        label: l10n.settingsTab,
      ),
    ];

    return Scaffold(
      body: AnimatedBuilder(
        animation: _pageController,
        builder: (_, child) => FadeTransition(
          opacity: _pageFade,
          child: SlideTransition(position: _pageSlide, child: child),
        ),
        child: IndexedStack(index: _currentIndex, children: _pages),
      ),
      bottomNavigationBar: _CustomNavBar(
        currentIndex: _currentIndex,
        items: items,
        controllers: _controllers,
        scaleAnims: _scaleAnims,
        opacityAnims: _opacityAnims,
        onTap: _onTabTapped,
        colorScheme: colorScheme,
        isDark: isDark,
      ),
    );
  }
}

// ══════════════════════════════════════════════════════
// Custom Navigation Bar
// ══════════════════════════════════════════════════════
class _CustomNavBar extends StatelessWidget {
  final int currentIndex;
  final List<_NavItem> items;
  final List<AnimationController> controllers;
  final List<Animation<double>> scaleAnims;
  final List<Animation<double>> opacityAnims;
  final ValueChanged<int> onTap;
  final ColorScheme colorScheme;
  final bool isDark;

  const _CustomNavBar({
    required this.currentIndex,
    required this.items,
    required this.controllers,
    required this.scaleAnims,
    required this.opacityAnims,
    required this.onTap,
    required this.colorScheme,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.3),
            width: 0.5,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(items.length, (i) {
              final isActive = i == currentIndex;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onTap(i),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedBuilder(
                    animation: controllers[i],
                    builder: (_, _) => _NavBarItem(
                      item: items[i],
                      isActive: isActive,
                      scaleValue: scaleAnims[i].value,
                      opacityValue: opacityAnims[i].value,
                      colorScheme: colorScheme,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════
// Single Nav Bar Item
// ══════════════════════════════════════════════════════
class _NavBarItem extends StatelessWidget {
  final _NavItem item;
  final bool isActive;
  final double scaleValue;
  final double opacityValue;
  final ColorScheme colorScheme;

  const _NavBarItem({
    required this.item,
    required this.isActive,
    required this.scaleValue,
    required this.opacityValue,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = colorScheme.primary;
    final inactiveColor = colorScheme.onSurface.withValues(alpha: 0.45);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Icon container مع pill خلفية
        Stack(
          alignment: Alignment.center,
          children: [
            // Pill indicator
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              width: isActive ? 56 : 0,
              height: 32,
              decoration: BoxDecoration(
                color: activeColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
            ),

            // Icon
            Transform.scale(
              scale: isActive ? scaleValue : 1.0,
              child: Icon(
                isActive ? item.activeIcon : item.icon,
                size: 22,
                color: isActive ? activeColor : inactiveColor,
              ),
            ),
          ],
        ),

        const SizedBox(height: 4),

        // Label
        AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            fontSize: 10,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            color: isActive ? activeColor : inactiveColor,
            letterSpacing: isActive ? 0.3 : 0,
          ),
          child: Text(item.label),
        ),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════
// Data class
// ══════════════════════════════════════════════════════
class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}