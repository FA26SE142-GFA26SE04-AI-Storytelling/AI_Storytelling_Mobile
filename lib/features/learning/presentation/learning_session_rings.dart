import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../models/parent_reading_feedback_dto.dart';
import 'learning_listening_part.dart';
import 'learning_widgets.dart';

class _Seg {
  const _Seg(this.label, this.count, this.color, {this.track = false});

  final String label;
  final int count;
  final Color color;

  /// Phần chưa làm: trên thanh để trong suốt lộ nền, ở chú thích vẽ chấm viền.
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

/// Hàng thanh tiến độ của một lần đọc: Đọc, Tương tác khi nghe, Đọc to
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ra = item.readAloud;
    final st = ringStats(item);
    final total = st.listenTotal;
    final segs = [
      _Seg('Đúng ngay', st.first, tt.link),
      _Seg('Đúng sau', st.later, tt.primary),
      _Seg(
        'Xem đáp án',
        st.seen,
        Color.alphaBlend(
          tt.primary.withValues(alpha: isDark ? .55 : .65),
          tt.panel,
        ),
      ),
      _Seg('Chưa làm', st.todo, Colors.transparent, track: true),
    ];
    final q = quiz == null ? null : _pct(quiz!.percent);
    final c = completion;

    final rows = <Widget>[
      if (c != null)
        _Row(
          title: 'Hoàn thành',
          percent: c,
          caption: 'Đọc · Tương tác · Câu đố',
          semantics: 'Hoàn thành $c%',
        ),
      if (item.totalPages > 0)
        _Row(
          title: 'Đọc',
          percent: st.readPct,
          caption: '${item.pagesCompleted}/${item.totalPages} trang',
          semantics:
              'Đọc ${item.pagesCompleted} trên ${item.totalPages} trang, ${st.readPct}%',
        ),
      if (total > 0)
        _Row(
          title: 'Tương tác khi nghe',
          percent: st.listenPct,
          segs: segs,
          total: total,
          legend: true,
          semantics:
              'Tương tác khi nghe: ${st.first} đúng ngay, ${st.later} đúng sau, ${st.seen} xem đáp án, ${st.todo} chưa làm, ${st.listenPct}% đúng',
        ),
      if (ra != null)
        _Row(
          title: 'Đọc to',
          percent: st.goodPct,
          caption: 'chữ đọc tốt',
          semantics: 'Đọc to: ${st.goodPct}% chữ đọc tốt',
        ),
      if (q != null)
        _Row(
          title: 'Câu đố',
          percent: q,
          caption: 'Tốt nhất · ${quiz!.runs} lần làm',
          semantics: 'Câu đố: tốt nhất $q% sau ${quiz!.runs} lần làm',
        ),
    ];
    if (rows.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(top: topGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            rows[i],
          ],
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.title,
    required this.percent,
    required this.semantics,
    this.caption,
    this.segs = const [],
    this.total = 0,
    this.legend = false,
  });

  final String title;
  final int percent;
  final String semantics;
  final String? caption;
  final List<_Seg> segs;
  final int total;
  final bool legend;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final label = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        if (caption != null)
          Text(
            caption!,
            style: textTheme.bodySmall?.copyWith(color: tt.muted),
          ),
      ],
    );
    final bar = legend ? _buildSegmentedBar(tt, textTheme) : LearningMeter(
      value: percent.toDouble(),
      trailing: '$percent%',
    );

    return Semantics(
      label: semantics,
      excludeSemantics: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 360) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 120, child: label),
                const SizedBox(width: 12),
                Expanded(child: bar),
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              label,
              const SizedBox(height: 6),
              bar,
            ],
          );
        },
      ),
    );
  }

  Widget _buildSegmentedBar(TtColors tt, TextTheme textTheme) {
    final shown = segs.where((s) => s.count > 0).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: Container(
                  height: 10,
                  color: tt.line.withValues(alpha: .6),
                  child: Row(
                    children: [
                      for (var i = 0; i < shown.length; i++) ...[
                        if (i > 0) const SizedBox(width: 2),
                        Expanded(
                          flex: shown[i].count,
                          child: Container(color: shown[i].color),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              '$percent%',
              style: textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        if (shown.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 14,
            runSpacing: 6,
            children: [
              for (final s in shown)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: s.color,
                        shape: BoxShape.circle,
                        border: s.track
                            ? Border.all(color: tt.line2, width: 1.5)
                            : null,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(s.label, style: textTheme.bodySmall),
                    const SizedBox(width: 6),
                    Text(
                      '${s.count}/$total câu',
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ],
    );
  }
}
