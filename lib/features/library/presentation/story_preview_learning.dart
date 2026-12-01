import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/theme/tt_radius.dart';
import '../../../core/widgets/tt_card.dart';
import '../../../models/community_learning_preview_dto.dart';
import '../data/story_learning_logic.dart';

/// Dải chọn độ tuổi xem trước tương tác.
class PreviewAgeChips extends StatelessWidget {
  const PreviewAgeChips({
    super.key,
    required this.ages,
    required this.selected,
    required this.onSelected,
  });

  final List<int> ages;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final age in ages)
          ChoiceChip(
            label: Text('$age tuổi'),
            selected: age == selected,
            showCheckmark: false,
            selectedColor: tt.gold,
            labelStyle: TextStyle(
              color: age == selected ? TtColors.light.inkWarm : tt.text,
            ),
            onSelected: (_) => onSelected(age),
          ),
      ],
    );
  }
}

/// Thẻ hiển thị một câu tương tác nghe xem trước.
class PreviewInteractionCard extends StatelessWidget {
  const PreviewInteractionCard({
    super.key,
    required this.item,
    required this.index,
  });

  final ListeningPreviewItemDto item;
  final int index;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;

    final question = (item.prompt ?? item.targetLabel ?? item.hiddenWord ?? '').trim();
    final quote = (item.sourceQuote ?? '').trim();
    final hint = (item.hint ?? '').trim();
    final explanation = (item.explanation ?? '').trim();
    final options = item.options.toList()..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

    return ClipRRect(
      borderRadius: BorderRadius.circular(TtRadius.md),
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Color.alphaBlend(tt.gold.withValues(alpha: .10), tt.surface),
          border: Border(
            top: BorderSide(color: tt.line),
            right: BorderSide(color: tt.line),
            bottom: BorderSide(color: tt.line),
            left: BorderSide(color: tt.gold, width: 4),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.headphones_rounded, size: 20, color: tt.text),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Tương tác: ${listeningTypeLabels[item.type] ?? item.type}',
                    style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700, color: tt.text),
                  ),
                ),
              ],
            ),
            if (question.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(question, style: textTheme.bodyMedium?.copyWith(color: tt.text)),
            ],
            if (quote.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                '“$quote”',
                style: textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic, color: tt.muted),
              ),
            ],
            if (options.isNotEmpty) ...[
              const SizedBox(height: 8),
              for (var i = 0; i < options.length; i++) ...[
                if (i > 0) const SizedBox(height: 6),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      options[i].isMatch ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                      size: 18,
                      color: options[i].isMatch ? tt.primary : tt.muted,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        options[i].text,
                        style: options[i].isMatch
                            ? textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700, color: tt.primary)
                            : textTheme.bodyMedium?.copyWith(color: tt.text),
                      ),
                    ),
                  ],
                ),
              ],
            ],
            if (hint.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text('Gợi ý: $hint', style: textTheme.bodySmall?.copyWith(color: tt.muted)),
            ],
            if (explanation.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text('Giải thích: $explanation', style: textTheme.bodyMedium?.copyWith(color: tt.text)),
            ],
          ],
        ),
      ),
    ).animate(delay: (index * 60).ms).fadeIn(duration: 250.ms).slideY(begin: 0.04, end: 0, duration: 250.ms);
  }
}

/// Khối xem trước danh sách câu đố cuối truyện.
class PreviewQuizPage extends StatelessWidget {
  const PreviewQuizPage({
    super.key,
    required this.items,
  });

  final List<QuizPreviewItemDto> items;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.quiz_rounded, size: 24, color: tt.text),
            const SizedBox(width: 8),
            Text(
              'Câu đố cuối truyện',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: tt.text),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          TtCard(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${i + 1}. ${items[i].question}',
                  style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700, color: tt.text),
                ),
                if (items[i].choices != null && items[i].choices!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  for (var c = 0; c < items[i].choices!.length; c++) ...[
                    if (c > 0) const SizedBox(height: 6),
                    if (quizChoiceIsRight(items[i].type, items[i].choices![c], items[i].correctAnswer))
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_rounded, size: 18, color: tt.primary),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              items[i].choices![c],
                              style: textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: tt.primary,
                              ),
                            ),
                          ),
                        ],
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.only(left: 26),
                        child: Text(
                          items[i].choices![c],
                          style: textTheme.bodyMedium?.copyWith(color: tt.muted),
                        ),
                      ),
                  ],
                ] else if ((items[i].correctAnswer ?? '').trim().isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Đáp án: ${items[i].correctAnswer!.trim()}',
                    style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600, color: tt.primary),
                  ),
                ],
              ],
            ),
          ).animate(delay: (i * 60).ms).fadeIn(duration: 250.ms).slideY(begin: 0.04, end: 0, duration: 250.ms),
        ],
      ],
    );
  }
}
