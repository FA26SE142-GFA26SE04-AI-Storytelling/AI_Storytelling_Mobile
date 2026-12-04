import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../core/widgets/tt_network_image.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';
import 'kid_world.dart';

/// Nhân vật tròn (ảnh mặc định khi lỗi) + tên; dùng cho CompareTable và ParallelTracks.
class KidSubjectBadge extends StatelessWidget {
  const KidSubjectBadge({super.key, required this.subject, this.size = 56, this.horizontal = false});
  final InteractionActionItem? subject;
  final double size;
  /// true: ảnh bên trái, tên bên phải (một hàng).
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final avatar = Container(
      width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: tt.gold, width: 3)),
      child: ClipOval(child: TtNetworkImage(url: subject?.imageUrl, radius: BorderRadius.zero)),
    );
    final name = Text(subject?.name ?? '', textAlign: horizontal ? TextAlign.start : TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
        style: KidStageText.card(tt).copyWith(fontSize: 16, fontWeight: FontWeight.w800));
    return horizontal
        ? Row(mainAxisSize: MainAxisSize.min, children: [avatar, const SizedBox(width: 10), Flexible(child: name)])
        : Column(mainAxisSize: MainAxisSize.min, children: [avatar, const SizedBox(height: 4), name]);
  }
}

/// CompareTable (tuổi 10): kéo thẻ đặc điểm vào 3 vùng "Chỉ có ở A" (column:1), "Cả hai" (column:2), "Chỉ có ở B"
/// (column:3), hoặc chạm thẻ rồi chạm vùng. Phải xếp đủ mọi thẻ mới gửi; thẻ đúng khoá lại (lần 2 giữ nguyên, nếu
/// không Backend từ chối), thẻ chưa đúng bật về khay; hết lượt thì xếp theo mẫu. Điện thoại: 3 vùng dọc; ≥ 680: 3 cột.
class KidInteractionCompareBody extends StatefulWidget {
  const KidInteractionCompareBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionCompareBody> createState() => _KidInteractionCompareBodyState();
}

class _KidInteractionCompareBodyState extends State<KidInteractionCompareBody> {
  final Map<int, String> _placed = {};
  final Set<int> _locked = {};
  int? _selected;

  KidStage get _s => widget.stage;
  bool get _busy => _s.busy || _s.done;
  List<InteractionOption> get _cards => _s.interaction.compareCards ?? const [];

  void _place(int id, String key) {
    if (_busy || _locked.contains(id)) return;
    setState(() {
      _placed[id] = key;
      _selected = null;
    });
  }

  Future<void> _send() async {
    final r = await _s.submit(ListeningAttemptRequest(placements: [
      for (final c in _cards) InteractionPlacement(edgeIndex: 0, cardOptionId: c.id, slotKey: _placed[c.id]),
    ]));
    if (r == null || !mounted) return;
    setState(() {
      if (r.revealed) {
        for (final p in r.modelPlacements ?? const <ListeningPlacement>[]) {
          if (p.slotKey != null) _placed[p.cardOptionId] = p.slotKey!;
        }
        _locked.addAll(_cards.map((c) => c.id));
      } else {
        for (final c in r.cardResults ?? const <ListeningCardResult>[]) {
          if (c.matched) {
            _locked.add(c.cardOptionId);
          } else if (r.canRetry) {
            _placed.remove(c.cardOptionId);
          }
        }
      }
    });
  }

  Widget _chip(InteractionOption c, {required bool inPool}) {
    final tt = context.tt;
    final locked = _locked.contains(c.id);
    final tone = locked ? KidCardTone.ok : _selected == c.id ? KidCardTone.selected : KidCardTone.idle;
    return KidDragCard<int>(
      data: c.id,
      enabled: !_busy && !locked,
      onTap: () => inPool ? setState(() => _selected = _selected == c.id ? null : c.id) : setState(() => _placed.remove(c.id)),
      child: AnimatedContainer(
        duration: 180.ms,
        padding: const EdgeInsets.fromLTRB(12, 6, 6, 6),
        decoration: kidCardDecoration(tt, tone, radius: 16, world: KidWorldScope.of(context)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Flexible(child: Text(c.text, style: KidStageText.card(tt).copyWith(fontSize: 17))),
          if ((c.audioUrl ?? '').isNotEmpty) ...[
            const SizedBox(width: 6),
            KidSpeakerButton(onPressed: () => _s.playUrl(c.audioUrl, 'card_${c.id}'), size: 36),
          ] else
            const SizedBox(width: 6),
        ]),
      ),
    );
  }

  Widget _zone(String key, String label, IconData icon, TtColors tt, {bool both = false}) {
    final inside = [for (final c in _cards) if (_placed[c.id] == key) c];
    final arm = _selected != null && !_busy;
    return KidDropSlot<int>(
      onAccept: _busy ? null : (id) => _place(id, key),
      onTap: arm ? () => _place(_selected!, key) : null,
      builder: (context, hovering) => AnimatedContainer(
        duration: 200.ms,
        constraints: const BoxConstraints(minHeight: 96),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: (hovering || arm ? tt.gold : both ? tt.gold : tt.surface2).withValues(alpha: hovering ? 0.4 : both || arm ? 0.2 : 0.5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: hovering || arm || both ? tt.goldDeep : tt.line2, width: 3),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, color: tt.goldDeep, size: 22),
            const SizedBox(width: 6),
            Flexible(child: Text(label, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: KidStageText.card(tt).copyWith(fontWeight: FontWeight.w800))),
          ]),
          const SizedBox(height: 8),
          if (inside.isEmpty)
            Icon(Icons.add_rounded, color: tt.goldDeep.withValues(alpha: 0.5), size: 30)
          else
            Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: [
              for (final c in inside) _chip(c, inPool: false).animate(key: ValueKey(c.id)).scale(begin: const Offset(0.85, 0.85), duration: 200.ms),
            ]),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final subjects = _s.interaction.subjects ?? const <InteractionActionItem>[];
    final a = subjects.isNotEmpty ? subjects[0] : null, b = subjects.length > 1 ? subjects[1] : null;
    final wide = MediaQuery.sizeOf(context).width >= 680;
    final zones = [
      _zone('column:1', 'Chỉ có ở ${a?.name ?? 'A'}', Icons.person_rounded, tt),
      _zone('column:2', 'Cả hai', Icons.people_rounded, tt, both: true),
      _zone('column:3', 'Chỉ có ở ${b?.name ?? 'B'}', Icons.person_rounded, tt),
    ];
    final pool = [for (final c in _cards) if (!_placed.containsKey(c.id)) c];
    final ready = _cards.isNotEmpty && pool.isEmpty;

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      KidPanel(
        borderColor: tt.gold,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Flexible(child: KidSubjectBadge(subject: a)),
          Padding(padding: const EdgeInsets.only(top: 12), child: Icon(Icons.compare_arrows_rounded, color: tt.goldDeep, size: 36)),
          Flexible(child: KidSubjectBadge(subject: b)),
        ]),
      ),
      const SizedBox(height: 14),
      if (wide)
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (var i = 0; i < 3; i++) ...[if (i > 0) const SizedBox(width: 10), Expanded(child: zones[i])],
        ])
      else
        for (var i = 0; i < 3; i++) ...[if (i > 0) const SizedBox(height: 10), zones[i]],
      if (pool.isNotEmpty) ...[
        const SizedBox(height: 16),
        Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.center, children: [for (final c in pool) _chip(c, inPool: true)]),
      ],
      if (!_s.done) ...[
        const SizedBox(height: 16),
        Center(child: KidBtn3D(label: 'Xong', icon: Icons.check_rounded, color: tt.primary, onPressed: ready && !_busy ? _send : null)),
      ],
    ]);
  }
}
