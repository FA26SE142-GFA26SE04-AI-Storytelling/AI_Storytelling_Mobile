import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/tt_network_image.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// FollowAction (tuổi 7): kéo vật vào đích (hoặc chạm vật rồi chạm đích). Đúng: vật vào đích + khen;
/// chưa đúng: vật về chỗ cũ, thử lại 1 lần; hết lượt: hệ thống làm mẫu (đặt vật đúng vào đích).
class KidInteractionFollowActionBody extends StatefulWidget {
  const KidInteractionFollowActionBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionFollowActionBody> createState() => _KidInteractionFollowActionBodyState();
}

class _KidInteractionFollowActionBodyState extends State<KidInteractionFollowActionBody> {
  int? _selected, _last;
  final Set<int> _tried = {};
  KidStage get _s => widget.stage;
  bool get _locked => _s.busy || _s.done;

  Future<void> _drop(int itemId) async {
    final target = _s.interaction.actionTarget;
    if (_locked || target == null || _tried.contains(itemId)) return;
    setState(() {
      _last = itemId;
      _selected = null;
      _tried.add(itemId);
    });
    final r = await _s.submit(ListeningAttemptRequest(optionId: itemId, targetOptionId: target.id));
    if (r == null && mounted) setState(() => _tried.remove(itemId));
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final it = _s.interaction;
    final items = it.actionItems ?? const <InteractionActionItem>[];
    final target = it.actionTarget;
    final r = _s.result;
    final inTargetId = r == null || _s.busy ? null : r.matched == true ? _last : r.revealed ? r.correctOptionId : null;
    final inTarget = items.where((i) => i.id == inTargetId).firstOrNull;
    final width = MediaQuery.sizeOf(context).width;
    final phone = width < 700;
    // Điện thoại hẹp: 3 thẻ dọc chỉ còn ~100px, chữ bị bẻ từng mảnh → xếp hàng ngang, hình nhỏ bên trái.
    final rows = width < 480 && items.length > 2;

    Widget itemCard(InteractionActionItem i, KidCardTone tone) => KidChoiceCard(
      label: i.name, imageUrl: i.imageUrl, showImage: true, imageHeight: phone ? 90 : 140, tone: tone,
    );
    Widget rowCard(InteractionActionItem i, KidCardTone tone) => KidChoiceCard(
      label: i.name,
      tone: tone,
      leading: SizedBox.square(
        dimension: 56,
        child: TtNetworkImage(url: i.imageUrl, fit: BoxFit.cover, radius: BorderRadius.circular(12)),
      ),
    );

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (target != null)
        KidDropSlot<int>(
          onAccept: _locked ? null : _drop,
          onTap: _selected == null ? null : () => _drop(_selected!),
          builder: (context, hovering) => AnimatedContainer(
            duration: 200.ms,
            height: KidStagePicture.heightOf(context) * 0.85,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: (hovering || _selected != null ? tt.gold : tt.surface).withValues(alpha: hovering ? 0.35 : 0.6),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: inTarget != null ? tt.okInk : tt.goldDeep, width: hovering ? 5 : 3),
            ),
            child: Stack(fit: StackFit.expand, children: [
              TtNetworkImage(url: target.imageUrl, fit: BoxFit.contain, radius: BorderRadius.circular(18)),
              Positioned(
                left: 0, right: 0, bottom: 0,
                child: Text(target.name, textAlign: TextAlign.center, style: KidStageText.card(tt)),
              ),
              if (inTarget != null)
                Align(
                  child: SizedBox(width: phone ? 120 : 170, child: itemCard(inTarget, KidCardTone.ok)),
                ).animate().moveY(begin: 120, end: 0, duration: 450.ms, curve: Curves.easeOutBack).scale(begin: const Offset(0.6, 0.6)),
            ]),
          ),
        ),
      SizedBox(height: rows ? 12 : 16),
      KidGrid(
        columns: rows ? 1 : items.length.clamp(1, 3),
        spacing: rows ? 10 : 14,
        children: [
          for (final i in items)
            if (i.id == inTargetId)
              const SizedBox.shrink()
            else
              kidReact(
                KidDragCard<int>(
                  data: i.id,
                  enabled: !_locked && !_tried.contains(i.id),
                  onTap: () {
                    _s.playUrl(i.audioUrl);
                    setState(() => _selected = _selected == i.id ? null : i.id);
                  },
                  child: (rows ? rowCard : itemCard)(i, _selected == i.id ? KidCardTone.selected : _s.toneFor(i.id, tried: _tried, last: _last)),
                ),
                happy: i.id == _last && r?.matched == false && !_s.busy ? false : null,
                nonce: _s.tries,
              ),
        ],
      ),
    ]);
  }
}
