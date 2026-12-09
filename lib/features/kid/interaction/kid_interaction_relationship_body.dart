import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../core/widgets/tt_network_image.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';
import 'kid_world.dart';

/// RelationshipMap (tuổi 9): mỗi đường nối có hướng A → B có một Ô NHÃN TO để thả thẻ quan hệ (kéo, hoặc chạm thẻ
/// rồi chạm ô). Thẻ dùng lại được cho nhiều đường. Gửi placements; đường đúng khoá xanh + giải thích, đường chưa hợp
/// thì trống lại để thử 1 lần nữa (Backend không cho đổi đường đã đúng); hết lượt thì hiện thẻ hợp lý.
class KidInteractionRelationshipBody extends StatefulWidget {
  const KidInteractionRelationshipBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionRelationshipBody> createState() => _KidInteractionRelationshipBodyState();
}

class _KidInteractionRelationshipBodyState extends State<KidInteractionRelationshipBody> {
  final Map<int, int> _placed = {};
  final Set<int> _locked = {};
  int? _selected;

  KidStage get _s => widget.stage;
  List<InteractionMapEdge> get _edges => _s.interaction.edges ?? const [];
  bool get _busy => _s.busy || _s.done;

  void _place(int edge, int card) {
    if (_busy || _locked.contains(edge)) return;
    setState(() {
      _placed[edge] = card;
      _selected = null;
    });
  }

  Future<void> _send() async {
    final r = await _s.submit(
      ListeningAttemptRequest(placements: [
        for (final e in _edges) InteractionPlacement(edgeIndex: e.index, cardOptionId: _placed[e.index]!),
      ]),
      then: (r) => [for (final e in r.edgeResults ?? const <ListeningEdgeResult>[]) ('relation', e.explanationAudioUrl)],
    );
    if (r == null || !mounted) return;
    setState(() {
      for (final e in r.edgeResults ?? const <ListeningEdgeResult>[]) {
        if (e.matched) {
          _locked.add(e.edgeIndex);
        } else if (e.acceptedCardOptionId != null) {
          _placed[e.edgeIndex] = e.acceptedCardOptionId!;
        } else if (r.canRetry) {
          _placed.remove(e.edgeIndex);
        }
      }
    });
  }

  Widget _node(InteractionActionItem? n, TtColors tt, double size) => SizedBox(
    width: size + 16,
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: size, height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: tt.gold, width: 3)),
        child: ClipOval(child: TtNetworkImage(url: n?.imageUrl, radius: BorderRadius.zero)),
      ),
      const SizedBox(height: 4),
      Text(n?.name ?? '', textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
          style: KidStageText.card(tt).copyWith(fontSize: 15)),
    ]),
  );

  Widget _edge(InteractionMapEdge e, Map<int, InteractionActionItem> nodes, Map<int, InteractionOption> cards,
      ListeningEdgeResult? res, TtColors tt, double nodeSize) {
    final card = cards[_placed[e.index]];
    final ok = _locked.contains(e.index) || res?.acceptedCardOptionId != null;
    final retry = res != null && !res.matched && card == null;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        _node(nodes[e.fromNodeId], tt, nodeSize),
        Expanded(
          child: KidDropSlot<int>(
            onAccept: _busy || _locked.contains(e.index) ? null : (c) => _place(e.index, c),
            onTap: _busy || _locked.contains(e.index) ? null
                : () => _selected != null ? _place(e.index, _selected!) : setState(() => _placed.remove(e.index)),
            builder: (context, hovering) => AnimatedContainer(
              duration: 200.ms,
              constraints: const BoxConstraints(minHeight: 64),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: kidCardDecoration(
                tt,
                ok ? KidCardTone.ok : hovering || (_selected != null && card == null) ? KidCardTone.selected
                    : retry ? KidCardTone.hint : KidCardTone.idle,
                world: KidWorldScope.of(context),
              ),
              child: Row(children: [
                Expanded(
                  child: card == null
                      ? Icon(Icons.add_rounded, color: tt.goldDeep, size: 30)
                      : Text(card.text, textAlign: TextAlign.center, style: KidStageText.card(tt).copyWith(fontSize: 18))
                          .animate(key: ValueKey(card.id)).scale(begin: const Offset(0.8, 0.8), duration: 200.ms),
                ),
                Icon(Icons.arrow_forward_rounded, color: ok ? tt.okInk : tt.goldDeep, size: 26),
              ]),
            ),
          ),
        ),
        _node(nodes[e.toNodeId], tt, nodeSize),
      ]),
      if ((res?.explanation ?? '').trim().isNotEmpty) ...[
        const SizedBox(height: 6),
        KidExplainPanel(
          text: res!.explanation!.trim(),
          onListen: res.explanationAudioUrl == null ? null : () => _s.playUrl(res.explanationAudioUrl, 'relation'),
        ),
      ],
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final it = _s.interaction;
    final nodes = {for (final n in it.nodes ?? const <InteractionActionItem>[]) n.id: n};
    final cards = {for (final c in it.cards ?? const <InteractionOption>[]) c.id: c};
    final results = {for (final e in (_s.busy ? null : _s.result)?.edgeResults ?? const <ListeningEdgeResult>[]) e.edgeIndex: e};
    final nodeSize = MediaQuery.sizeOf(context).width >= 700 && !kidIsShort(context) ? 84.0 : 54.0;
    final full = _edges.every((e) => _placed.containsKey(e.index));

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      KidPanel(
        borderColor: tt.gold,
        padding: const EdgeInsets.all(10),
        child: Column(children: [
          for (final e in _edges) ...[
            _edge(e, nodes, cards, results[e.index], tt, nodeSize),
            if (e != _edges.last) Divider(color: tt.line2, height: 18),
          ],
        ]),
      ),
      if (!_s.done) ...[
        const SizedBox(height: 14),
        Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.center, children: [
          for (final c in cards.values)
            KidDragCard<int>(
              data: c.id,
              enabled: !_busy,
              onTap: () {
                _s.playUrl(c.audioUrl);
                setState(() => _selected = _selected == c.id ? null : c.id);
              },
              child: IntrinsicWidth(
                child: KidChoiceCard(
                  label: c.text,
                  centered: true,
                  tone: _selected == c.id ? KidCardTone.selected : KidCardTone.idle,
                ),
              ),
            ),
        ]),
        const SizedBox(height: 14),
        Center(
          child: KidBtn3D(label: 'Xong', icon: Icons.check_rounded, color: tt.primary, onPressed: full && !_busy ? _send : null),
        ),
      ],
    ]);
  }
}
