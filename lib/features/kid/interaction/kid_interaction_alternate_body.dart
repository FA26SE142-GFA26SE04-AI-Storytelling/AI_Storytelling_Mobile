import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_mic_coach.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// AlternateReading (tuổi 8): bé chọn một nhân vật; hệ thống đọc lời nhân vật kia (chữ sáng theo giọng),
/// tới lượt bé thì lời sáng lên và bé đọc bằng mic (chấm mềm theo lineId, có Bỏ qua). Hết đoạn thì khen.
/// Backend bắt buộc gửi attempt `speaker` TRƯỚC khi chấm mic (chưa chọn → 409), nên gửi ngay khi bé chọn.
class KidInteractionAlternateBody extends StatefulWidget {
  const KidInteractionAlternateBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionAlternateBody> createState() => _KidInteractionAlternateBodyState();
}

class _KidInteractionAlternateBodyState extends State<KidInteractionAlternateBody> {
  String? _role;
  int _index = -1;

  KidStage get _s => widget.stage;
  List<InteractionLine> get _lines => _s.interaction.lines ?? const [];

  bool _mine(InteractionLine l) => l.speaker.trim().toLowerCase() == _role?.trim().toLowerCase();

  Future<void> _choose(String name) async {
    if (_s.busy || _role != null) return;
    final r = await _s.submit(ListeningAttemptRequest(speaker: name), doneWhen: (_) => false);
    if (r == null || !mounted) return;
    // Mở lại giữa chừng: Backend giữ nhân vật đã chọn lần đầu.
    setState(() => _role = (r.speaker ?? '').trim().isEmpty ? name : r.speaker);
    _go(0);
  }

  void _go(int i) {
    if (!mounted) return;
    setState(() => _index = i);
    if (i >= _lines.length) {
      _s.say('Em đọc hay lắm! Mình cùng nghe tiếp nhé.', tone: KidNoteTone.ok, audioUrl: _s.urls['match']);
      _s.finish();
      return;
    }
    final line = _lines[i];
    if (_mine(line)) {
      if (_s.actions.readAloud != null) return; // chờ bé đọc bằng mic
      // Bố mẹ tắt đọc to: bỏ qua lượt của bé, không để kẹt (như web).
      _go(i + 1);
      return;
    }
    _s.play([('line:$i', line.audioUrl)], onDone: () => _go(i + 1));
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final characters = _s.interaction.characters ?? const <String>[];
    if (_role == null) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final l in _lines.take(3)) ...[_bubble(l, -1, tt), const SizedBox(height: 8)],
        const SizedBox(height: 8),
        KidGrid(columns: characters.length.clamp(1, 2), children: [
          for (final c in characters)
            KidChoiceCard(
              label: c,
              centered: true,
              leading: const Icon(Icons.record_voice_over_rounded),
              tone: KidCardTone.idle,
              onTap: _s.busy ? null : () => _choose(c),
            ),
        ]),
      ]);
    }
    final current = _index >= 0 && _index < _lines.length ? _lines[_index] : null;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (var i = 0; i < _lines.length; i++) ...[_bubble(_lines[i], i, tt), const SizedBox(height: 8)],
      if (current != null && _mine(current) && _s.actions.readAloud != null) ...[
        const SizedBox(height: 8),
        KidMicCoach(
          key: ValueKey('mic-${current.id}'),
          recorder: _s.recorder,
          text: current.text,
          maxRetries: _s.interaction.maxVoiceRetries ?? 2,
          onSend: (p) => _s.actions.readAloud!(p, lineId: current.id),
          onPlayModel: current.audioUrl == null ? null : () => _s.playUrl(current.audioUrl, 'line:$_index'),
          onStopAudio: _s.stop,
          onUnclear: () {
            _s.say('Mình nghe chưa rõ, mình đọc lại nhé.');
            _s.play([('unclear', _s.urls['unclear']), ('line:$_index', current.audioUrl)]);
          },
          onFinished: (_) => _go(_index + 1),
        ),
      ],
    ]);
  }

  Widget _bubble(InteractionLine l, int i, TtColors tt) {
    final mine = _role != null && _mine(l);
    final now = i >= 0 && i == _index;
    final past = i >= 0 && i < _index;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: AnimatedOpacity(
          duration: 250.ms,
          opacity: past ? 0.6 : 1,
          child: KidPanel(
            borderColor: now ? tt.goldDeep : mine ? tt.gold : tt.line2,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(mine ? Icons.mic_rounded : Icons.volume_up_rounded, size: 20, color: tt.goldDeep),
                const SizedBox(width: 6),
                Text(mine ? '${l.speaker} (em)' : l.speaker, style: KidStageText.card(tt).copyWith(fontSize: 16, color: tt.goldDeep)),
              ]),
              const SizedBox(height: 4),
              KidKaraokeText(
                text: l.text,
                active: now && (_s.playingKey == 'line:$i' || mine),
                position: _s.position,
                timings: _s.playingKey == 'line:$i' ? l.wordTimings : null,
                textAlign: TextAlign.start,
                style: KidStageText.card(tt),
              ),
            ]),
          ),
        ),
      ),
    ).animate(target: now ? 1 : 0).scale(begin: const Offset(1, 1), end: const Offset(1.02, 1.02), duration: 200.ms);
  }
}
