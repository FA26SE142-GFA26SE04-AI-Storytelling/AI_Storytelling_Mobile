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

/// Số liệu các vòng của một lần đọc; dùng chung để dòng tóm tắt khớp với vòng.
class LearningRingStats {
  const LearningRingStats({
    required this.first,
    required this.later,
    required this.seen,
    required this.todo,
    required this.readPct,
    required this.goodPct,
  });

  final int first;
  final int later;
  final int seen;
  final int todo;
  final int readPct;
  final int goodPct;

  int get listenTotal => first + later + seen + todo;
  int get listenPct =>
      listenTotal > 0 ? _pct((first + later) / listenTotal * 100) : 0;
}

LearningRingStats ringStats(ParentReadingFeedbackItemDto item) {
  final outcomes = [
    for (final it in item.listeningInteractions) ?listeningOutcomeOf(it),
  ];
  final first = outcomes.where((o) => o == 'Đúng ngay').length;
  final later = outcomes
      .where((o) => o.startsWith('Đúng') && o != 'Đúng ngay')
      .length;
  return LearningRingStats(
    first: first,
    later: later,
    seen: outcomes.length - first - later,
    todo: item.skippedListeningInteractions.where(skippedCountsInRing).length,
    readPct: item.totalPages > 0
        ? _pct(item.pagesCompleted / item.totalPages * 100)
        : 0,
    goodPct: _pct(item.readAloud?.goodPercent ?? 0),
  );
}

/// Lần đọc tốt nhất: trung bình các % vòng mà lần đó có (Đọc nếu có trang, Tương tác nếu có câu, Đọc to nếu có đọc to) cao nhất.
/// [items] xếp mới nhất trước; bằng điểm thì lấy lần mới hơn; không lần nào có điểm trung bình > 0 (hoặc không có số liệu) thì trả null.
ParentReadingFeedbackItemDto? bestReading(List<ParentReadingFeedbackItemDto> items) {
  ParentReadingFeedbackItemDto? best;
  var bestScore = 0.0;
  for (final i in items) {
    final st = ringStats(i);
    final pcts = [
      if (i.totalPages > 0) st.readPct,
      if (st.listenTotal > 0) st.listenPct,
      if (i.readAloud != null) st.goodPct,
    ];
    if (pcts.isEmpty) continue;
    final score = pcts.reduce((a, b) => a + b) / pcts.length;
    if (score > bestScore) {
      best = i;
      bestScore = score;
    }
  }
  return best;
}

/// Dòng số liệu gọn của một lần đọc ("Đọc 83% · Tương tác 50%"); rỗng khi không có số liệu.
String ringStatsText(ParentReadingFeedbackItemDto item) {
  final s = ringStats(item);
  return [
    if (item.totalPages > 0) 'Đọc ${s.readPct}%',
    if (s.listenTotal > 0) 'Tương tác ${s.listenPct}%',
  ].join(' · ');
}

int _roundHalfUp(double x) => (x + 0.5).floor();

/// % hoàn thành tổng hợp của một truyện (tối đa mỗi phần Đọc / Tương tác / Câu đố giữa các lần đọc, rồi lấy trung bình).
int? storyCompletion(List<ParentReadingFeedbackItemDto> items) {
  int? readMax;
  int? listenMax;
  int? quizMax;

  for (final item in items) {
    final st = ringStats(item);
    if (item.totalPages > 0) {
      readMax = readMax == null ? st.readPct : math.max(readMax, st.readPct);
    }
    if (st.listenTotal > 0) {
      final done = st.listenTotal - st.todo;
      final pct = _roundHalfUp(done / st.listenTotal * 100);
      listenMax = listenMax == null ? pct : math.max(listenMax, pct);
    }
    if (item.quizTotalQuestions > 0) {
      final pct = item.quizBestPercent != null ? 100 : 0;
      quizMax = quizMax == null ? pct : math.max(quizMax, pct);
    }
  }

  final parts = [?readMax, ?listenMax, ?quizMax];
  if (parts.isEmpty) return null;
  final sum = parts.reduce((a, b) => a + b);
  return _roundHalfUp(sum / parts.length);
}

/// Hàng vòng phần trăm của một lần đọc: Đọc, Tương tác khi nghe, Đọc to
/// (như SessionRings của web) và Câu đố của truyện khi có [quiz]. Không có số liệu nào thì không hiện.
class LearningSessionRings extends StatelessWidget {
  const LearningSessionRings({
    super.key,
    required this.item,
    this.quiz,
    this.completion,
    this.topGap = 12,
  });

  final ParentReadingFeedbackItemDto item;

  /// Điểm câu đố tốt nhất của cả truyện và số lần làm.
  final ({int percent, int runs})? quiz;
  final int? completion;
  final double topGap;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final ra = item.readAloud;
    final st = ringStats(item);
    final total = st.listenTotal;
    // Vòng tối cần nét đậm hơn nền khung nên dùng line2 thay vì line.
    final segs = [
      _Seg('Đúng ngay', st.first, tt.primary),
      _Seg('Đúng sau', st.later, tt.gold),
      _Seg('Xem đáp án', st.seen, tt.muted),
      _Seg('Chưa làm', st.todo, tt.line2, track: true),
    ];
    final q = quiz == null ? null : _pct(quiz!.percent);
    final c = completion;

    final rings = <Widget>[
      if (c != null)
        _Ring(
          title: 'Hoàn thành',
          percent: c,
          segs: [_Seg('Hoàn thành', c, tt.gold)],
          total: 100,
          caption: 'Đọc · Tương tác · Câu đố',
          semantics: 'Hoàn thành $c%',
        ),
      if (item.totalPages > 0)
        _Ring(
          title: 'Đọc',
          percent: st.readPct,
          segs: [_Seg('Đã đọc', st.readPct, tt.primary)],
          total: 100,
          caption: '${item.pagesCompleted}/${item.totalPages} trang',
          semantics:
              'Đọc ${item.pagesCompleted} trên ${item.totalPages} trang, ${st.readPct}%',
        ),
      if (total > 0)
        _Ring(
          title: 'Tương tác khi nghe',
          percent: st.listenPct,
          segs: segs,
          total: total,
          legend: true,
          semantics:
              'Tương tác khi nghe: ${st.first} đúng ngay, ${st.later} đúng sau, ${st.seen} xem đáp án, ${st.todo} chưa làm, ${st.listenPct}% đúng',
        ),
      if (ra != null)
        _Ring(
          title: 'Đọc to',
          percent: st.goodPct,
          segs: [_Seg('Đọc tốt', st.goodPct, tt.primary)],
          total: 100,
          caption: 'chữ đọc tốt',
          semantics: 'Đọc to: ${st.goodPct}% chữ đọc tốt',
        ),
      if (q != null)
        _Ring(
          title: 'Câu đố',
          percent: q,
          segs: [_Seg('Tốt nhất', q, tt.gold)],
          total: 100,
          caption: 'Tốt nhất · ${quiz!.runs} lần làm',
          semantics: 'Câu đố: tốt nhất $q% sau ${quiz!.runs} lần làm',
        ),
    ];
    if (rings.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(top: topGap),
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
