import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../utils/flutter_runtime.dart';

/// Centered, theme-colored pulse used while a section actually loads data.
///
/// The repeating animation is skipped in widget tests so pumps stay cheap.
class SectionLoadingView extends StatefulWidget {
  static const Key hostKey = ValueKey<String>('section-loading');

  final String? message;

  const SectionLoadingView({super.key, this.message});

  @override
  State<SectionLoadingView> createState() => _SectionLoadingViewState();
}

class _SectionLoadingViewState extends State<SectionLoadingView>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    if (isFlutterWidgetTest) return;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final label = widget.message ?? context.tr('loading');
    final mark = Icon(
      Icons.location_on_rounded,
      size: 52,
      color: scheme.primary,
    );
    final body = RepaintBoundary(
      child: Column(
        key: SectionLoadingView.hostKey,
        mainAxisSize: MainAxisSize.min,
        children: [
          mark,
          const SizedBox(height: 14),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
    final controller = _controller;
    if (controller == null) {
      return Center(child: body);
    }
    final fade = Tween<double>(begin: 0.55, end: 1).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );
    final scale = Tween<double>(begin: 0.94, end: 1).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );
    return Center(
      child: FadeTransition(
        opacity: fade,
        child: ScaleTransition(
          scale: scale,
          child: body,
        ),
      ),
    );
  }
}

/// Theme-colored veil used while a category filter swaps the board.
///
/// Keeps [colorScheme.surface] on screen so the body never drops to a blank
/// white scaffold during the one-frame sliver rebuild.
class CategorySwitchCover extends StatelessWidget {
  static const Key hostKey = ValueKey<String>('category-switch-cover');

  const CategorySwitchCover({super.key});

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    return ColoredBox(
      key: hostKey,
      color: surface.withValues(alpha: 0.88),
      child: const SectionLoadingView(),
    );
  }
}
