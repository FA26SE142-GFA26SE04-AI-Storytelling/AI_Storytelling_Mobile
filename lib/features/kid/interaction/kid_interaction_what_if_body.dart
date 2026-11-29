import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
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
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (_s.pictureUrl != null) ...[KidStagePicture(url: _s.pictureUrl), const SizedBox(height: 14)],
      for (var i = 0; i < outcomes.length; i++) ...[
        KidChoiceCard(
          label: outcomes[i].text,
          leading: Icon(Icons.auto_awesome_rounded, color: tt.goldDeep),
          tone: _picked == outcomes[i].id ? (_s.done ? KidCardTone.star : KidCardTone.selected)
              : _s.done ? KidCardTone.dim : KidCardTone.idle,
          onTap: _locked ? null : () {
            setState(() => _picked = outcomes[i].id);
            _s.submit(ListeningAttemptRequest(optionId: outcomes[i].id));
          },
        ).animate().fadeIn(delay: (i * 80).ms, duration: 300.ms).slideY(begin: 0.15, end: 0),
        const SizedBox(height: 10),
      ],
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
