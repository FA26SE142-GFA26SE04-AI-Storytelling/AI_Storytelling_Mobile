import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_letter_trace.dart';
import 'kid_mic_coach.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

enum _Step { pick, sound, trace, saving }

/// CharacterLetter (tuổi 6): ảnh nhân vật, tên có một ô trống → chọn 1 trong 3 chữ (chọn lại 1 lần) →
/// nghe âm rồi đọc âm bằng mic (chấm mềm) → vẽ chữ theo nét mờ → ghi "đã thử/bỏ qua" (steps) → xong.
class KidInteractionLetterBody extends StatefulWidget {
  const KidInteractionLetterBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionLetterBody> createState() => _KidInteractionLetterBodyState();
}

class _KidInteractionLetterBodyState extends State<KidInteractionLetterBody> {
  final Set<int> _tried = {};
  int? _last;
  InteractionLetterOption? _letter;
  _Step _step = _Step.pick;
  String _sound = 'skipped';

  KidStage get _s => widget.stage;
  List<InteractionLetterOption> get _options => _s.interaction.letterOptions ?? const [];

  Future<void> _pick(InteractionLetterOption o) async {
    if (_s.busy || _step != _Step.pick || _tried.contains(o.id)) return;
    setState(() {
      _last = o.id;
      _tried.add(o.id);
    });
    final r = await _s.submit(
      ListeningAttemptRequest(optionId: o.id),
      doneWhen: (_) => false,
      then: (r) {
        final c = _correctOf(r);
        return [if (c != null) ('sound', c.soundAudioUrl)];
      },
    );
    if (!mounted) return;
    if (r == null) return setState(() => _tried.remove(o.id));
    final c = _correctOf(r);
    if (c != null) {
      setState(() {
        _letter = c;
        _step = _s.actions.readAloud != null ? _Step.sound : _Step.trace;
      });
    }
  }

  InteractionLetterOption? _correctOf(ListeningAttemptResult r) {
    final id = r.matched == true ? _last : r.revealed ? r.correctOptionId : null;
    return _options.where((o) => o.id == id).firstOrNull;
  }

  Future<void> _save(bool traced) async {
    setState(() => _step = _Step.saving);
    try {
      await _s.actions.steps?.call(sound: _sound, trace: traced ? 'tried' : 'skipped');
    } catch (_) {
      // Bước phụ chỉ để phụ huynh xem; lỗi không chặn bé đi tiếp.
    }
    if (!mounted) return;
    _s.say('Giỏi quá! Em đã làm xong rồi.', tone: KidNoteTone.ok, audioUrl: _s.urls['match']);
    _s.finish();
  }

  Widget _name(TtColors tt) {
    final units = _s.interaction.nameUnits ?? const <String?>[];
    final base = KidStageText.question(tt).copyWith(fontSize: 34);
    return Wrap(alignment: WrapAlignment.center, crossAxisAlignment: WrapCrossAlignment.center, spacing: 4, runSpacing: 6, children: [
      for (final u in units)
        if (u != null)
          Text(u, style: base)
        else
          IntrinsicWidth(child: AnimatedContainer(
            duration: 250.ms,
            constraints: const BoxConstraints(minWidth: 52, minHeight: 56),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: (_letter == null ? tt.gold : tt.okInk).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _letter == null ? tt.goldDeep : tt.okInk, width: 3),
            ),
            child: Text(_letter?.text ?? '?', style: base.copyWith(color: _letter == null ? tt.goldDeep : tt.okInk)),
          )).animate(target: _letter == null ? 0 : 1).scale(end: const Offset(1.12, 1.12), duration: 200.ms).then().scale(end: const Offset(1 / 1.12, 1 / 1.12)),
      if (_s.urls['name'] != null) ...[
        const SizedBox(width: 8),
        KidSpeakerButton(onPressed: () => _s.playUrl(_s.urls['name'], 'name'), tooltip: 'Nghe tên', size: 44),
      ],
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final letter = _letter;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (_step != _Step.trace) ...[
        KidStagePicture(url: _s.interaction.characterImageUrl),
        const SizedBox(height: 12),
      ],
      _name(tt),
      const SizedBox(height: 16),
      if (_step == _Step.pick)
        Row(children: [
          for (final o in _options) ...[
            if (o != _options.first) const SizedBox(width: 12),
            Expanded(
              child: kidReact(
                KidChoiceCard(
                  label: o.text,
                  tone: _s.toneFor(o.id, tried: _tried, last: _last),
                  onTap: _s.busy || _tried.contains(o.id) ? null : () => _pick(o),
                  centered: true,
                  labelStyle: KidStageText.question(tt).copyWith(fontSize: 36),
                ),
                happy: o.id == _last && _s.result != null && !_s.busy ? _s.result!.matched == true : null,
                nonce: _s.tries,
              ),
            ),
          ],
        ]),
      if (_step == _Step.sound && letter != null)
        KidMicCoach(
          recorder: _s.recorder,
          maxRetries: _s.interaction.maxVoiceRetries ?? 2,
          onSend: (p) => _s.actions.readAloud!(p),
          onPlayModel: letter.soundAudioUrl == null ? null : () => _s.playUrl(letter.soundAudioUrl, 'sound'),
          onStopAudio: _s.stop,
          onPraise: _s.praise,
          onUnclear: () {
            _s.say('Mình nghe chưa rõ, mình đọc lại nhé.');
            _s.play([('unclear', _s.urls['unclear']), ('sound', letter.soundAudioUrl)]);
          },
          onFinished: (tried) => setState(() {
            _sound = tried ? 'tried' : 'skipped';
            _step = _Step.trace;
          }),
        ),
      if (_step == _Step.trace && letter != null)
        KidLetterTrace(
          letter: letter.text,
          onOff: () => _s.say('Đi theo mũi tên nhé.', audioUrl: _s.urls['retryArrow']),
          onDone: _save,
        ),
    ]);
  }
}
