import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_interaction_choice_body.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// Tuổi 8, chọn một đáp án rồi xem lí do:
/// InferenceQuestion: đoạn truyện (đọc to) + câu hỏi; sau khi trả lời tô sáng manh mối + giải thích.
/// SceneTitle: tranh của cảnh + 3 tiêu đề; giải thích khi đúng / lộ đáp án.
/// ThoughtBubble: tranh + 3 bong bóng suy nghĩ; đúng / lộ đáp án thì nhân vật biểu lộ cảm xúc.
class KidInteractionReasoningBody extends StatelessWidget {
  const KidInteractionReasoningBody({super.key, required this.stage});
  final KidStage stage;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final it = stage.interaction;
    final r = stage.busy ? null : stage.result;
    final explanation = (r?.explanation ?? '').trim();
    final passage = (it.passage ?? '').trim();
    final emotion = r?.revealEmotion;

    Widget? above;
    if (it.type == 'InferenceQuestion' && passage.isNotEmpty) {
      final clues = [for (final c in r?.clueSpans ?? const <ListeningClueSpan>[]) (start: c.start, end: c.end)];
      above = KidPanel(
        borderColor: tt.gold,
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: clues.isEmpty
                ? KidKaraokeText(
                    text: passage, active: stage.playingKey == 'text', position: stage.position,
                    timings: it.audioWordTimings['text'], textAlign: TextAlign.start,
                    style: KidStageText.card(tt),
                  )
                : KidMarkedText(text: passage, marks: clues),
          ),
          if (stage.urls['text'] != null)
            KidSpeakerButton(onPressed: () => stage.playUrl(stage.urls['text'], 'text'), tooltip: 'Nghe đoạn', size: 44),
        ]),
      );
    }

    return KidInteractionChoiceBody(
      stage: stage,
      bubble: it.type == 'ThoughtBubble',
      // Thiếu tranh thì vẫn hiện khung với ảnh mặc định (cảm xúc ThoughtBubble hiện trên tranh).
      picture: it.type == 'InferenceQuestion' ? null : it.sceneImageUrl ?? stage.pictureUrl ?? '',
      pictureOverlay: emotion == null
          ? null
          : Align(
              alignment: Alignment.topRight,
              child: Container(
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: tt.panel.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: tt.gold, width: 3),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(kidEmotionEmoji(emotion), style: const TextStyle(fontSize: 36)),
                  const SizedBox(width: 6),
                  Text(emotion, style: KidStageText.card(tt)),
                ]),
              ).animate().scale(begin: const Offset(0.3, 0.3), duration: 400.ms, curve: Curves.elasticOut),
            ),
      above: above,
      then: (r) => [('explanation', r.explanationAudioUrl)],
      below: explanation.isEmpty
          ? null
          : KidExplainPanel(
              text: explanation,
              onListen: r?.explanationAudioUrl == null ? null : () => stage.playUrl(r!.explanationAudioUrl, 'explanation'),
            ),
    );
  }
}
