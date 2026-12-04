import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/theme/tt_radius.dart';
import '../../../core/widgets/tt_button.dart';
import '../../../core/widgets/tt_card.dart';
import '../../../core/widgets/tt_state_views.dart';
import '../../../models/child_profile_dto.dart';
import '../../../models/parent_reading_feedback_dto.dart';
import '../../home/data/home_repository.dart';
import 'learning_emotion_pie.dart';
import 'learning_providers.dart';
import 'learning_session_rings.dart';
import 'learning_session_sheet.dart';
import 'learning_widgets.dart';
import 'summary_audio.dart';

/// Tab "Kết quả đọc" (như web): lưới truyện bé đã đọc, mỗi ô gộp các lần đọc
/// cùng một truyện; bấm để xem từng lần đọc và chi tiết.
class LearningResultsTab extends ConsumerWidget {
  const LearningResultsTab({
    super.key,
    required this.child,
    required this.audio,
  });

  final ChildProfileDto child;
  final SummaryAudio audio;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(readingFeedbackProvider(child.id));

    Future<void> refresh() async {
      try {
        ref.invalidate(readingFeedbackProvider(child.id));
        ref.invalidate(readingOverviewProvider(child.id));
        await ref.read(readingFeedbackProvider(child.id).future);
        await ref.read(readingOverviewProvider(child.id).future);
      } catch (_) {
        // Lỗi đã hiện bằng trạng thái lỗi của tab.
      }
    }

    final List<Widget> body;
    if (async.hasError && !async.hasValue) {
      body = [
        learningError(
          async.error,
          () => ref.invalidate(readingFeedbackProvider(child.id)),
          title: 'Chưa tải được truyện bé đã đọc',
        ),
      ];
    } else if (!async.hasValue) {
      body = learningSkeleton();
    } else {
      final page = async.value!;
      body = page.items.isEmpty
          ? [LearningEmpty(title: '${child.nickname} chưa đọc xong truyện nào')]
          : [
              _ReadingOverview(childId: child.id),
              _StoryGrid(
                child: child,
                groups: groupByStory(page.items),
                audio: audio,
              ),
              if (page.hasNext)
                LoadMoreTile(
                  key: ValueKey('more-${page.page}'),
                  onLoadMore: () => ref
                      .read(readingFeedbackProvider(child.id).notifier)
                      .loadMore(),
                ),
            ];
    }

    return LearningTabList(onRefresh: refresh, children: body);
  }
}

/// Gộp các lần đọc theo truyện, giữ thứ tự truyện xuất hiện (mới nhất trước).
List<List<ParentReadingFeedbackItemDto>> groupByStory(
  List<ParentReadingFeedbackItemDto> items,
) {
  final groups = <int, List<ParentReadingFeedbackItemDto>>{};
  for (final i in items) {
    (groups[i.storyId] ??= []).add(i);
  }
  return groups.values.toList();
}

/// Lưới ô truyện: 2 cột < 600px, 3 cột ≥ 600, 4 cột ≥ 900; ô cùng hàng cao bằng nhau.
class _StoryGrid extends StatelessWidget {
  const _StoryGrid({
    required this.child,
    required this.groups,
    required this.audio,
  });

  final ChildProfileDto child;
  final List<List<ParentReadingFeedbackItemDto>> groups;
  final SummaryAudio audio;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        const gap = 12.0;
        final cols = c.maxWidth >= 900 ? 4 : (c.maxWidth >= 600 ? 3 : 2);
        final cellW = (c.maxWidth - gap * (cols - 1)) / cols;
        final rows = <Widget>[];
        for (var start = 0; start < groups.length; start += cols) {
          final end = start + cols < groups.length
              ? start + cols
              : groups.length;
          rows.add(
            // Chiều cao hàng = ô cao nhất; ô thấp hơn giãn ra bằng nó.
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var k = 0; k < cols; k++) ...[
                    if (k > 0) const SizedBox(width: gap),
                    Expanded(
                      child: start + k < end
                          ? _StoryTile(
                              key: ValueKey(
                                'story-${groups[start + k][0].storyId}',
                              ),
                              child: child,
                              items: groups[start + k],
                              width: cellW,
                              audio: audio,
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) const SizedBox(height: gap),
              rows[i],
            ],
          ],
        );
      },
    );
  }
}

/// Một ô truyện: bìa, tên, mức thích / câu đố của lần gần nhất và nút xem các lần đọc.
class _StoryTile extends StatelessWidget {
  const _StoryTile({
    super.key,
    required this.child,
    required this.items,
    required this.width,
    required this.audio,
  });

  final ChildProfileDto child;
  final List<ParentReadingFeedbackItemDto> items;
  final double width;
  final SummaryAudio audio;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final latest = items.first;
    final completion = storyCompletion(items);
    final coverW = (width - 24 - 3).clamp(60.0, 110.0);
    final titleStyle = textTheme.titleSmall;
    // Giữ chỗ đúng 2 dòng tên để các ô cùng hàng thẳng hàng.
    final lineH = MediaQuery.textScalerOf(context)
        .scale((titleStyle?.fontSize ?? 15) * (titleStyle?.height ?? 1.3));

    void open() =>
        showRunsSheet(context, child: child, items: items, audio: audio);

    return TtCard(
      padding: const EdgeInsets.all(12),
      onTap: open,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            // Khung cố định 3:4 để ô tính được chiều cao mà không cần đo bìa.
            child: SizedBox(
              width: coverW,
              height: coverW * 4 / 3,
              child: StoryCover(
                storyId: latest.storyId,
                width: coverW,
                height: coverW * 4 / 3,
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: lineH * 2 + 2,
            child: Text(
              latest.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: titleStyle,
            ),
          ),
          const SizedBox(height: 8),
          if (completion != null) ...[
            LearningMeter(
              value: completion.toDouble(),
              trailing: completion >= 100 ? '⭐ 100%' : '$completion%',
            ),
            const SizedBox(height: 8),
          ],
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [...feedbackChips(context, latest, withDate: false)],
          ),
          const SizedBox(height: 8),
          Text(
            'Lần gần nhất ${learningShortDate(latest.completedAt ?? latest.startedAt)}',
            style: textTheme.bodyMedium?.copyWith(color: tt.muted),
          ),
          const Spacer(),
          const SizedBox(height: 10),
          TtButton(
            // readCount là tổng lần đọc xong của truyện; items chỉ là các lần nằm trong trang đang tải.
            label:
                '${latest.readCount > items.length ? latest.readCount : items.length} lần đọc',
            icon: Icons.history_rounded,
            variant: TtButtonVariant.secondary,
            expanded: true,
            onPressed: open,
          ),
        ],
      ),
    );
  }
}

/// Chi tiết một truyện (như StoryDetail của web): bìa, vòng của lần đọc gần nhất,
/// điểm câu đố tốt nhất và danh sách các lần đọc; bấm một lần để xem chi tiết lần đó.
Future<void> showRunsSheet(
  BuildContext context, {
  required ChildProfileDto child,
  required List<ParentReadingFeedbackItemDto> items,
  required SummaryAudio audio,
}) {
  return showLearningSheet(
    context,
    title: items.first.title,
    initialSize: 0.85,
    builder: (controller) => _StoryDetail(
      controller: controller,
      child: child,
      items: items,
      audio: audio,
    ),
  );
}

/// Tải đủ các lần đọc của riêng truyện này (lọc storyId), vì trang kết quả gộp chung
/// mọi truyện nên các lần cũ có thể nằm ở trang sau.
class _StoryDetail extends ConsumerStatefulWidget {
  const _StoryDetail({
    required this.controller,
    required this.child,
    required this.items,
    required this.audio,
  });

  final ScrollController controller;
  final ChildProfileDto child;
  final List<ParentReadingFeedbackItemDto> items;
  final SummaryAudio audio;

  @override
  ConsumerState<_StoryDetail> createState() => _StoryDetailState();
}

class _StoryDetailState extends ConsumerState<_StoryDetail> {
  late final Future<ParentReadingFeedbackPageDto> _runs = ref
      .read(homeRepositoryProvider)
      // shortcut: chỉ lấy 50 lần mới nhất (pageSize tối đa của API); thêm tải tiếp khi có truyện đọc hơn 50 lần.
      .fetchReadingFeedback(
        widget.child.id,
        pageSize: 50,
        storyId: widget.items.first.storyId,
      );

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ParentReadingFeedbackPageDto>(
      future: _runs,
      builder: (context, snap) {
        // Chưa tải xong hoặc lỗi thì vẫn hiện các lần đã có trong trang.
        final fetched = snap.data?.items ?? const [];
        final items = fetched.isNotEmpty ? fetched : widget.items;
        final latest = items.first;
        final total = fetched.isNotEmpty
            ? snap.data!.totalCount
            : (latest.readCount > items.length
                  ? latest.readCount
                  : items.length);
        int ordinalOf(ParentReadingFeedbackItemDto i, int idx) =>
            i.readOrdinal ?? (items.length - idx);
        final latestDate = learningShortDate(
          latest.completedAt ?? latest.startedAt,
        );
        final best = latest.quizBestPercent;
        final quiz =
            latest.quizTotalQuestions > 0 &&
                latest.quizRunCount > 0 &&
                best != null
            ? (percent: best.round(), runs: latest.quizRunCount)
            : null;
        final bestRun = bestReading(items);
        final top = bestRun ?? items.first;
        final topIdx = bestRun == null ? 0 : items.indexOf(bestRun);
        final st = ringStats(top);
        final hasRings =
            top.totalPages > 0 ||
            st.listenTotal > 0 ||
            top.readAloud != null ||
            quiz != null;
        final tt = context.tt;
        final feeling = feelingChip(context, latest);

        final parts = <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StoryCover(storyId: latest.storyId, width: 64, height: 86),
              const SizedBox(width: 12),
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    LearningChip(
                      label: '$total lần đọc',
                      color: tt.okInk,
                      icon: Icons.history_rounded,
                    ),
                    LearningChip(
                      label: 'Lần gần nhất $latestDate',
                      color: tt.muted,
                      icon: Icons.event_rounded,
                    ),
                    ?feeling,
                  ],
                ),
              ),
            ],
          ),
          if (hasRings)
            LearningPart(
              icon: Icons.emoji_events_rounded,
              title:
                  '${bestRun == null ? 'Lần gần nhất' : 'Lần tốt nhất'} · Lần ${ordinalOf(top, topIdx)} · ${learningShortDate(top.completedAt ?? top.startedAt)}',
              child: LearningSessionRings(
                item: top,
                quiz: quiz,
                completion: storyCompletion(items),
                topGap: 0,
              ),
            ),
          LearningPart(
            icon: Icons.history_rounded,
            title: 'Các lần đọc',
            framed: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var idx = 0; idx < items.length; idx++) ...[
                  if (idx > 0) const SizedBox(height: 10),
                  _RunRow(
                        key: ValueKey(items[idx].sessionId),
                        item: items[idx],
                        ordinal: ordinalOf(items[idx], idx),
                        isBest:
                            bestRun != null &&
                            idx == topIdx &&
                            items.length > 1,
                        onTap: () => showSessionSheet(
                          context,
                          child: widget.child,
                          item: items[idx],
                          title: latest.title,
                          ordinal: ordinalOf(items[idx], idx),
                          audio: widget.audio,
                        ),
                      )
                      .animate(delay: (40 * (idx < 8 ? idx : 8)).ms)
                      .fadeIn(duration: 260.ms)
                      .slideX(begin: 0.06, end: 0, duration: 260.ms),
                ],
              ],
            ),
          ),
        ];
        return ListView.separated(
          controller: widget.controller,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          itemCount: parts.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (_, i) => parts[i],
        );
      },
    );
  }
}

class _RunRow extends StatelessWidget {
  const _RunRow({
    super.key,
    required this.item,
    required this.ordinal,
    required this.isBest,
    required this.onTap,
  });

  final ParentReadingFeedbackItemDto item;
  final int ordinal;
  final bool isBest;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final stats = ringStatsText(item);
    final unfinished = item.status != null && item.status != 'Completed';
    final radius = BorderRadius.circular(TtRadius.md);
    return Material(
      color: tt.panel.withValues(alpha: 0.7),
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: tt.line2, width: 1.5),
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Lần $ordinal · ${learningShortDate(item.completedAt ?? item.startedAt)}',
                          style: textTheme.titleSmall,
                        ),
                        if (isBest)
                          LearningChip(
                            label: 'Tốt nhất',
                            color: tt.goldDeep,
                            fill: tt.gold,
                          ),
                      ],
                    ),
                    if (stats.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        stats,
                        style: textTheme.bodyMedium?.copyWith(color: tt.muted),
                      ),
                    ],
                    if (unfinished) ...[
                      const SizedBox(height: 6),
                      LearningChip(
                        label: item.totalPages > 0
                            ? 'Dừng ở ${item.pagesCompleted}/${item.totalPages} trang'
                            : 'Dừng giữa chừng',
                        color: tt.warnInk,
                      ),
                    ],
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: tt.muted),
            ],
          ),
        ),
      ),
    );
  }
}

/// Thẻ tổng quan việc đọc của bé (số buổi, thời gian, câu đố, EXP, cảm xúc).
class _ReadingOverview extends ConsumerWidget {
  const _ReadingOverview({required this.childId});

  final int childId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(readingOverviewProvider(childId));
    if (async.hasError && !async.hasValue) {
      return LearningInlineError(
        error: async.error,
        onRetry: () => ref.invalidate(readingOverviewProvider(childId)),
      );
    }
    if (!async.hasValue) {
      return TtSkeleton(
        height: 120,
        radius: const BorderRadius.all(Radius.circular(22)),
      );
    }

    final p = async.value!;
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;

    Widget statPair(String value, String label, {Color? color}) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(label, style: textTheme.bodyMedium?.copyWith(color: tt.muted)),
        ],
      );
    }

    final emotionEntries =
        p.emotionCounts.entries.where((e) => e.value > 0).toList()
          ..sort((a, b) => b.value.compareTo(a.value));

    const feelingOrder = ['VeryLike', 'Like', 'Neutral', 'Dislike'];
    final feelingItems = [
      for (final k in feelingOrder)
        if ((p.feelingCounts[k] ?? 0) > 0)
          EmotionPieItem(
            face: feelingFace[k] ?? '',
            label: feelingLabel[k] ?? k,
            n: p.feelingCounts[k]!,
          ),
    ];
    final emotionItems = [
      for (final e in emotionEntries)
        EmotionPieItem(
          face: emotionFace[e.key] ?? '',
          label: emotionLabel[e.key] ?? e.key,
          n: e.value,
        ),
    ];
    final pies = <Widget>[
      if (feelingItems.isNotEmpty)
        LearningEmotionPie(title: 'Mức thích truyện', items: feelingItems),
      if (emotionItems.isNotEmpty)
        LearningEmotionPie(title: 'Cảm xúc sau khi đọc', items: emotionItems),
    ];

    return LearningSummaryStrip(
      tiles: [
        LearningStatTile(
          icon: Icons.library_add_check_rounded,
          value: '${p.completedSessions}',
          label: 'Lần đọc xong',
        ),
        LearningStatTile(
          icon: Icons.schedule_rounded,
          value: learningDuration(p.totalTimeSpentSeconds),
          label: 'Thời gian đọc',
        ),
        LearningStatTile(
          icon: Icons.star_rounded,
          value: p.averageQuizBestPercent == null
              ? '—'
              : '${p.averageQuizBestPercent!.round()}%',
          label: 'Điểm câu đố TB',
          footer: p.averageQuizBestPercent == null
              ? null
              : LearningMeter(value: p.averageQuizBestPercent!),
        ),
        LearningStatTile(
          icon: Icons.auto_awesome_rounded,
          value: '+${p.expEarned}',
          label: 'EXP nhận',
        ),
      ],
      below: [
        Wrap(
          spacing: 32,
          runSpacing: 8,
          children: [
            statPair('${p.wordsCollected}', 'Từ mới'),
            statPair('${p.retellCount}', 'Lần kể lại'),
            statPair(
              '${p.unfinishedStories}',
              'Truyện đang dở',
              color: p.unfinishedStories > 0 ? tt.warnInk : null,
            ),
          ],
        ),
        if (p.readAloudGoodPercent != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Đọc to tốt', style: textTheme.titleSmall),
              const SizedBox(height: 6),
              LearningMeter(
                value: p.readAloudGoodPercent!,
                trailing: '${p.readAloudGoodPercent!.round()}%',
              ),
            ],
          ),
        if (pies.isEmpty)
          const LearningNote('Bé chưa chọn cảm xúc nào.')
        else
          LearningEmotionPies(pies: pies),
      ],
    );
  }
}
