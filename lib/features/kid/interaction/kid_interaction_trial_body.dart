import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_free_answer.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// CharacterTrial (tuổi 9): tình huống → bé chọn nhận định (hợp lý / chưa hợp lý / có thể tốt hơn) → chọn một lí do
/// soạn sẵn, hoặc gõ / nói ý riêng. Hệ thống đưa hai mặt (tích cực, hạn chế), không nói đúng sai.
class KidInteractionTrialBody extends StatefulWidget {
  const KidInteractionTrialBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionTrialBody> createState() => _KidInteractionTrialBodyState();
}

class _KidInteractionTrialBodyState extends State<KidInteractionTrialBody> {
  String? _verdict;
  int? _reason;
  KidStage get _s => widget.stage;
  bool get _locked => _s.busy || _s.done;

  List<(String, String?)> _twoSides(ListeningAttemptResult r) =>
      [('positive', r.positiveAudioUrl), ('limitation', r.limitationAudioUrl)];

  void _send(ListeningAttemptRequest request) => _s.submit(request, then: _twoSides);

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final it = _s.interaction;
    final situation = (it.situation ?? it.prompt ?? '').trim();
    final r = _s.busy ? null : _s.result;
    final positive = (r?.positive ?? '').trim(), limitation = (r?.limitation ?? '').trim();
    final reasons = it.reasons ?? const <InteractionOption>[];

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (situation.isNotEmpty)
        KidPanel(
          borderColor: tt.gold,
          child: Row(children: [
            Icon(Icons.gavel_rounded, color: tt.goldDeep, size: 30),
            const SizedBox(width: 10),
            Expanded(
              child: KidKaraokeText(
                text: situation, active: _s.playingKey == 'text', position: _s.position,
                timings: it.audioWordTimings['text'], textAlign: TextAlign.start, style: KidStageText.card(tt),
              ),
            ),
            if (_s.urls['text'] != null)
              KidSpeakerButton(onPressed: () => _s.playUrl(_s.urls['text'], 'text'), tooltip: 'Nghe lại', size: 44),
          ]),
        ),
      const SizedBox(height: 14),
      KidGrid(columns: MediaQuery.sizeOf(context).width >= 700 ? 3 : 1, spacing: 10, children: [
        for (final v in it.verdicts ?? const <InteractionVerdict>[])
          KidChoiceCard(
            label: v.label,
            centered: true,
            tone: _verdict == v.code ? KidCardTone.selected : _verdict != null && _s.done ? KidCardTone.dim : KidCardTone.idle,
            onTap: _locked ? null : () => setState(() => _verdict = v.code),
          ),
      ]),
      if (_verdict != null) ...[
        const SizedBox(height: 16),
        for (final o in reasons) ...[
          KidChoiceCard(
            label: o.text,
            leading: Icon(Icons.chat_rounded, color: tt.goldDeep),
            tone: _reason == o.id ? (_s.done ? KidCardTone.star : KidCardTone.selected) : _s.done ? KidCardTone.dim : KidCardTone.idle,
            onTap: _locked ? null : () {
              setState(() => _reason = o.id);
              _send(ListeningAttemptRequest(verdict: _verdict, reasonOptionId: o.id));
            },
          ).animate().fadeIn(duration: 250.ms),
          const SizedBox(height: 10),
        ],
        if (!_s.done && it.allowsFreeAnswer)
          KidFreeAnswer(
            recorder: _s.recorder,
            enabled: !_locked,
            maxLength: it.freeAnswerMaxLength ?? 100,
            onText: (t) => _send(ListeningAttemptRequest(verdict: _verdict, freeText: t)),
            onVoice: _s.actions.freeAnswer == null
                ? null
                : (path) async {
                    await _s.actions.freeAnswer!(path);
                    _send(ListeningAttemptRequest(verdict: _verdict, freeVoice: true));
                  },
          ),
      ],
      if (positive.isNotEmpty) ...[
        const SizedBox(height: 12),
        KidExplainPanel(
          text: positive, icon: Icons.thumb_up_rounded, color: tt.okInk,
          onListen: r?.positiveAudioUrl == null ? null : () => _s.playUrl(r!.positiveAudioUrl, 'positive'),
        ),
      ],
      if (limitation.isNotEmpty) ...[
        const SizedBox(height: 10),
        KidExplainPanel(
          text: limitation, icon: Icons.lightbulb_rounded,
          onListen: r?.limitationAudioUrl == null ? null : () => _s.playUrl(r!.limitationAudioUrl, 'limitation'),
        ),
      ],
    ]);
  }
}
