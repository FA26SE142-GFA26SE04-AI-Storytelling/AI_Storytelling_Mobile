import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/tt_state_views.dart';
import '../../../models/learning_insights_dto.dart';
import 'learning_providers.dart';
import 'learning_widgets.dart';

class _InsightRow extends StatelessWidget {
  const _InsightRow({
    required this.name,
    required this.sub,
    this.trailing,
    this.meter,
    this.note,
  });

  final String name;
  final String sub;
  final Widget? trailing;
  final Widget? meter;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final titleStyle = textTheme.titleSmall?.copyWith(
      fontWeight: FontWeight.w700,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (trailing != null)
          Row(
            children: [
              Expanded(child: Text(name, style: titleStyle)),
              const SizedBox(width: 8),
              trailing!,
            ],
          )
        else
          Text(name, style: titleStyle),
        const SizedBox(height: 10),
        Text(sub, style: textTheme.bodyMedium?.copyWith(color: tt.muted)),
        if (meter != null) ...[const SizedBox(height: 10), meter!],
        if (note != null && note!.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(note!, style: textTheme.bodySmall?.copyWith(color: tt.muted)),
        ],
      ],
    );
  }
}

class _InsightList extends StatelessWidget {
  const _InsightList({required this.rows});

  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < rows.length; i++) ...[
          if (i > 0) Divider(height: 24, color: tt.line.withValues(alpha: 0.7)),
          rows[i],
        ],
      ],
    );
  }
}

/// Mục "Kỹ năng của bé" trong tab Lộ trình.
class ChildSkillsSection extends ConsumerWidget {
  const ChildSkillsSection({super.key, required this.childId});

  final int childId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tt = context.tt;
    final async = ref.watch(childSkillsProvider(childId));

    final Widget body;
    if (async.hasError && !async.hasValue) {
      body = LearningInlineError(
        error: async.error,
        onRetry: () => ref.invalidate(childSkillsProvider(childId)),
      );
    } else if (!async.hasValue) {
      body = const TtSkeleton(height: 64);
    } else {
      final p = async.requireValue;
      final message = p.message?.trim() ?? '';
      if (p.skills.isEmpty && message.isEmpty) {
        body = const LearningNote('Chưa có dữ liệu kỹ năng.');
      } else {
        final list = _InsightList(
          rows: [for (final s in p.skills) _buildSkillRow(s, tt)],
        );
        body = message.isEmpty
            ? list
            : p.skills.isEmpty
            ? LearningNote(p.message!)
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LearningNote(p.message!),
                  const SizedBox(height: 12),
                  list,
                ],
              );
      }
    }

    return LearningSection(
      title: 'Kỹ năng của bé',
      icon: Icons.psychology_rounded,
      child: body,
    );
  }

  Widget _buildSkillRow(ChildSkillResultDto s, TtColors tt) {
    final chipLabel = s.labelText.isNotEmpty ? s.labelText : s.label;
    final sub = switch (s.scoringMode) {
      'C' => () {
        final v = s.voice;
        return v != null && v.totalWords > 0
            ? '${v.recordings} lần đọc · ${v.goodWords}/${v.totalWords} từ rõ'
            : 'Chưa có bản ghi giọng đọc';
      }(),
      'D' => '${s.participatedCount} lượt tham gia',
      _ =>
        '${s.validTurns} lượt · ${s.storyCount} truyện'
            '${s.score == null ? ' · Chưa đủ dữ liệu' : ''}',
    };

    final meter =
        s.scoringMode != 'C' && s.scoringMode != 'D' && s.score != null
        ? LearningMeter(value: s.score!, trailing: '${s.score!.round()}%')
        : null;

    return _InsightRow(
      name: s.name,
      trailing: chipLabel.isNotEmpty
          ? LearningChip(label: chipLabel, color: tt.muted)
          : null,
      sub: sub,
      meter: meter,
      note: s.note,
    );
  }
}

/// Mục "Các lộ trình đã đăng ký" trong tab Lộ trình.
class RoadmapEnrollmentsSection extends ConsumerWidget {
  const RoadmapEnrollmentsSection({super.key, required this.childId});

  final int childId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(roadmapEnrollmentsProvider(childId));

    final Widget body;
    if (async.hasError && !async.hasValue) {
      body = LearningInlineError(
        error: async.error,
        onRetry: () => ref.invalidate(roadmapEnrollmentsProvider(childId)),
      );
    } else if (!async.hasValue) {
      body = const TtSkeleton(height: 64);
    } else {
      final items = async.requireValue;
      body = items.isEmpty
          ? const LearningNote('Bé chưa tham gia lộ trình mẫu nào.')
          : _InsightList(rows: [for (final e in items) _buildEnrollmentRow(e)]);
    }

    return LearningSection(
      title: 'Các lộ trình đã đăng ký',
      icon: Icons.assignment_rounded,
      child: body,
    );
  }

  Widget _buildEnrollmentRow(ChildRoadmapEnrollmentDto e) {
    final statusLabel = switch (e.status) {
      'NotStarted' => 'Chưa bắt đầu',
      'InProgress' => 'Đang học',
      'Completed' => 'Hoàn thành',
      'Cancelled' => 'Đã hủy',
      _ => e.status,
    };
    final progress = e.totalCount == 0
        ? 0.0
        : e.completedCount * 100 / e.totalCount;

    return _InsightRow(
      name: e.roadmapName,
      sub: statusLabel,
      meter: LearningMeter(
        value: progress,
        trailing: '${e.completedCount}/${e.totalCount} truyện',
      ),
      note: e.outcomeGoal,
    );
  }
}

/// Mục "Gợi ý lộ trình cho bé" trong tab Lộ trình.
class RoadmapRecommendationsSection extends ConsumerWidget {
  const RoadmapRecommendationsSection({super.key, required this.childId});

  final int childId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(roadmapRecommendationsProvider(childId));

    final Widget body;
    if (async.hasError && !async.hasValue) {
      body = LearningInlineError(
        error: async.error,
        onRetry: () => ref.invalidate(roadmapRecommendationsProvider(childId)),
      );
    } else if (!async.hasValue) {
      body = const TtSkeleton(height: 64);
    } else {
      final p = async.requireValue;
      final rawMsg = p.message?.trim() ?? '';
      final msg = rawMsg.isNotEmpty
          ? rawMsg
          : switch (p.mode) {
              'NoAge' => 'Hãy cập nhật tuổi của bé để nhận gợi ý lộ trình.',
              'NoData' =>
                'Bé cần đọc thêm truyện có tương tác để có gợi ý theo kỹ năng.',
              'NoWeakSkill' => 'Bé đang làm tốt các kỹ năng đã đo, bạn có thể chọn lộ trình bất kỳ.',
              'NoMatch' =>
                'Chưa có lộ trình mẫu phù hợp với kỹ năng bé cần luyện.',
              _ => '',
            };

      final notes = <Widget>[
        if (msg.isNotEmpty) LearningNote(msg),
        if (p.mode == 'Targeted' && p.weakSkills.isNotEmpty)
          LearningNote(
            'Kỹ năng nên ưu tiên: ${p.weakSkills.map((s) => s.name).join(', ')}',
          ),
        if (p.roadmaps.isEmpty && msg.isEmpty)
          const LearningNote('Hiện chưa có lộ trình phù hợp.'),
      ];

      if (p.roadmaps.isEmpty) {
        body = notes.length == 1
            ? notes.first
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < notes.length; i++) ...[
                    if (i > 0) const SizedBox(height: 10),
                    notes[i],
                  ],
                ],
              );
      } else {
        final list = _InsightList(
          rows: [for (final r in p.roadmaps) _buildRecommendationRow(r)],
        );
        body = notes.isEmpty
            ? list
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < notes.length; i++) ...[
                    if (i > 0) const SizedBox(height: 10),
                    notes[i],
                  ],
                  const SizedBox(height: 12),
                  list,
                ],
              );
      }
    }

    return LearningSection(
      title: 'Gợi ý lộ trình cho bé',
      icon: Icons.lightbulb_rounded,
      child: body,
    );
  }

  Widget _buildRecommendationRow(RoadmapRecommendationDto r) {
    final reason = r.reason?.trim() ?? '';
    final note = switch ((reason.isNotEmpty, r.completedBefore)) {
      (true, true) => '$reason\nBé đã hoàn thành trước đây',
      (true, false) => reason,
      (false, true) => 'Bé đã hoàn thành trước đây',
      (false, false) => null,
    };

    return _InsightRow(
      name: r.name,
      sub: '${r.storyCount} truyện · ${r.totalDays} ngày',
      note: note,
    );
  }
}
