import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_interaction_picture_search_body.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';
import 'kid_world.dart';

/// TrueFalse (tuổi 7): 2 câu lần lượt, nút ✓ / ✗ to. Chưa đúng: gợi ý, chọn lại 1 lần; hết lượt: nói đáp án
/// và chỉ vào chi tiết trong tranh. Xong khi Backend báo completed.
class KidInteractionTrueFalseBody extends StatefulWidget {
  const KidInteractionTrueFalseBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionTrueFalseBody> createState() => _KidInteractionTrueFalseBodyState();
}

class _KidInteractionTrueFalseBodyState extends State<KidInteractionTrueFalseBody> {
  int _index = 0;
  bool? _picked;
  /// Câu hiện tại đã xong (đúng hoặc lộ đáp án) → hiện nút "Câu tiếp".
  bool _settled = false;

  KidStage get _s => widget.stage;
  List<InteractionCard> get _items => _s.interaction.statements ?? const [];

  Future<void> _answer(bool truth) async {
    if (_s.busy || _settled || _index >= _items.length) return;
    setState(() => _picked = truth);
    final r = await _s.submit(
      ListeningAttemptRequest(optionId: _items[_index].id, truth: truth),
      doneWhen: (r) => r.completed,
      // Mở lại giữa chừng: câu đầu đã xong trước đó thì Backend từ chối → sang câu sau, không báo lỗi.
      onFail: (e) {
        if (e is ApiException && e.statusCode == 400 && _index + 1 < _items.length) {
          _next();
          return true;
        }
        return false;
      },
    );
    if (r == null || !mounted) return;
    setState(() => _settled = !r.canRetry);
  }

  void _next() {
    setState(() {
      _index++;
      _picked = null;
      _settled = false;
      _s.result = null;
    });
    _s.say(null);
    if (_index < _items.length) _s.playUrl(_items[_index].audioUrl, 'statement');
  }

  Widget _truthButton(bool truth, TtColors tt) {
    final r = _s.result;
    final chosen = _picked == truth;
    final tone = r == null || !chosen ? (chosen && _s.busy ? KidCardTone.selected : KidCardTone.idle)
        : r.matched == true ? KidCardTone.ok : KidCardTone.dim;
    final revealedTruth = r?.revealed == true && r?.correctTruth == truth;
    return Expanded(
      child: Semantics(
        button: true,
        label: truth ? 'Đúng' : 'Không đúng',
        child: kidReact(
          GestureDetector(
            onTap: _s.busy || _settled ? null : () => _answer(truth),
            child: AnimatedContainer(
              duration: 200.ms,
              height: kidIsShort(context) ? 72 : kidIsCompact(context) ? 84 : 110,
              decoration: kidCardDecoration(tt, revealedTruth ? KidCardTone.ok : tone, radius: 28, world: KidWorldScope.of(context)),
              child: Icon(
                truth ? Icons.check_rounded : Icons.close_rounded,
                size: kidIsShort(context) ? 48 : kidIsCompact(context) ? 60 : 72,
                color: truth ? tt.okInk : tt.goldDeep,
              ),
            ),
          ),
          happy: chosen && r != null && !_s.busy ? r.matched == true : null,
          nonce: _s.tries,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final r = _s.result;
    final item = _index < _items.length ? _items[_index] : null;
    final picture = r?.revealImageUrl ?? _s.pictureUrl;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (r?.revealHotspot != null)
        KidTapPicture(
          url: picture,
          maxHeight: KidStagePicture.heightOf(context),
          marks: [KidPictureMark.box(r!.revealHotspot!)],
        )
      else
        KidStagePicture(url: picture),
      const SizedBox(height: 14),
      if (item != null)
        KidPanel(
          key: ValueKey(item.id),
          borderColor: tt.gold,
          child: Row(children: [
            Container(
              width: 40, height: 40, alignment: Alignment.center,
              decoration: BoxDecoration(color: tt.gold, shape: BoxShape.circle),
              child: Text('${_index + 1}', style: KidStageText.card(tt).copyWith(color: TtColors.light.inkWarm)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: KidKaraokeText(
                text: item.text, active: _s.playingKey == 'statement', position: _s.position,
                textAlign: TextAlign.start,
              ),
            ),
            if (item.audioUrl != null)
              KidSpeakerButton(onPressed: () => _s.playUrl(item.audioUrl, 'statement'), tooltip: 'Nghe câu'),
          ]),
        ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0),
      const SizedBox(height: 14),
      if (_settled && !_s.done && _index + 1 < _items.length)
        KidBtn3D(label: 'Câu tiếp', icon: Icons.arrow_forward_rounded, color: tt.gold, foregroundColor: TtColors.light.inkWarm, expand: true, onPressed: _next)
      else
        Row(children: [_truthButton(true, tt), const SizedBox(width: 16), _truthButton(false, tt)]),
    ]);
  }
}
