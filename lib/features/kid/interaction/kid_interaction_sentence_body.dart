import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_mic_coach.dart';
import 'kid_slot_board.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// SentenceBuilder (tuổi 7): chạm thẻ từ để nghe, kéo (hoặc chạm thẻ rồi chạm ô) vào ô theo thứ tự.
/// Xong: hệ thống đọc câu ghép (chữ sáng theo giọng); chưa đúng: ghép lại 1 lần; hết lượt: hiện câu đúng.
/// Rồi bé đọc to cả câu bằng mic (chấm mềm, có Bỏ qua).
class KidInteractionSentenceBody extends StatefulWidget {
  const KidInteractionSentenceBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionSentenceBody> createState() => _KidInteractionSentenceBodyState();
}

class _KidInteractionSentenceBodyState extends State<KidInteractionSentenceBody> {
  late final List<InteractionCard> _cards = widget.stage.interaction.wordCards ?? const [];
  late final KidSlots _slots = KidSlots(widget.stage.interaction.slotCount ?? _cards.length);
  bool _built = false;

  KidStage get _s => widget.stage;

  Future<void> _send() async {
    final r = await _s.submit(
      ListeningAttemptRequest(orderedOptionIds: _slots.ids),
      doneWhen: (r) => (r.matched == true || r.revealed) && _s.actions.readAloud == null,
      then: (r) => [if (r.matched == true || r.revealed) ('sentence', r.sentenceAudioUrl)],
    );
    if (r == null || !mounted) return;
    setState(() {
      if (r.revealed && r.correctOrderOptionIds != null) _slots.fill(r.correctOrderOptionIds!);
      if (r.canRetry) _slots.clear();
      _built = r.matched == true || r.revealed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final byId = {for (final c in _cards) c.id: c};
    final r = _s.result;
    final sentence = _built ? _slots.slots.map((id) => byId[id]?.text ?? '').join(' ') : '';

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      KidSlotBoard(
        state: _slots,
        pool: [for (final c in _cards) c.id],
        enabled: !_s.busy && !_built,
        slotTone: (_) => _built ? KidCardTone.ok : KidCardTone.idle,
        onCardTap: (id) => _s.playUrl(byId[id]?.audioUrl),
        onChanged: () => setState(() {}),
        card: (id, tone) => IntrinsicWidth(child: KidChoiceCard(label: byId[id]?.text ?? '', tone: tone, centered: true)),
      ),
      const SizedBox(height: 16),
      if (!_built)
        Center(
          child: KidBtn3D(
            label: 'Ghép xong', icon: Icons.check_rounded, color: tt.primary,
            onPressed: _slots.full && !_s.busy ? _send : null,
          ),
        )
      else ...[
        KidPanel(
          borderColor: tt.okInk,
          child: Row(children: [
            Expanded(
              child: KidKaraokeText(
                text: sentence, active: _s.playingKey == 'sentence', position: _s.position,
                timings: r?.sentenceWordTimings,
              ),
            ),
            if (r?.sentenceAudioUrl != null)
              KidSpeakerButton(onPressed: () => _s.playUrl(r!.sentenceAudioUrl, 'sentence'), tooltip: 'Nghe câu'),
          ]),
        ),
        if (_s.actions.readAloud != null && !_s.done) ...[
          const SizedBox(height: 14),
          KidMicCoach(
            recorder: _s.recorder,
            maxRetries: _s.interaction.maxVoiceRetries ?? 2,
            onSend: (p) => _s.actions.readAloud!(p),
            onPlayModel: r?.sentenceAudioUrl == null ? null : () => _s.playUrl(r!.sentenceAudioUrl, 'sentence'),
            onStopAudio: _s.stop,
            onUnclear: () {
              _s.say('Mình nghe chưa rõ, mình đọc lại nhé.');
              _s.play([('unclear', _s.urls['unclear']), ('sentence', r?.sentenceAudioUrl)]);
            },
            onFinished: (tried) {
              if (tried) _s.say('Em đọc hay lắm!', tone: KidNoteTone.ok);
              _s.finish();
            },
          ),
        ],
      ],
    ]);
  }
}
