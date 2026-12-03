import 'package:flutter/material.dart';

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

/// Kết quả nhẹ nhàng của một chuỗi lần thử; null khi chưa có lần thử nào.
String? listeningOutcome(List<ParentListeningChoiceDto> choices) {
  if (choices.isEmpty) return null;
  final i = choices.indexWhere((c) => c.isMatch == true);
  if (i == 0) return 'Đúng ngay';
  if (i > 0) return 'Đúng ở lần ${i + 1}';
  return 'Đã xem đáp án';
}

/// Kết quả hiện ở huy hiệu của cả tương tác (cũng là phần của vòng "Tương tác khi nghe"); null khi không chấm hoặc chấm theo từng thẻ.
String? listeningOutcomeOf(ParentListeningFeedbackDto it) =>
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

Widget _outcomeChip(TtColors tt, String text) => LearningChip(
  label: text,
  color: text == 'Đúng ngay'
      ? tt.okInk
      : text.startsWith('Đúng')
      ? tt.warnInk
      : tt.muted,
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < cards.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i == cards.length - 1 ? 0 : 8),
            child: cards[i],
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
    final tries = it.type == 'AlternateReading' || perCard ? 0 : it.choiceCount;
    final outcome = listeningOutcomeOf(it);
    final steps = it.steps.entries.where((e) => e.value != null).toList();
    final placements = [...it.placements]
      ..sort((a, b) => (a.slotKey ?? '').compareTo(b.slotKey ?? ''));

    final chips = <Widget>[
      if (tries > 0) LearningChip(label: '$tries lần thử', color: tt.muted),
      if (outcome != null) _outcomeChip(tt, outcome),
      if (!it.graded && it.choices.isNotEmpty && !hasWords)
        LearningChip(label: 'Không chấm', color: tt.muted),
    ];

    final body = <Widget>[
      Text(
        listeningTypeLabel[it.type] ?? 'Tương tác',
        style: textTheme.titleSmall,
      ),
      if (chips.isNotEmpty) Wrap(spacing: 6, runSpacing: 6, children: chips),
      if ((it.prompt ?? '').isNotEmpty)
        Text(it.prompt!, style: textTheme.bodyMedium?.copyWith(color: tt.muted)),
      if (picks.isNotEmpty)
        _Labeled(label: 'Con chọn', value: picks.map((p) => '“$p”').join(' → ')),
      if (perCard)
        for (final tries in _byCard(it.choices))
          _Inner(
            text: tries.last.answerText ?? '',
            chips: [
              if (tries.last.truth != null)
                LearningChip(
                  label: 'Con chọn ${tries.last.truth! ? '✓ Đúng' : '✗ Sai'}',
                  color: tt.muted,
                ),
              if (it.graded) _outcomeChip(tt, listeningOutcome(tries)!),
            ],
          ),
      if (steps.isNotEmpty)
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final s in steps)
              LearningChip(
                label:
                    '${_stepLabel[s.key] ?? s.key}: ${s.value == 'tried' ? 'Đã thử' : 'Bỏ qua'}',
                color: s.value == 'tried' ? tt.okInk : tt.muted,
              ),
          ],
        ),
      ?_wordResult(tt, it.wordStatuses, it.unclearWords),
      if ((it.speaker ?? '').isNotEmpty)
        _Labeled(label: 'Con đóng vai', value: it.speaker!),
      for (final l in it.lines)
        _Inner(text: l.text, below: _wordResult(tt, l.wordStatuses, l.unclearWords)),
      if (it.verdict != null)
        Wrap(
          spacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              'Con đánh giá',
              style: textTheme.bodyMedium?.copyWith(
                color: tt.muted,
                fontWeight: FontWeight.w700,
              ),
            ),
            LearningChip(
              label: _verdictLabel[it.verdict] ?? it.verdict!,
              color: tt.goldDeep,
              fill: tt.gold,
            ),
          ],
        ),
      if ((it.reasonText ?? '').isNotEmpty)
        _Labeled(label: 'Lý do', value: '“${it.reasonText}”'),
      if ((it.freeText ?? '').isNotEmpty)
        _Labeled(label: 'Con tự viết', value: '“${it.freeText}”'),
      if (it.hasFreeVoice)
        Align(
          alignment: Alignment.centerLeft,
          child: LearningChip(
            label: 'Con có nói lời giải thích riêng',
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
        Text(
          'Con giữ lại',
          style: textTheme.bodyMedium?.copyWith(
            color: tt.muted,
            fontWeight: FontWeight.w700,
          ),
        ),
        for (var i = 0; i < it.keptSentences.length; i++)
          Text('${i + 1}. ${it.keptSentences[i]}', style: textTheme.bodyMedium),
      ],
    ];

    return _CardFrame(children: body);
  }
}

/// Khung thẻ tương tác: viền vàng bên trái, các dòng cách nhau 6px.
class _CardFrame extends StatelessWidget {
  const _CardFrame({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: tt.surface.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(TtRadius.md),
        border: Border.all(color: tt.line2),
      ),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border(left: BorderSide(color: tt.gold, width: 4)),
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
      ),
    );
  }
}

/// Tương tác con chưa làm: tên loại, câu hỏi (nếu có) và chip "Chưa làm".
class _SkippedCard extends StatelessWidget {
  const _SkippedCard({required this.s});

  final ParentSkippedListeningDto s;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    return _CardFrame(
      children: [
        Text(listeningTypeLabel[s.type] ?? 'Tương tác', style: textTheme.titleSmall),
        Wrap(children: [LearningChip(label: 'Chưa làm', color: tt.muted)]),
        if ((s.prompt ?? '').isNotEmpty)
          Text(s.prompt!, style: textTheme.bodyMedium?.copyWith(color: tt.muted)),
      ],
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
    children: [
      LearningChip(label: '$good/${statuses.length} chữ đọc rõ', color: tt.okInk),
      for (final w in unclear) LearningChip(label: w, color: tt.warnInk),
    ],
  );
}

class _Labeled extends StatelessWidget {
  const _Labeled({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$label  ',
            style: textTheme.bodyMedium?.copyWith(
              color: context.tt.muted,
              fontWeight: FontWeight.w700,
            ),
          ),
          TextSpan(text: value, style: textTheme.titleSmall),
        ],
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
