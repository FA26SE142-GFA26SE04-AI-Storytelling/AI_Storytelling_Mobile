import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';
import 'kid_world.dart';

/// FindWrongDetail (tuổi 9): hệ thống kể lại cảnh (đọc to + hiện chữ) có một chi tiết bị đổi. Bé chạm câu nghi lạ,
/// rồi chọn chi tiết đúng trong 3 lựa chọn; gửi sentenceIndex + optionId. Chưa đúng: gợi ý, chọn lại 1 lần;
/// đúng / hết lượt: tô câu và chi tiết đúng + lời giải thích.
class KidInteractionWrongDetailBody extends StatefulWidget {
  const KidInteractionWrongDetailBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionWrongDetailBody> createState() => _KidInteractionWrongDetailBodyState();
}

class _KidInteractionWrongDetailBodyState extends State<KidInteractionWrongDetailBody> {
  int? _sentence, _option;
  KidStage get _s => widget.stage;
  bool get _locked => _s.busy || _s.done;

  Future<void> _pick(int optionId) async {
    if (_locked || _sentence == null) return;
    setState(() => _option = optionId);
    final r = await _s.submit(
      ListeningAttemptRequest(sentenceIndex: _sentence, optionId: optionId),
      then: (r) => [('explanation', r.explanationAudioUrl)],
    );
    if (r != null && r.canRetry && mounted) {
      setState(() {
        _sentence = null;
        _option = null;
      });
    }
  }

  KidCardTone _sentenceTone(int i) {
    final r = _s.busy ? null : _s.result;
    if (r != null && (r.matched == true && i == _sentence || r.revealed && i == r.correctSentenceIndex)) return KidCardTone.ok;
    if (i == _sentence) return KidCardTone.selected;
    return _s.done ? KidCardTone.dim : KidCardTone.idle;
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final it = _s.interaction;
    final r = _s.busy ? null : _s.result;
    final sentences = it.retoldSentences ?? const <InteractionRetoldSentence>[];
    final explanation = (r?.explanation ?? '').trim();
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      KidPanel(
        borderColor: tt.gold,
        padding: const EdgeInsets.all(10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Icon(Icons.search_rounded, color: tt.goldDeep, size: 28),
            const SizedBox(width: 8),
            Expanded(child: Text('Câu nào nghe lạ?', style: KidStageText.card(tt).copyWith(color: tt.goldDeep))),
            if (_s.urls['text'] != null)
              KidSpeakerButton(onPressed: () => _s.playUrl(_s.urls['text'], 'text'), tooltip: 'Nghe lại', size: 44),
          ]),
          const SizedBox(height: 8),
          for (final s in sentences) ...[
            GestureDetector(
              onTap: _locked ? null : () => setState(() => _sentence = s.index),
              child: AnimatedContainer(
                duration: 200.ms,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: kidCardDecoration(tt, _sentenceTone(s.index), radius: 16, world: KidWorldScope.of(context)),
                child: Text(s.text, style: KidStageText.card(tt).copyWith(
                  backgroundColor: _s.playingKey == 'text' ? tt.gold.withValues(alpha: 0.18) : null,
                )),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ]),
      ),
      if (_sentence != null || r != null) ...[
        const SizedBox(height: 14),
        Text('Trong truyện, chi tiết đúng là:', style: KidStageText.card(tt)),
        const SizedBox(height: 8),
        for (final o in it.options) ...[
          KidChoiceCard(
            label: o.text,
            tone: r != null && (r.matched == true && o.id == _option || r.revealed && o.id == r.correctOptionId)
                ? KidCardTone.ok
                : o.id == _option ? KidCardTone.selected : _s.done ? KidCardTone.dim : KidCardTone.idle,
            onTap: _locked || _sentence == null ? null : () => _pick(o.id),
          ).animate().fadeIn(duration: 250.ms),
          const SizedBox(height: 10),
        ],
      ],
      if (explanation.isNotEmpty)
        KidExplainPanel(
          text: explanation,
          onListen: r?.explanationAudioUrl == null ? null : () => _s.playUrl(r!.explanationAudioUrl, 'explanation'),
        ),
    ]);
  }
}
