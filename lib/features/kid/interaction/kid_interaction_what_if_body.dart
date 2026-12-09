import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_free_answer.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// WhatIf (tuổi 9): "Nếu… thì…?" → chọn 1 trong 3 kết quả (hệ thống giải thích vì sao có thể xảy ra),
/// hoặc nói / gõ câu riêng (hệ thống cảm ơn, không chấm).
class KidInteractionWhatIfBody extends StatefulWidget {
  const KidInteractionWhatIfBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionWhatIfBody> createState() => _KidInteractionWhatIfBodyState();
}

class _KidInteractionWhatIfBodyState extends State<KidInteractionWhatIfBody> {
  int? _picked;
  KidStage get _s => widget.stage;
  bool get _locked => _s.busy || _s.done;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final it = _s.interaction;
    final outcomes = it.outcomes ?? const <InteractionOption>[];
    final short = kidIsShort(context);
    Widget card(int i) => KidChoiceCard(
      label: outcomes[i].text,
      leading: Icon(Icons.auto_awesome_rounded, color: tt.goldDeep),
      tone: _picked == outcomes[i].id ? (_s.done ? KidCardTone.star : KidCardTone.selected)
          : _s.done ? KidCardTone.dim : KidCardTone.idle,
      onTap: _locked ? null : () {
        setState(() => _picked = outcomes[i].id);
        _s.submit(ListeningAttemptRequest(optionId: outcomes[i].id));
      },
    ).animate().fadeIn(delay: (i * 80).ms, duration: 300.ms).slideY(begin: 0.15, end: 0);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (_s.pictureUrl != null) ...[KidStagePicture(url: _s.pictureUrl), const SizedBox(height: 14)],
      // Như web: đầu khung là hướng dẫn, câu "Nếu… thì…?" nằm trong thân (đọc bằng tiếng "text").
      if ((it.question ?? '').trim().isNotEmpty) ...[
        KidPanel(
          borderColor: tt.gold,
          child: Row(children: [
            Expanded(
              child: KidKaraokeText(
                text: it.question!.trim(), active: _s.playingKey == 'text', position: _s.position,
                timings: it.audioWordTimings['text'], textAlign: TextAlign.start, style: KidStageText.card(tt),
              ),
            ),
            if (_s.urls['text'] != null)
              KidSpeakerButton(onPressed: () => _s.playUrl(_s.urls['text'], 'text'), tooltip: 'Nghe câu hỏi', size: 44),
          ]),
        ),
        const SizedBox(height: 14),
      ],
      if (short && outcomes.isNotEmpty) ...[
        KidGrid(columns: outcomes.length.clamp(1, 3), spacing: 10, children: [for (var i = 0; i < outcomes.length; i++) card(i)]),
        const SizedBox(height: 10),
      ] else
        for (var i = 0; i < outcomes.length; i++) ...[card(i), const SizedBox(height: 10)],
      if (!_s.done && it.allowsFreeAnswer)
        KidFreeAnswer(
          recorder: _s.recorder,
          enabled: !_locked,
          maxLength: it.freeAnswerMaxLength ?? 100,
          onText: (t) => _s.submit(ListeningAttemptRequest(freeText: t)),
          onVoice: _s.actions.freeAnswer == null
              ? null
              : (path) async {
                  await _s.actions.freeAnswer!(path);
                  await _s.submit(const ListeningAttemptRequest(freeVoice: true));
                },
        ),
    ]);
  }
}
