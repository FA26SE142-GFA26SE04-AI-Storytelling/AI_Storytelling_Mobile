import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/theme/tt_radius.dart';
import '../../../models/parent_reading_feedback_dto.dart';
import 'learning_widgets.dart';

// shortcut: nhãn riêng của phần phụ huynh; phía kid/review có map tương tự, sau này gom về một chỗ.
/// Tên tương tác khi nghe theo tài liệu "Tương tác truyện cho trẻ 6–10 tuổi".
const listeningTypeLabel = {
  'Checkpoint': 'Điểm dừng nghĩa đen',
  'RolePlay': 'Nói theo nhân vật',
  'CharacterLetter': 'Tên nhân vật và chữ cái',
  'PicturePrediction': 'Đoán tiếp bằng tranh',
  'WhoSaidIt': 'Chạm vào nhân vật nói câu đó',
  'PictureSearch': 'Tìm chi tiết trong tranh',
  'TrueFalse': 'Phân biệt đúng sai',
  'FollowAction': 'Làm theo hành động nhân vật',
  'EventOrdering': 'Sắp xếp 3 thẻ tranh',
  'SentenceBuilder': 'Ghép từ thành câu và đọc to',
  'AlternateReading': 'Đọc luân phiên với nhân vật',
  'InferenceQuestion': 'Suy luận từ chi tiết',
  'CauseEffect': 'Nối nguyên nhân và kết quả',
  'SceneTitle': 'Đặt tên cho một cảnh',
  'ThoughtBubble': 'Bong bóng suy nghĩ',
  'CharacterTrial': 'Phiên tòa nhân vật',
  'FindWrongDetail': 'Tìm chi tiết vô lý',
  'RelationshipMap': 'Bản đồ mối quan hệ nhân vật',
  'StoryEditor': 'Biên tập viên nhí',
  'WhatIf': 'Nếu… thì…',
  'FillBlank': 'Điền từ còn thiếu',
  'ReadAloud': 'Đọc to',
  'LogicPuzzle': 'Câu đố logic',
  'CompareTable': 'Bảng so sánh giống và khác',
  'ProblemPlan': 'Lập kế hoạch giải quyết vấn đề',
  'ConsequenceChain': 'Khám phá chuỗi hệ quả',
  'ParallelTracks': 'Ghép các tuyến truyện',
};

/// Biểu tượng của từng loại tương tác khi nghe; loại lạ dùng [Icons.hearing_rounded].
const listeningTypeIcon = <String, IconData>{
  'Checkpoint': Icons.flag_rounded,
  'RolePlay': Icons.theater_comedy_rounded,
  'CharacterLetter': Icons.abc_rounded,
  'PicturePrediction': Icons.image_rounded,
  'WhoSaidIt': Icons.chat_bubble_rounded,
  'PictureSearch': Icons.search_rounded,
  'TrueFalse': Icons.rule_rounded,
  'FollowAction': Icons.back_hand_rounded,
  'EventOrdering': Icons.format_list_numbered_rounded,
  'SentenceBuilder': Icons.view_module_rounded,
  'AlternateReading': Icons.groups_rounded,
  'InferenceQuestion': Icons.lightbulb_rounded,
  'CauseEffect': Icons.link_rounded,
  'SceneTitle': Icons.label_rounded,
  'ThoughtBubble': Icons.cloud_rounded,
  'CharacterTrial': Icons.balance_rounded,
  'FindWrongDetail': Icons.manage_search_rounded,
  'RelationshipMap': Icons.hub_rounded,
  'StoryEditor': Icons.edit_rounded,
  'WhatIf': Icons.auto_awesome_rounded,
  'FillBlank': Icons.text_fields_rounded,
  'ReadAloud': Icons.mic_rounded,
  'LogicPuzzle': Icons.extension_rounded,
  'CompareTable': Icons.view_column_rounded,
  'ProblemPlan': Icons.checklist_rounded,
  'ConsequenceChain': Icons.account_tree_rounded,
  'ParallelTracks': Icons.merge_rounded,
};

const _verdictLabel = {
  'reasonable': 'Hợp lý',
  'notYet': 'Chưa hợp lý',
  'couldBeBetter': 'Có thể làm tốt hơn',
};

const _stepLabel = {'sound': 'Đọc âm', 'trace': 'Vẽ chữ'};

// Mỗi thẻ (câu đúng/sai, cặp nguyên nhân) có lượt thử riêng nên chấm theo từng thẻ.
const _perCard = {'TrueFalse', 'CauseEffect'};
// answerText của các loại này là JSON hoặc trống, hoặc đã có trường riêng để hiển thị.
const _noPickText = {
  'CharacterTrial', 'AlternateReading', 'PictureSearch', 'RelationshipMap',
  'StoryEditor', 'EventOrdering', 'SentenceBuilder',
};

enum ListeningTone { first, later, seen }
typedef ListeningOutcome = ({ListeningTone tone, String text});

/// Kết quả nhẹ nhàng của một chuỗi lần thử; null khi chưa có lần thử nào.
ListeningOutcome? listeningOutcome(List<ParentListeningChoiceDto> choices) {
  if (choices.isEmpty) return null;
  final i = choices.indexWhere((c) => c.isMatch == true);
  if (i == 0) return (tone: ListeningTone.first, text: '⭐ Tự tìm ra');
  if (i > 0) return (tone: ListeningTone.later, text: '🌱 Tìm ra ở lần ${i + 1}');
  return (tone: ListeningTone.seen, text: '💡 Cùng xem gợi ý');
}

/// Kết quả hiện ở huy hiệu của cả tương tác (cũng là phần của vòng "Tương tác khi nghe"); null khi không chấm hoặc chấm theo từng thẻ.
ListeningOutcome? listeningOutcomeOf(ParentListeningFeedbackDto it) =>
    it.graded && !_perCard.contains(it.type) ? listeningOutcome(it.choices) : null;

/// Tương tác chưa làm có nằm trong mẫu số của vòng không (cùng luật với [listeningOutcomeOf]).
bool skippedCountsInRing(ParentSkippedListeningDto s) =>
    s.graded && !_perCard.contains(s.type);

/// Nhãn vị trí của ô (slotKey) dễ hiểu cho phụ huynh; null nếu khoá lạ.
String? slotLabel(String slotKey) {
  if (slotKey == 'column:1') return 'Chỉ có ở nhân vật thứ nhất';
  if (slotKey == 'column:2') return 'Cả hai';
  if (slotKey == 'column:3') return 'Chỉ có ở nhân vật thứ hai';
  if (slotKey == 'meet') return 'Điểm gặp nhau';
  final slot = RegExp(r'^slot:(\d+)$').firstMatch(slotKey);
  if (slot != null) return 'Bước ${slot.group(1)}';
  final track = RegExp(r'^track:(\d+):(\d+)$').firstMatch(slotKey);
  if (track != null) return 'Hàng ${track.group(1)}, ô ${track.group(2)}';
  return null;
}

Widget _outcomeChip(TtColors tt, ListeningOutcome o) => LearningChip(
  label: o.text,
  color: switch (o.tone) {
    ListeningTone.first => tt.okInk,
    ListeningTone.later => tt.warnInk,
    ListeningTone.seen => tt.muted,
  },
);

/// Mục "Tương tác khi nghe" trong chi tiết lần đọc: mỗi tương tác một thẻ.
class LearningListeningPart extends StatelessWidget {
  const LearningListeningPart({
    super.key,
    required this.items,
    this.skipped = const [],
  });

  final List<ParentListeningFeedbackDto> items;
  final List<ParentSkippedListeningDto> skipped;

  @override
  Widget build(BuildContext context) {
    final cards = <Widget>[
      for (final it in items) _ListeningCard(it: it),
      for (final s in skipped) _SkippedCard(s: s),
    ];
    final animate = !MediaQuery.disableAnimationsOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < cards.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i == cards.length - 1 ? 0 : 8),
            child: animate
                ? cards[i]
                    .animate(delay: (60 * i).ms)
                    .fadeIn(duration: 300.ms)
                    .moveY(
                      begin: 10,
                      end: 0,
                      duration: 300.ms,
                      curve: Curves.easeOutCubic,
                    )
                : cards[i],
          ),
      ],
    );
  }
}

class _ListeningCard extends StatelessWidget {
  const _ListeningCard({required this.it});

  final ParentListeningFeedbackDto it;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final perCard = _perCard.contains(it.type);
    final hasWords = it.wordStatuses.isNotEmpty || it.lines.isNotEmpty;
    final picks = perCard || _noPickText.contains(it.type)
        ? const <String>[]
        : [
            for (final c in it.choices)
              if ((c.selectedOptionId != null || it.type == 'FillBlank') &&
                  (c.answerText ?? '').isNotEmpty)
                c.answerText!,
          ];
    final outcome = listeningOutcomeOf(it);
    final steps = it.steps.entries.where((e) => e.value != null).toList();
    final placements = [...it.placements]
      ..sort((a, b) => (a.slotKey ?? '').compareTo(b.slotKey ?? ''));
    final reason = (it.reasonText ?? '').isNotEmpty &&
            !picks.contains(it.reasonText) &&
            it.reasonText != it.freeText
        ? it.reasonText
        : null;

    final mark = outcome != null
        ? _outcomeChip(tt, outcome)
        : !it.graded && it.choices.isNotEmpty && !hasWords
            ? LearningChip(
                label: '✨ Ý tưởng riêng',
                color: tt.goldDeep,
                fill: tt.gold,
              )
            : null;

    final body = <Widget>[
      _StopHeader(type: it.type, mark: mark),
      if ((it.prompt ?? '').isNotEmpty) _PromptLine(it.prompt!),
      if (picks.length == 1)
        _Say([const _SayText('Bé nghĩ:'), _Bubble('“${picks[0]}”')])
      else if (picks.length > 1)
        _Say([
          _SayText(
            'Bé thử ${picks.sublist(0, picks.length - 1).map((p) => '“$p”').join(', ')}, rồi chọn',
          ),
          _Bubble('“${picks.last}”'),
        ]),
      if (it.type == 'PictureSearch' && it.taps.isNotEmpty)
        _Say([_SayText('Bé chạm vào tranh ${it.taps.length} lần')]),
      if (perCard)
        for (final tries in _byCard(it.choices))
          _Inner(
            text: tries.last.answerText ?? '',
            chips: [
              if (tries.last.truth != null)
                LearningChip(
                  label: 'Bé chọn ${tries.last.truth! ? '✓ Đúng' : '✗ Sai'}',
                  color: tt.muted,
                ),
              if (it.graded) _outcomeChip(tt, listeningOutcome(tries)!),
            ],
          ),
      if (steps.isNotEmpty)
        _Say([
          const _SayText('Bé tập:'),
          for (final s in steps)
            LearningChip(
              label: s.value == 'tried'
                  ? '${_stepLabel[s.key] ?? s.key} ✓'
                  : '${_stepLabel[s.key] ?? s.key} · bỏ qua',
              color: s.value == 'tried' ? tt.okInk : tt.muted,
            ),
        ]),
      ?_wordResult(tt, it.wordStatuses, it.unclearWords),
      if ((it.speaker ?? '').isNotEmpty)
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Bé hóa thân thành ',
                style: textTheme.bodyMedium?.copyWith(
                  color: tt.muted,
                  fontWeight: FontWeight.w700,
                ),
              ),
              TextSpan(
                text: it.speaker!,
                style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      for (final l in it.lines)
        _Inner(text: l.text, below: _wordResult(tt, l.wordStatuses, l.unclearWords)),
      if (it.verdict != null || reason != null)
        _Say([
          if (it.verdict != null) ...[
            const _SayText('Bé thấy nhân vật làm vậy là'),
            LearningChip(
              label: _verdictLabel[it.verdict] ?? it.verdict!,
              color: tt.goldDeep,
              fill: tt.gold,
            ),
          ],
          if (reason != null) ...[
            const _SayText('vì'),
            _Bubble('“$reason”'),
          ],
        ]),
      if ((it.freeText ?? '').isNotEmpty)
        _Say([const _SayText('Bé tự nghĩ ra:'), _Bubble('“${it.freeText}”')]),
      if (it.hasFreeVoice)
        Align(
          alignment: Alignment.centerLeft,
          child: LearningChip(
            label: 'Bé có nói thêm ý riêng',
            color: tt.muted,
            icon: Icons.mic_rounded,
          ),
        ),
      for (final p in placements) () {
        final label = p.slotKey == null ? null : slotLabel(p.slotKey!);
        final chips = [
          if (p.matched != null)
            LearningChip(
              label: p.matched! ? 'Phù hợp' : 'Chưa phù hợp',
              color: p.matched! ? tt.okInk : tt.warnInk,
            ),
        ];
        if (label != null) {
          final hasPositive = p.positive != null && p.positive!.isNotEmpty;
          final hasLimitation = p.limitation != null && p.limitation!.isNotEmpty;
          return _Inner(
            text: '$label: ${p.cardText ?? '—'}',
            chips: chips,
            below: hasPositive || hasLimitation
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (hasPositive)
                        Text('Ưu điểm: ${p.positive}', style: textTheme.bodyMedium),
                      if (hasLimitation)
                        Text('Hạn chế: ${p.limitation}', style: textTheme.bodyMedium),
                    ],
                  )
                : null,
          );
        }
        return _Inner(
          text: 'Đường nối ${p.edgeIndex + 1}: ${p.cardText ?? '—'}',
          chips: chips,
        );
      }(),
      if (it.keptSentences.isNotEmpty) ...[
        const _SayText('Bé giữ lại:'),
        for (var i = 0; i < it.keptSentences.length; i++)
          Text('${i + 1}. ${it.keptSentences[i]}', style: textTheme.bodyMedium),
      ],
    ];

    return _CardFrame(children: body);
  }
}

/// Khung thẻ lá sen: nền ấm nhẹ, viền mảnh; thẻ bỏ qua dùng nền dịu hơn.
class _CardFrame extends StatelessWidget {
  const _CardFrame({required this.children, this.skipped = false});

  final List<Widget> children;
  final bool skipped;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: skipped
            ? tt.surface
            : Color.alphaBlend(tt.gold.withValues(alpha: 0.08), tt.surface),
        borderRadius: BorderRadius.circular(TtRadius.md),
        border: Border.all(
          color: skipped
              ? tt.line
              : Color.alphaBlend(tt.gold.withValues(alpha: 0.45), tt.line),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(height: 6),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// Đầu thẻ điểm dừng: chấm tròn biểu tượng, tên loại tương tác và dấu kết quả.
class _StopHeader extends StatelessWidget {
  const _StopHeader({
    required this.type,
    required this.mark,
    this.skipped = false,
  });

  final String type;
  final Widget? mark;
  final bool skipped;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 26,
          height: 26,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: skipped
                ? tt.surface
                : tt.primary.withValues(alpha: 0.16),
            border: Border.all(
              color: skipped ? tt.line : tt.primary,
              width: 2,
            ),
          ),
          child: Icon(
            listeningTypeIcon[type] ?? Icons.hearing_rounded,
            size: 14,
            color: skipped ? tt.muted : tt.primary,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            listeningTypeLabel[type] ?? 'Tương tác',
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: skipped ? tt.muted : tt.primaryStrong,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (mark != null) ...[
          const SizedBox(width: 8),
          mark!,
        ],
      ],
    );
  }
}

/// Dòng câu hỏi/gợi ý một dòng gọn của điểm dừng.
class _PromptLine extends StatelessWidget {
  const _PromptLine(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: context.tt.muted,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

/// Tương tác con chưa làm: đầu thẻ mờ kèm chữ "Bé bỏ qua" và câu hỏi (nếu có).
class _SkippedCard extends StatelessWidget {
  const _SkippedCard({required this.s});

  final ParentSkippedListeningDto s;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    return Opacity(
      opacity: 0.6,
      child: _CardFrame(
        skipped: true,
        children: [
          _StopHeader(
            type: s.type,
            skipped: true,
            mark: Text(
              'Bé bỏ qua',
              style: textTheme.bodySmall?.copyWith(
                color: tt.muted,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if ((s.prompt ?? '').isNotEmpty) _PromptLine(s.prompt!),
        ],
      ),
    );
  }
}

/// Gom lượt thử theo thẻ con đã chọn (giữ thứ tự xuất hiện).
List<List<ParentListeningChoiceDto>> _byCard(List<ParentListeningChoiceDto> choices) {
  final groups = <int, List<ParentListeningChoiceDto>>{};
  for (final c in choices) {
    (groups[c.selectedOptionId ?? -1] ??= []).add(c);
  }
  return groups.values.toList();
}

Widget? _wordResult(TtColors tt, List<String> statuses, List<String> unclear) {
  if (statuses.isEmpty) return null;
  final good = statuses.where((s) => s == 'Good').length;
  return Wrap(
    spacing: 6,
    runSpacing: 6,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < statuses.length; i++) ...[
            if (i > 0) const SizedBox(width: 3),
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: statuses[i] == 'Good' ? tt.primary : tt.gold,
              ),
            ),
          ],
        ],
      ),
      LearningChip(label: '$good/${statuses.length} chữ đọc rõ', color: tt.okInk),
      for (final w in unclear) LearningChip(label: w, color: tt.warnInk),
    ],
  );
}

class _Bubble extends StatelessWidget {
  const _Bubble(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: Color.alphaBlend(tt.gold.withValues(alpha: 0.22), tt.surface),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(4),
          topRight: Radius.circular(12),
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _Say extends StatelessWidget {
  const _Say(this.children);

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: children,
    );
  }
}

class _SayText extends StatelessWidget {
  const _SayText(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: context.tt.muted,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

/// Dòng con trong thẻ (một câu, một lượt đọc, một đường nối).
class _Inner extends StatelessWidget {
  const _Inner({required this.text, this.chips = const [], this.below});

  final String text;
  final List<Widget> chips;
  final Widget? below;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(TtRadius.sm),
        border: Border.all(color: tt.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text, style: Theme.of(context).textTheme.bodyMedium),
          if (chips.isNotEmpty) ...[
            const SizedBox(height: 6),
            Wrap(spacing: 6, runSpacing: 6, children: chips),
          ],
          if (below != null) ...[const SizedBox(height: 6), below!],
        ],
      ),
    );
  }
}
