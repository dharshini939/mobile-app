import 'package:flutter/material.dart';

/// Renders procedural handloom weave structures (`Plain Weave`, `Twill Weave`,
/// `Double Ikat`, `Jacquard Motif`) using the provided thread color palette.
class WeavePatternPainter extends CustomPainter {
  const WeavePatternPainter({
    required this.structure,
    required this.palette,
    this.density = 12,
    this.showThreadGrid = true,
  });

  final String structure;
  final List<Color> palette;
  final int density;
  final bool showThreadGrid;

  @override
  void paint(Canvas canvas, Size size) {
    final primary = palette.isNotEmpty ? palette[0] : const Color(0xFFB85335);
    final secondary =
        palette.length > 1 ? palette[1] : const Color(0xFFFAF6F0);
    final accent = palette.length > 2 ? palette[2] : const Color(0xFF1F324D);

    final bgPaint = Paint()..color = secondary;
    canvas.drawRect(Offset.zero & size, bgPaint);

    final cols = density.clamp(6, 28);
    final cellW = size.width / cols;
    final rows = (size.height / cellW).ceil().clamp(4, 28);
    final cellH = size.height / rows;

    final warpPaint = Paint()..style = PaintingStyle.fill;
    final weftPaint = Paint()..style = PaintingStyle.fill;

    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final rect = Rect.fromLTWH(
          c * cellW,
          r * cellH,
          cellW + 0.5,
          cellH + 0.5,
        );

        final isWarpTop = _isWarpOver(r, c, rows, cols);
        if (structure == 'Double Ikat') {
          final distCenter = ((r - rows / 2).abs() + (c - cols / 2).abs());
          if (distCenter % 4 < 2) {
            warpPaint.color = accent;
            canvas.drawRect(rect, warpPaint);
          } else if (isWarpTop) {
            warpPaint.color = primary;
            canvas.drawRect(rect, warpPaint);
          }
        } else if (structure == 'Jacquard Motif') {
          final spire = (r + (c - cols ~/ 2).abs()) % 5 == 0;
          if (spire) {
            warpPaint.color = primary;
            canvas.drawRect(rect, warpPaint);
          } else if (isWarpTop) {
            weftPaint.color = accent.withAlpha(220);
            canvas.drawRect(rect, weftPaint);
          }
        } else {
          if (isWarpTop) {
            warpPaint.color =
                (c % 4 == 0) ? accent.withAlpha(230) : primary.withAlpha(225);
            canvas.drawRect(rect, warpPaint);
          } else if (r % 5 == 0) {
            weftPaint.color = accent.withAlpha(90);
            canvas.drawRect(rect, weftPaint);
          }
        }
      }
    }

    if (showThreadGrid) {
      final linePaint = Paint()
        ..color = Colors.black.withAlpha(20)
        ..strokeWidth = 0.75;
      for (var c = 1; c < cols; c++) {
        final x = c * cellW;
        canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
      }
      for (var r = 1; r < rows; r++) {
        final y = r * cellH;
        canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
      }
    }
  }

  bool _isWarpOver(int r, int c, int rows, int cols) {
    switch (structure) {
      case 'Twill Weave':
        return (r + c) % 3 == 0;
      case 'Satin Weave':
        return (r * 2 + c) % 5 == 0;
      case 'Double Ikat':
        return ((r + c) % 2 == 0) && ((r - c).abs() % 3 != 0);
      case 'Jacquard Motif':
        return (r + c) % 2 == 0;
      default:
        return (r + c) % 2 == 0;
    }
  }

  @override
  bool shouldRepaint(covariant WeavePatternPainter oldDelegate) {
    return oldDelegate.structure != structure ||
        oldDelegate.density != density ||
        oldDelegate.showThreadGrid != showThreadGrid ||
        oldDelegate.palette != palette;
  }
}

/// Framed handloom weave visual preview container.
class WeaveArtworkBox extends StatelessWidget {
  const WeaveArtworkBox({
    super.key,
    required this.structure,
    required this.palette,
    this.height = 140,
    this.density = 12,
    this.borderRadius = 16,
    this.child,
  });

  final String structure;
  final List<Color> palette;
  final double height;
  final int density;
  final double borderRadius;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: WeavePatternPainter(
                structure: structure,
                palette: palette,
                density: density,
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withAlpha(15),
                    Colors.black.withAlpha(110),
                  ],
                ),
              ),
            ),
            if (child != null) child!,
          ],
        ),
      ),
    );
  }
}
