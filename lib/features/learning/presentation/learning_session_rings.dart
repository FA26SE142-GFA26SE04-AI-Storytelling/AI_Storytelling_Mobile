import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../models/parent_reading_feedback_dto.dart';
import 'learning_listening_part.dart';

const _ringSize = 92.0;
const _ringStroke = 10.0;

class _Seg {
  const _Seg(this.label, this.count, this.color, {this.track = false});

  final String label;
  final int count;
  final Color color;

  /// Phần để trống của vòng: có dòng chú thích nhưng không vẽ cung.
  final bool track;
}

int _pct(num n) => n.round().clamp(0, 100);

/// Hàng vòng phần trăm của một lần đọc: Đọc, Tương tác khi nghe, Đọc to
/// (như SessionRings của web). Không có số liệu nào thì không hiện.
class LearningSessionRings extends StatelessWidget {
  const LearningSessionRings({super.key, required this.item});

  final ParentReadingFeedbackItemDto item;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final ra = item.readAloud;

    final outcomes = [
      for (final it in item.listeningInteractions) ?listeningOutcomeOf(it),
    ];
    final first = outcomes.where((o) => o == 'Đúng ngay').length;
    final later = outcomes.where((o) => o.startsWith('Đúng') && o != 'Đúng ngay').length;
    final seen = outcomes.length - first - later;
    final todo = item.skippedListeningInteractions.where(skippedCountsInRing).length;
    final total = outcomes.length + todo;
    // Vòng tối cần nét đậm hơn nền khung nên dùng line2 thay vì line.
    final segs = [
      _Seg('Đúng ngay', first, tt.primary),
      _Seg('Đúng sau', later, tt.gold),
      _Seg('Xem đáp án', seen, tt.muted),
      _Seg('Chưa làm', todo, tt.line2, track: true),
    ];
    final listenPct = total > 0 ? _pct((first + later) / total * 100) : 0;
    final readPct = item.totalPages > 0
        ? _pct(item.pagesCompleted / item.totalPages * 100)
        : 0;

    final rings = <Widget>[
      if (item.totalPages > 0)
        _Ring(
          title: 'Đọc',
          percent: readPct,
          segs: [_Seg('Đã đọc', readPct, tt.primary)],
          total: 100,
          caption: '${item.pagesCompleted}/${item.totalPages} trang',
          semantics:
              'Đọc ${item.pagesCompleted} trên ${item.totalPages} trang, $readPct%',
        ),
      if (total > 0)
        _Ring(
          title: 'Tương tác khi nghe',
          percent: listenPct,
          segs: segs,
          total: total,
          legend: true,
          semantics:
              'Tương tác khi nghe: $first đúng ngay, $later đúng sau, $seen xem đáp án, $todo chưa làm, $listenPct% đúng',
        ),
      if (ra != null)
        _Ring(
          title: 'Đọc to',
          percent: _pct(ra.goodPercent),
          segs: [_Seg('Đọc tốt', _pct(ra.goodPercent), tt.primary)],
          total: 100,
          caption: 'chữ đọc tốt',
          semantics: 'Đọc to: ${_pct(ra.goodPercent)}% chữ đọc tốt',
        ),
    ];
    if (rings.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Wrap(spacing: 16, runSpacing: 12, children: rings),
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring({
    required this.title,
    required this.percent,
    required this.segs,
    required this.total,
    required this.semantics,
    this.caption,
    this.legend = false,
  });

  final String title;
  final int percent;
  final List<_Seg> segs;
  final int total;
  final String semantics;
  final String? caption;
  final bool legend;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final shown = segs.where((s) => s.count > 0).toList();
    final reduce = MediaQuery.disableAnimationsOf(context);
    return SizedBox(
      width: legend ? 150 : 100,
      child: Column(
        children: [
          Semantics(
            label: semantics,
            excludeSemantics: true,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: reduce ? 1 : 0, end: 1),
              duration: reduce ? Duration.zero : const Duration(milliseconds: 700),
              curve: Curves.easeOutCubic,
              builder: (_, t, _) => SizedBox.square(
                dimension: _ringSize,
                child: CustomPaint(
                  painter: _RingPainter(
                    track: tt.line2,
                    arcs: [for (final s in shown) if (!s.track) s],
                    total: total,
                    progress: t,
                  ),
                  child: Center(
                    child: Text('$percent%', style: textTheme.titleMedium),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            style: textTheme.titleSmall,
          ),
          if (caption != null)
            Text(
              caption!,
              textAlign: TextAlign.center,
              style: textTheme.bodySmall?.copyWith(color: tt.muted),
            ),
          if (legend) ...[
            const SizedBox(height: 6),
            for (final s in shown)
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: s.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        s.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall,
                      ),
                    ),
                    Text(
                      '${s.count}/$total câu',
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.track,
    required this.arcs,
    required this.total,
    required this.progress,
  });

  final Color track;
  final List<_Seg> arcs;
  final int total;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final box = rect.deflate(_ringStroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _ringStroke;
    canvas.drawCircle(box.center, box.width / 2, paint..color = track);
    // Nhiều cung thì chừa một khe nhỏ giữa các cung cho dễ phân biệt.
    final gap = arcs.length > 1 ? 0.04 : 0.0;
    var start = -math.pi / 2;
    for (final s in arcs) {
      final sweep = s.count / total * 2 * math.pi;
      final draw = math.max(sweep - gap, 0.02) * progress;
      canvas.drawArc(box, start, draw, false, paint..color = s.color);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress ||
      old.total != total ||
      old.track != track ||
      old.arcs != arcs;
}
