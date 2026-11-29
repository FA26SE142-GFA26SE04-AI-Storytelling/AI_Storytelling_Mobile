import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/tt_frog.dart';
import 'kid_stage_widgets.dart';

/// Đầu sân khấu: ếch + câu hỏi to (sáng theo giọng đọc) + loa nghe lại + nút đóng.
class KidInteractionPromptArea extends StatelessWidget {
  const KidInteractionPromptArea({
    super.key,
    required this.mood,
    required this.prompt,
    required this.onReplay,
    required this.onClose,
    required this.active,
    required this.position,
    this.timings,
  });

  final TtFrogMood mood;
  final String prompt;
  final VoidCallback? onReplay;
  final VoidCallback onClose;
  final bool active;
  final Stream<Duration> position;
  final String? timings;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final compact = MediaQuery.sizeOf(context).height < 700;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 6, 6),
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        TtFrog(key: ValueKey(mood), mood: mood, size: compact ? 56 : 72),
        const SizedBox(width: 10),
        Expanded(
          child: KidKaraokeText(
            text: prompt,
            active: active,
            position: position,
            timings: timings,
            textAlign: TextAlign.start,
            style: KidStageText.question(tt).copyWith(fontSize: compact ? 22 : 26),
          ),
        ),
        const SizedBox(width: 8),
        if (onReplay != null) KidSpeakerButton(onPressed: onReplay),
        IconButton(
          tooltip: 'Để sau',
          iconSize: 30,
          onPressed: onClose,
          icon: const Icon(Icons.close_rounded),
        ),
      ]),
    );
  }
}
