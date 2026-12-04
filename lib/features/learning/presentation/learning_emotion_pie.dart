import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/theme/tt_radius.dart';

/// Một mục cảm xúc (mặt, nhãn, số lần) trong [LearningEmotionPie].
class EmotionPieItem {
  const EmotionPieItem({
    required this.face,
    required this.label,
    required this.n,
  });

  final String face;
  final String label;
  final int n;
}

/// Thẻ biểu đồ tròn tỉ lệ cảm xúc của bé, cung vẽ dần khi hiện.
class LearningEmotionPie extends StatelessWidget {
  const LearningEmotionPie({
    super.key,
    required this.title,
    required this.items,
  });

  final String title;
  final List<EmotionPieItem> items;

  @override
  Widget build(BuildContext context) {
    final total = items.fold<int>(0, (sum, item) => sum + item.n);
    if (total <= 0) return const SizedBox.shrink();

    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final palette = <Color>[
      tt.primary,
      tt.gold,
      tt.rose,
      tt.sky,
      tt.mint,
      tt.goldDeep,
      tt.primaryStrong,
    ];
    final values = [for (final item in items) item.n];
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      label:
          'Biểu đồ tròn $title: ${items.map((i) => '${i.label} ${i.n}').join(', ')}',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: tt.gold.withValues(alpha: 0.08),
          border: Border.all(
            color: Color.alphaBlend(tt.gold.withValues(alpha: 0.45), tt.line),
          ),
          borderRadius: BorderRadius.circular(TtRadius.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: textTheme.titleSmall),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(
                    begin: disableAnimations ? 1.0 : 0.0,
                    end: 1.0,
                  ),
                  duration: disableAnimations
                      ? Duration.zero
                      : const Duration(milliseconds: 900),
                  curve: Curves.easeOutCubic,
                  builder: (context, progress, _) => SizedBox(
                    width: 100,
                    height: 100,
                    child: CustomPaint(
                      painter: _PiePainter(
                        values: values,
                        colors: palette,
                        progress: disableAnimations ? 1.0 : progress,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var i = 0; i < items.length; i++) ...[
                        if (i > 0) const SizedBox(height: 6),
                        Row(
                          children: [
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: palette[i % palette.length],
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                '${items[i].face} ${items[i].label}'.trim(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodyMedium,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '${items[i].n}',
                              style: textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '${(items[i].n / total * 100).round()}%',
                              style: textTheme.bodySmall?.copyWith(
                                color: tt.muted,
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
          ],
        ),
      ),
    );
  }
}

/// Xếp các [LearningEmotionPie]: đủ rộng thì cạnh nhau, hẹp thì xếp dọc.
class LearningEmotionPies extends StatelessWidget {
  const LearningEmotionPies({
    super.key,
    required this.pies,
  });

  final List<Widget> pies;

  @override
  Widget build(BuildContext context) {
    if (pies.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 600 && pies.length > 1;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final pie in pies)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: wide ? pie : SizedBox(width: double.infinity, child: pie),
              ),
          ],
        );
      },
    );
  }
}

class _PiePainter extends CustomPainter {
  const _PiePainter({
    required this.values,
    required this.colors,
    required this.progress,
  });

  final List<int> values;
  final List<Color> colors;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final total = values.fold<int>(0, (sum, v) => sum + v);
    if (total <= 0 || progress <= 0 || colors.isEmpty) return;

    final strokeWidth = (size.width / 2) * 0.26;
    final radius = (size.width - strokeWidth) / 2;
    if (radius <= 0) return;

    final rect = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: radius,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    const gap = 0.04;
    final hasGaps = values.where((v) => v > 0).length > 1;
    final maxSweep = 2 * math.pi * progress.clamp(0.0, 1.0);

    var startAngle = -math.pi / 2;
    var drawn = 0.0;

    for (var i = 0; i < values.length; i++) {
      final value = values[i];
      if (value <= 0) continue;

      final remaining = maxSweep - drawn;
      if (remaining <= 0) break;

      final fullSliceSweep = (value / total) * 2 * math.pi;
      final sliceBudget = math.min(fullSliceSweep, remaining);
      final drawSweep = hasGaps ? math.max(0.0, sliceBudget - gap) : sliceBudget;

      if (drawSweep > 0) {
        paint.color = colors[i % colors.length];
        canvas.drawArc(rect, startAngle, drawSweep, false, paint);
      }

      startAngle += fullSliceSweep;
      drawn += fullSliceSweep;
    }
  }

  @override
  bool shouldRepaint(covariant _PiePainter oldDelegate) {
    return progress != oldDelegate.progress ||
        !_listEquals(values, oldDelegate.values) ||
        !_listEquals(colors, oldDelegate.colors);
  }

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
