import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// WhoSaidIt (tuổi 6): nghe câu thoại rồi chạm nhân vật đã nói. Đúng: nhân vật nhảy mừng;
/// chưa đúng: lắc đầu nhẹ, chọn lại 1 lần; hết lượt: hệ thống chỉ ra nhân vật.
class KidInteractionWhoSaidBody extends StatefulWidget {
  const KidInteractionWhoSaidBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionWhoSaidBody> createState() => _KidInteractionWhoSaidBodyState();
}

class _KidInteractionWhoSaidBodyState extends State<KidInteractionWhoSaidBody> {
  final Set<int> _tried = {};
  int? _last;
  KidStage get _s => widget.stage;

  Future<void> _pick(InteractionSpeaker sp) async {
    if (_s.busy || _s.done || _tried.contains(sp.id)) return;
    setState(() {
      _last = sp.id;
      _tried.add(sp.id);
    });
    final r = await _s.submit(ListeningAttemptRequest(optionId: sp.id));
    if (r == null && mounted) setState(() => _tried.remove(sp.id));
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final it = _s.interaction;
    final speakers = it.speakers ?? const <InteractionSpeaker>[];
    final line = it.speakerLine?.trim() ?? '';
    final r = _s.result;
    final phone = MediaQuery.sizeOf(context).width < 700;

    Widget speaker(InteractionSpeaker sp) {
      final tone = _s.toneFor(sp.id, tried: _tried, last: _last);
      final revealed = r != null && r.revealed && r.correctOptionId == sp.id;
      final bool? happy = r == null || _s.busy ? null
          : revealed || (sp.id == _last && r.matched == true) ? true
          : sp.id == _last && r.matched == false ? false : null;
      return kidReact(
        KidChoiceCard(
          label: sp.name,
          imageUrl: sp.imageUrl,
          showImage: true,
          imageHeight: phone ? 120 : 180,
          tone: tone,
          onTap: _s.busy || _s.done || _tried.contains(sp.id) ? null : () => _pick(sp),
        ),
        happy: happy,
        nonce: _s.tries,
      );
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (line.isNotEmpty)
        KidPanel(
          borderColor: tt.gold,
          child: Row(children: [
            Icon(Icons.format_quote_rounded, size: 36, color: tt.goldDeep),
            const SizedBox(width: 8),
            Expanded(
              child: KidKaraokeText(
                text: line, active: _s.playingKey == 'text', position: _s.position,
                timings: it.audioWordTimings['text'],
              ),
            ),
            if (_s.urls['text'] != null)
              KidSpeakerButton(onPressed: () => _s.playUrl(_s.urls['text'], 'text'), tooltip: 'Nghe câu'),
          ]),
        ).animate().fadeIn(duration: 300.ms),
      const SizedBox(height: 16),
      KidGrid(columns: speakers.length.clamp(1, 3), children: [for (final sp in speakers) speaker(sp)]),
    ]);
  }
}
