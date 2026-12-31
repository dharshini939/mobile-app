import 'package:flutter/material.dart';

/// Breakpoint and layout helpers ensuring every Weavora screen stays
/// mobile-friendly on compact phones and well-proportioned on tablets.
abstract final class ResponsiveLayout {
  static const double compactWidth = 380;
  static const double tabletWidth = 600;
  static const double maxContentWidth = 720;

  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < compactWidth;

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletWidth;

  static int gridColumns(
    BuildContext context, {
    int compact = 2,
    int tablet = 3,
  }) {
    return isTablet(context) ? tablet : compact;
  }
}

/// Constrains child width on wide screens while remaining full-width on mobile.
class ResponsiveConstrainedBody extends StatelessWidget {
  const ResponsiveConstrainedBody({
    super.key,
    required this.child,
    this.maxWidth = ResponsiveLayout.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
