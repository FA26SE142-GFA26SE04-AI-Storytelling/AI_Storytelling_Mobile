import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import 'kid_stage_widgets.dart';

/// Trạng thái xếp thẻ vào ô (EventOrdering, SentenceBuilder): kéo thả, hoặc chạm thẻ để chọn rồi chạm ô;
/// chạm lại thẻ đang chọn thì vào ô trống đầu tiên; chạm ô đã có thẻ (khi chưa chọn thẻ) thì trả thẻ về.
class KidSlots {
  KidSlots(int count) : slots = List<int?>.filled(count, null);
  final List<int?> slots;
  int? selected;

  bool get full => slots.every((e) => e != null);
  List<int> get ids => [for (final e in slots) e!];
  bool placed(int id) => slots.contains(id);

  void place(int slot, int id) {
    final from = slots.indexOf(id);
    if (from >= 0) slots[from] = slots[slot];
    slots[slot] = id;
    selected = null;
  }

  void tapCard(int id) {
    final empty = slots.indexOf(null);
    if (selected == id && empty >= 0) {
      place(empty, id);
    } else {
      selected = id;
    }
  }

  void tapSlot(int slot) {
    if (selected != null) {
      place(slot, selected!);
    } else {
      slots[slot] = null;
    }
  }

  void fill(List<int> order) {
    for (var i = 0; i < slots.length; i++) {
      slots[i] = i < order.length ? order[i] : null;
    }
    selected = null;
  }

  void clear() => fill(const []);
}

/// Bảng ô số + kho thẻ. [card] vẽ một thẻ theo id; [slotTone] tông của ô (xanh khi đúng).
class KidSlotBoard extends StatelessWidget {
  const KidSlotBoard({
    super.key,
    required this.state,
    required this.pool,
    required this.card,
    required this.onChanged,
    required this.enabled,
    this.slotTone,
    this.columns,
    this.onCardTap,
    this.slotMinHeight = 72,
  });

  final KidSlots state;
  /// Id các thẻ theo thứ tự Backend trả (đã xáo).
  final List<int> pool;
  final Widget Function(int id, KidCardTone tone) card;
  final VoidCallback onChanged;
  final bool enabled;
  final KidCardTone Function(int slot)? slotTone;
  /// Số cột của hàng ô (thẻ tranh); null: ô xếp theo hàng chữ (Wrap).
  final int? columns;
  /// Chạm thẻ (vd. đọc to thẻ chữ).
  final void Function(int id)? onCardTap;
  final double slotMinHeight;

  Widget _slot(BuildContext context, int i) {
    final tt = context.tt;
    final id = state.slots[i];
    return KidDropSlot<int>(
      onAccept: enabled ? (v) { state.place(i, v); onChanged(); } : null,
      onTap: enabled && (id != null || state.selected != null) ? () { state.tapSlot(i); onChanged(); } : null,
      builder: (context, hovering) {
        final tone = slotTone?.call(i) ?? KidCardTone.idle;
        return AnimatedContainer(
          duration: 200.ms,
          constraints: BoxConstraints(minHeight: slotMinHeight, minWidth: columns == null ? 96 : 0),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: (hovering || state.selected != null && id == null ? tt.gold : tt.surface2).withValues(alpha: hovering ? 0.35 : 0.5),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: tone == KidCardTone.ok ? tt.okInk : hovering ? tt.goldDeep : tt.gold,
              width: 3,
            ),
          ),
          child: id == null
              ? Center(
                  child: Text('${i + 1}', style: KidStageText.question(tt).copyWith(color: tt.goldDeep)),
                )
              : card(id, tone == KidCardTone.idle ? KidCardTone.selected : tone)
                  .animate().scale(begin: const Offset(0.85, 0.85), end: const Offset(1, 1), duration: 220.ms, curve: Curves.easeOutBack),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final slots = [for (var i = 0; i < state.slots.length; i++) _slot(context, i)];
    final free = [for (final id in pool) if (!state.placed(id)) id];
    final cards = [
      for (final id in free)
        KidDragCard<int>(
          data: id,
          enabled: enabled,
          onTap: () {
            onCardTap?.call(id);
            state.tapCard(id);
            onChanged();
          },
          child: card(id, state.selected == id ? KidCardTone.selected : KidCardTone.idle),
        ),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (columns != null)
        KidGrid(columns: columns!, spacing: 10, children: slots)
      else
        Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.center, children: slots),
      if (cards.isNotEmpty) ...[
        const SizedBox(height: 18),
        if (columns != null)
          KidGrid(columns: columns!, spacing: 10, children: cards)
        else
          Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.center, children: cards),
      ],
    ]);
  }
}
